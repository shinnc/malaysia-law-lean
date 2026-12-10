"""Compare Poppler section-margin numeric markers with the parsed section tree."""
import argparse
import json
import re
from pathlib import Path

from audit_inputs import require_parsed

parser = argparse.ArgumentParser()
parser.add_argument("root", nargs="?", type=Path, default=Path(__file__).resolve().parents[1])
parser.add_argument("--summary", action="store_true")
args = parser.parse_args()
parsed = require_parsed(args.root)
section = re.compile(r"^\s*[*†‡]?\s*(\d+(?: *[a-z]{1,4})?) *\.\s*(.*)", re.I)
# Last physical page of the body before appendices or Schedule tables.
body_end = {"const": 332, "act388": 83, "act136": 86, "act709": 99,
            "act265": 105, "act56": 103, "act574": 249}
marker = re.compile(r"^\((\d+[a-z]*)\)\s+\S", re.I)
def ordinal(label):
    match = re.fullmatch(r"(\d+)([a-z]*)", label, re.I)
    return (int(match[1]), match[2].lower()) if match else (0, "")


for path in sorted((parsed / "structure").glob("*.json")):
    document = json.loads(path.read_text())
    pages = json.loads((parsed / "text" / path.name).read_text())
    units = document["units"]
    sections = [u for u in units if u["kind"] in {"art", "s"}]
    keys = {(u["page"], u["label"]): u["id"] for u in sections}
    section_ids = {u["label"]: u["id"] for u in sections}
    children = {(u["parent"], u["label"]) for u in units if u["kind"] in {"clause", "subsection"}}
    skipped = {u["page"] for u in document["notes"] if u["kind"] == "notes_page"}
    section_id = None
    missing = []
    seen = set()
    for page in pages[sections[0]["page"] - 1:body_end[path.stem]]:
        if page["page"] in skipped:
            continue
        for raw in page["layout"].splitlines():
            running_article = re.search(r"Federal Constitution\s+\[Article (\d+[a-z]*)\]", raw, re.I)
            if running_article and path.stem == "const":
                current_label = section_id.rsplit("/art", 1)[-1] if section_id else ""
                if ordinal(running_article[1]) >= ordinal(current_label):
                    section_id = section_ids.get(running_article[1].lower(), section_id)
                continue
            match = section.match(raw)
            if match and (candidate := keys.get((page["page"], match[1].lower().replace(" ", "")))) and candidate not in seen:
                seen.add(candidate)
                section_id = candidate
                line = match[2]
            elif len(raw) - len(raw.lstrip()) <= 4:
                line = raw.lstrip()
            else:
                continue
            marker_match = marker.match(line)
            if (marker_match and section_id and (section_id, marker_match[1].lower()) not in children):
                missing.append((section_id, page["page"], line))
    print(f"{path.stem}: {len(missing)} unmatched margin markers")
    for row in missing:
        print(" ", *row)
    if not args.summary:
        assert not missing, missing
        if path.stem == "act56":
            assert ("act56/s32", "2") in children
