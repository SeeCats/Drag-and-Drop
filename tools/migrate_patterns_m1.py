"""One-shot M1 migration: embeds each monster's pattern*.tres into its monster .tres as sub-resources.

Old Pattern (type, base, mult, anti, anti_type) -> new Pattern (base/mult/anti + a colour per die).
The ANTI die takes anti_type's element; base/mult take the other two in RGB order, which is exactly
what the PC screen's stand-in showed, so behaviour and visuals are unchanged. Run from the repo root.
"""
import re
import sys
from pathlib import Path

OLD_DEFAULTS = {"base": 3, "mult": 4, "anti": 3, "anti_type": 0}
RGB = [0, 1, 2]  # Rollables.Element RED, GREEN, BLUE


def read_props(text):
    """Returns the key = int lines under [resource] as a dict."""
    body = text.split("[resource]", 1)[1]
    return {k: int(v) for k, v in re.findall(r"^(\w+) = (-?\d+)\s*$", body, re.M)}


def convert_pattern(props):
    """Old pattern fields (with old defaults filled in) -> new field dict."""
    p = {**OLD_DEFAULTS, **props}
    anti_color = p["anti_type"]
    others = [e for e in RGB if e != anti_color]
    return {"base": p["base"], "base_color": others[0], "mult": p["mult"],
            "mult_color": others[1], "anti": p["anti"], "anti_color": anti_color}


def migrate(monster_path, root):
    """Rewrites one monster .tres with embedded patterns; returns the pattern files it absorbed."""
    text = monster_path.read_text(encoding="utf-8")
    ext = dict(re.findall(r'\[ext_resource type="Resource"[^\]]*path="res://([^"]+)" id="([^"]+)"\]', text))
    ext = {v: k for k, v in ext.items()}  # id -> path
    order = re.findall(r'ExtResource\("([^"]+)"\)', text.split("pattern_list = ", 1)[1].splitlines()[0])[1:]
    subs, absorbed = [], []
    for n, rid in enumerate(order, 1):
        path = root / ext[rid]
        fields = convert_pattern(read_props(path.read_text(encoding="utf-8")))
        lines = [f'[sub_resource type="Resource" id="Pattern_{n}"]', 'script = ExtResource("2_ptn")']
        lines += [f"{k} = {v}" for k, v in fields.items()]
        subs.append("\n".join(lines))
        absorbed.append(path)
    head, res = text.split("[resource]", 1)
    head = "\n".join(l for l in head.splitlines()
                     if not (l.startswith('[ext_resource type="Resource"') and "_pattern" in l)).rstrip()
    new_list = ", ".join(f'SubResource("Pattern_{n}")' for n in range(1, len(order) + 1))
    res = re.sub(r"^pattern_list = .*$", f'pattern_list = Array[ExtResource("2_ptn")]([{new_list}])', res, flags=re.M)
    monster_path.write_text(head + "\n\n" + "\n\n".join(subs) + "\n\n[resource]" + res, encoding="utf-8")
    return absorbed


if __name__ == "__main__":
    root = Path(sys.argv[1] if len(sys.argv) > 1 else ".")
    for name in ["slime", "alligator", "ghost", "alien", "spiral", "sun"]:
        done = migrate(root / f"character/monster/{name}/{name}.tres", root)
        print(name, "absorbed", [p.name for p in done])
