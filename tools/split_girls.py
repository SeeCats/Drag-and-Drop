#!/usr/bin/env python3
"""
split_girls.py - regenerate the crew's game art from the master Base.svg.

Reads  assets/girls/src/Base.svg (the Inkscape master; .gdignore'd, never imported)
Writes assets/girls/wing.svg    (wing only, forced WHITE - the engine tints it per element)
       assets/girls/maggie.svg  (body + MaggieHair)
       assets/girls/cindy.svg   (body + CindyHair*)
       assets/girls/emma.svg    (body + EmmaHair*)

All outputs keep the master's full canvas, so the parts stay REGISTERED: stacking
wing + body at the same rect in Godot reassembles the character with zero placement work.

Game hygiene (the ThorVG gotchas, enforced every run): <image>, <text>, and any
display:none element are stripped from every output.

Run from the repo root:  python3 tools/split_girls.py
"""

import copy
import os
import re
import sys
import xml.etree.ElementTree as ET

SVG = "http://www.w3.org/2000/svg"
INK = "http://www.inkscape.org/namespaces/inkscape"
ET.register_namespace("", SVG)
ET.register_namespace("inkscape", INK)
ET.register_namespace("sodipodi", "http://sodipodi.sourceforge.net/DTD/sodipodi-0.0.dtd")
ET.register_namespace("xlink", "http://www.w3.org/1999/xlink")

SRC = "assets/girls/src/Base.svg"
OUT_DIR = "assets/girls"

# The wing is the one big non-body path; everything tagged *Hair belongs to a girl.
WING_FILL = "#1ffafa"
HAIR = {
    "maggie": ["MaggieHair"],
    "cindy": ["CindyHair", "CindyHairBun"],
    "emma": ["EmmaHair", "EmmaHairbub", "EmmaHairBun"],
}
ALL_HAIR = [label for labels in HAIR.values() for label in labels]


def label_of(el):
    return el.get(f"{{{INK}}}label", "")


def is_junk(el):
    tag = el.tag.split("}")[-1]
    if tag in ("image", "text"):
        return True
    return "display:none" in (el.get("style") or "")


def is_wing(el):
    return WING_FILL in (el.get("style") or "")


def prune(parent, keep):
    """Removes junk always, and any element failing keep(el); recurses into groups."""
    for child in list(parent):
        tag = child.tag.split("}")[-1]
        if tag in ("defs", "namedview", "metadata"):
            continue
        if is_junk(child) or not keep(child):
            parent.remove(child)
        elif tag == "g":
            prune(child, keep)


def emit(tree, keep, path, force_fill=None):
    out = copy.deepcopy(tree)
    prune(out.getroot(), keep)
    if force_fill:
        for el in out.getroot().iter():
            style = el.get("style")
            if style and "fill:" in style:
                el.set("style", re.sub(r"fill:#[0-9a-fA-F]+", "fill:" + force_fill, style))
    out.write(path, encoding="unicode", xml_declaration=True)
    print(f"  wrote {path} ({os.path.getsize(path)} bytes)")


def main():
    if not os.path.exists(SRC):
        sys.exit(f"master not found: {SRC} (run from the repo root)")
    tree = ET.parse(SRC)

    def keep_wing(el):
        tag = el.tag.split("}")[-1]
        return tag == "g" or (is_wing(el) and label_of(el) != "FarWing")

    emit(tree, keep_wing, f"{OUT_DIR}/wing.svg", force_fill="#ffffff")

    # Hand-drawn far wing (optional): label the path "FarWing" in the master (any fill).
    if any(label_of(el) == "FarWing" for el in tree.getroot().iter()):
        def keep_far(el):
            tag = el.tag.split("}")[-1]
            return tag == "g" or label_of(el) == "FarWing"
        emit(tree, keep_far, f"{OUT_DIR}/wing_far.svg", force_fill="#ffffff")
    else:
        print("  (no FarWing layer in the master - wing_far.svg skipped)")

    for girl, hair in HAIR.items():
        def keep_girl(el, hair=hair):
            tag = el.tag.split("}")[-1]
            if tag == "g":
                return True
            if is_wing(el) or label_of(el) == "FarWing":
                return False
            if label_of(el) in ALL_HAIR:
                return label_of(el) in hair
            return True
        emit(tree, keep_girl, f"{OUT_DIR}/{girl}.svg")
    print("done - reimport in the editor picks the changes up")


if __name__ == "__main__":
    main()
