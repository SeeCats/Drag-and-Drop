# Searching the reference library

For any Claude asked to find cases in `docs/reference`. The library is about 128,000 entries. Do not read files end to end and do not pick sections by their titles alone. Use `tools/refsearch.py` (Python 3, no dependencies, re-reads the files on every run, about 3 seconds).

Run from `docs/reference/tools`:

```
python3 refsearch.py find  <words>            # ranked: best 60 entries
python3 refsearch.py scan  <words>            # unranked: every entry containing any word, paged
python3 refsearch.py sweep <name> -q "<what>" # every entry in the library, paged, with a ledger
python3 refsearch.py show  <title words> -f <file part>   # full text of entries
python3 refsearch.py note  <name> <text>      # save a finding next to a sweep
python3 refsearch.py status                   # how far each sweep has gone
```

Common options: `-f <path part>` limits to files or folders (repeatable), `--full` prints whole entries, `--brief N`, placed before the command word (`refsearch.py --brief 0 sweep x`), sets how much of the effect follows each title in compact output (default 48, 0 for titles only). `scan` also takes `--all`, `--not <word>`, `--regex`, `--page`, `--size`.

## What the owner wants back

Cases, with the game and the source line. "This game did this, that game did the opposite." Stop there unless asked for more. Do not turn a case into a mod or a ruling for KCUPDH.

## Save every search

Owner 2026-12-29: every search is saved. After answering, write one file in `docs/reference/search-results/` named `YYYY.MM.DD_HH.MM_<what-was-searched>.md` (local time, short hyphenated topic). It holds the owner's question, what was searched and how far (commands, folders, entries read out of the total, what was not searched), the cases with game and source line, and any remark the owner made on reading them. A sweep that runs over several sessions keeps one file and is updated.

## Three levels

**1. find.** Start here. Give it the words an entry would use, in Korean, several ways of saying the same thing. Read the hits with `--full`.

**2. scan.** When find looks thin, or the owner says to look harder. List 10 to 20 words and phrasings for the idea and scan for any of them. Read every page of the result, not the first one. Say how many entries matched and how many you read.

**3. sweep.** Only when the owner asks for it: "sweep", "scrape the barrel", "바닥까지 긁어", "다 읽어", or any plain order to read everything however slow. A sweep reads every entry, with no filter and no judgment about which sections look relevant.

Sweep rules:
- Start with `sweep <name> -q "<the question>"`. Run the same command again for each next page. The ledger in `tools/sweeps/<name>.json` records the position, so a sweep continues in a later session.
- Do not skip a page, and do not stop because recent pages had no hits.
- After each page, save every possible hit with `note <name> "<file> L<line> <why>"`. Notes are the only thing that survives when the conversation is summarized.
- In every reply during a sweep, state the position from the ledger (entries read, total, percent). Never describe a partial sweep as complete.
- The owner may limit a sweep to a folder: `sweep <name> -f deckbuilding`.

Size, so nobody is surprised: in compact form the whole library is about 9 million characters, around 300 pages. One conversation holds roughly 8 to 10 pages before it has to summarize. A full sweep therefore runs across many sessions, or across subagents if the owner asks for them. A sweep of one genre folder is usually 5 to 30 pages.

## Limits

- `find` and `scan` can only return what the words ask for. They give more cases of an idea already named and cannot surface an idea nobody has named (seen 2026-12-29: a scan built from the vectors a sweep had found returned the same vectors again). For "what else is there" questions, sweep a folder. For "who else did X" questions, scan.

- `find` and `scan` match text. An entry that describes the idea in words you did not try is missed. That is what sweep is for.
- In many files the entry title is a proper name (a card, an item), so the compact output shows the start of the effect too. Use `show` or `--full` before citing an entry.
- Entries are another game's rules as written by a summarizing pass. Check the source line before relying on a detail.
