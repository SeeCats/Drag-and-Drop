#!/usr/bin/env python3
"""Search the reference library (docs/reference). No dependencies, no index file: every run re-reads the .md files.

Three levels, cheapest first:
  find   ranked: the best N entries for a set of words (BM25 over words and Korean character pairs)
  scan   unranked: EVERY entry that contains any of the words (or matches a regex), in pages
  sweep  no filter: EVERY entry in the library, in pages, with a ledger so a sweep resumes across sessions
Helpers:
  show   full text of entries by file + title fragment
  note   append a finding to a sweep's notes file (survives context loss)
  status list sweeps and how far each has gone

An entry is one "- " line under a "## N. title" section. Output is compact by default:
titles only, grouped by file and section. Use --full for whole lines.
"""
import argparse, json, math, os, re, sys, time

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SWEEPS = os.path.join(os.path.dirname(os.path.abspath(__file__)), "sweeps")
SKIP_FILES = {"INDEX.md", "FORMAT.md", "SEARCH.md"}


def load(path_filter=None):
    """All entries, in stable order (sorted path, file order)."""
    out = []
    for dirpath, dirs, files in os.walk(ROOT):
        dirs.sort()
        if os.path.basename(dirpath) in ("tools", "sweeps"):
            dirs[:] = []
            continue
        for name in sorted(files):
            if not name.endswith(".md") or name in SKIP_FILES:
                continue
            full = os.path.join(dirpath, name)
            rel = os.path.relpath(full, ROOT).replace(os.sep, "/")
            if path_filter and not any(f in rel for f in path_filter):
                continue
            sec, keys = "", ""
            with open(full, encoding="utf-8", errors="replace") as fh:
                for no, line in enumerate(fh, 1):
                    if line.startswith("## "):
                        sec, keys = line[3:].strip(), ""
                    elif line.startswith("검색어:"):
                        keys = line[4:].strip()
                    elif line.startswith("- ") and sec:
                        text = line[2:].rstrip("\n")
                        out.append({"file": rel, "line": no, "sec": sec, "keys": keys, "text": text})
    return out


def title(text):
    cut = text.find(" (")
    dot = text.find(" · ")
    ends = [c for c in (cut, dot) if c > 0]
    return text[: min(ends)] if ends else text[:60]


_word = re.compile(r"[0-9A-Za-z]+|[\uac00-\ud7a3]+")


def tokens(s):
    """Lower-cased latin words, plus Korean words and their character pairs (so word endings do not block a match)."""
    out = []
    for w in _word.findall(s.lower()):
        out.append(w)
        if "\uac00" <= w[0] <= "\ud7a3" and len(w) > 2:
            out.extend(w[i : i + 2] for i in range(len(w) - 1))
    return out


def brief(text, k):
    """Title plus the first k characters of the effect (the part after the arrow). k=0 gives the title alone."""
    t = title(text)
    if k <= 0:
        return t
    arrow = text.find("→")
    eff = text[arrow + 1 :].strip() if arrow >= 0 else text[len(t) :].strip(" ·")
    return t + " → " + eff[:k] if eff else t


BRIEF = 48


def emit(entries, full, width):
    """Grouped print. Compact form: 'title → start of effect' joined by ' | ' under one header per file+section."""
    last = None
    buf = []

    def flush():
        if buf:
            print(" | ".join(buf))
            buf.clear()

    for e in entries:
        head = (e["file"], e["sec"])
        if head != last:
            flush()
            print("\n# %s  §%s" % head)
            last = head
        if full:
            flush()
            print("  L%d  %s" % (e["line"], e["text"][:width] if width else e["text"]))
        else:
            buf.append(brief(e["text"], BRIEF))
    flush()


def cmd_find(a):
    """BM25 on substring counts. Each query word counts whole; a Korean word of 3+ letters also counts by its
    first two letters at lower weight (so 사라진다 finds 사라지고). Entries matching more of the words rank higher."""
    ents = load(a.file)
    words = [w.lower() for w in _word.findall(" ".join(a.words))]
    if not words:
        sys.exit("no words")
    terms = {}
    for w in words:
        terms[w] = 1.0
        if "\uac00" <= w[0] <= "\ud7a3" and len(w) > 2:
            terms.setdefault(w[:2], 0.35)
    n = len(ents)
    hay = [(e["text"] + " " + e["sec"] + " " + e["keys"]).lower() for e in ents]
    avg = sum(len(h) for h in hay) / max(n, 1)
    counts = {t: [h.count(t) for h in hay] for t in terms}
    idf = {}
    for t, cs in counts.items():
        df = sum(1 for c in cs if c)
        idf[t] = math.log(1 + (n - df + 0.5) / (df + 0.5))
    scored = []
    for i, e in enumerate(ents):
        s, got = 0.0, 0
        norm = 0.25 + 0.75 * len(hay[i]) / avg
        for t, wgt in terms.items():
            f = counts[t][i]
            if f:
                s += wgt * idf[t] * f * 2.2 / (f + 1.2 * norm)
        if s:
            got = sum(1 for w in words if counts[w][i] or (w[:2] in counts and len(w) > 2 and counts[w[:2]][i]))
            s *= (0.4 + got / len(words)) ** 2
            scored.append((s, e))
    scored.sort(key=lambda x: -x[0])
    top = [e for _, e in scored[a.offset : a.offset + a.n]]
    print("%d entries matched; showing %d-%d by score" % (len(scored), a.offset + 1, a.offset + len(top)))
    if a.full:
        for e in top:
            print("%s L%d §%s\n  %s" % (e["file"], e["line"], e["sec"], e["text"][: a.width] if a.width else e["text"]))
    else:
        emit(top, False, a.width)


def cmd_scan(a):
    ents = load(a.file)
    if a.regex:
        rx = re.compile(a.regex)
        hit = [e for e in ents if rx.search(e["text"])]
    else:
        ws = [w.lower() for w in a.words]
        test = all if a.all else any
        hit = [e for e in ents if test(w in e["text"].lower() for w in ws)]
    if a.not_words:
        hit = [e for e in hit if not any(w in e["text"] for w in a.not_words)]
    pages = max(1, math.ceil(len(hit) / a.size))
    page = hit[(a.page - 1) * a.size : a.page * a.size]
    print("%d of %d entries match; page %d of %d (%d per page)" % (len(hit), len(ents), a.page, pages, a.size))
    emit(page, a.full, a.width)


def _ledger(name):
    return os.path.join(SWEEPS, name + ".json")


def cmd_sweep(a):
    os.makedirs(SWEEPS, exist_ok=True)
    path = _ledger(a.name)
    if os.path.exists(path):
        led = json.load(open(path, encoding="utf-8"))
        # a sweep keeps the folder filter it started with; -f may be left out on later pages
        if a.file is not None and a.file != led.get("filter", []):
            sys.exit("sweep '%s' was started with filter %s. Leave -f out, or start a new sweep name." % (a.name, led.get("filter", [])))
        a.file = led.get("filter") or None
        ents = load(a.file)
        if led["total"] != len(ents):
            print("! the library changed since this sweep began (%d -> %d entries). Position kept by entry count." % (led["total"], len(ents)))
            led["total"] = len(ents)
    else:
        ents = load(a.file)
        led = {"name": a.name, "question": a.question or "", "filter": a.file or [], "total": len(ents), "next": 0, "pages": []}
    if a.restart:
        led["next"], led["pages"] = 0, []
    start = led["next"]
    if start >= len(ents):
        print("sweep '%s' is complete: %d entries read in %d pages." % (a.name, len(ents), len(led["pages"])))
        return
    # a page is a character budget of titles, not a count
    used, end = 0, start
    while end < len(ents) and used < a.chars:
        used += len(ents[end]["text"] if a.full else brief(ents[end]["text"], BRIEF)) + 3
        end += 1
    print("sweep '%s'%s: entries %d-%d of %d (%.1f%%), page %d" % (
        a.name, (" [" + led["question"] + "]") if led["question"] else "", start + 1, end, len(ents), 100.0 * end / len(ents), len(led["pages"]) + 1))
    emit(ents[start:end], a.full, a.width)
    led["next"] = end
    led["pages"].append({"from": start, "to": end, "at": time.strftime("%Y-%m-%d %H:%M")})
    json.dump(led, open(path, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    print("\n-- %d entries left. Next: refsearch.py sweep %s" % (len(ents) - end, a.name))


def cmd_show(a):
    ents = load([a.file] if a.file else None)
    hit = [e for e in ents if all(t in e["text"] for t in a.title)]
    for e in hit[: a.n]:
        print("%s L%d §%s\n  %s\n" % (e["file"], e["line"], e["sec"], e["text"]))
    if len(hit) > a.n:
        print("(+%d more; narrow with -f or more words)" % (len(hit) - a.n))
    if not hit:
        print("no entry contains all of: " + ", ".join(a.title))


def cmd_note(a):
    os.makedirs(SWEEPS, exist_ok=True)
    with open(os.path.join(SWEEPS, a.name + ".notes.md"), "a", encoding="utf-8") as fh:
        fh.write("- " + " ".join(a.text) + "\n")
    print("noted")


def cmd_status(a):
    if not os.path.isdir(SWEEPS):
        print("no sweeps")
        return
    for f in sorted(os.listdir(SWEEPS)):
        if f.endswith(".json") and not f.startswith("_"):
            led = json.load(open(os.path.join(SWEEPS, f), encoding="utf-8"))
            print("%-24s %6d / %6d  (%.1f%%)  pages %d  %s" % (led["name"], led["next"], led["total"], 100.0 * led["next"] / max(led["total"], 1), len(led["pages"]), led.get("question", "")))


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = p.add_subparsers(dest="cmd", required=True)
    f = sub.add_parser("find", help="ranked top N")
    f.add_argument("words", nargs="+")
    f.add_argument("-n", type=int, default=60)
    f.add_argument("--offset", type=int, default=0)
    f.add_argument("-f", "--file", action="append", help="only paths containing this (repeatable)")
    f.add_argument("--full", action="store_true")
    f.add_argument("--width", type=int, default=260)
    f.set_defaults(fn=cmd_find)
    s = sub.add_parser("scan", help="every entry containing any word")
    s.add_argument("words", nargs="*")
    s.add_argument("--regex")
    s.add_argument("--all", action="store_true", help="must contain all words")
    s.add_argument("--not", dest="not_words", action="append")
    s.add_argument("-f", "--file", action="append")
    s.add_argument("--page", type=int, default=1)
    s.add_argument("--size", type=int, default=800)
    s.add_argument("--full", action="store_true")
    s.add_argument("--width", type=int, default=220)
    s.set_defaults(fn=cmd_scan)
    w = sub.add_parser("sweep", help="every entry, paged, with a ledger")
    w.add_argument("name")
    w.add_argument("-q", "--question", help="what this sweep is looking for (stored on first run)")
    w.add_argument("-f", "--file", action="append")
    w.add_argument("--chars", type=int, default=30000, help="title characters per page")
    w.add_argument("--full", action="store_true")
    w.add_argument("--width", type=int, default=220)
    w.add_argument("--restart", action="store_true")
    w.set_defaults(fn=cmd_sweep)
    h = sub.add_parser("show", help="full text by title fragment")
    h.add_argument("title", nargs="+")
    h.add_argument("-f", "--file")
    h.add_argument("-n", type=int, default=8)
    h.set_defaults(fn=cmd_show)
    nt = sub.add_parser("note", help="append a finding to a sweep's notes")
    nt.add_argument("name")
    nt.add_argument("text", nargs="+")
    nt.set_defaults(fn=cmd_note)
    st = sub.add_parser("status", help="sweep progress")
    st.set_defaults(fn=cmd_status)
    p.add_argument("--brief", type=int, default=48, help="characters of effect shown after each title in compact output (0 = titles only)")
    a = p.parse_args()
    global BRIEF
    BRIEF = a.brief
    a.fn(a)


if __name__ == "__main__":
    import signal
    signal.signal(signal.SIGPIPE, signal.SIG_DFL)   # quiet exit when piped into head
    main()
