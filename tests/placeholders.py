"""Compare the parsed placeholders with a Poppler census of the printed body."""
import json
import re
import subprocess
import sys
from collections import Counter
from pathlib import Path

from audit_inputs import require_parsed

ROOT = Path(__file__).resolve().parent.parent
WINDOWS = {"const": (19, 430), "act388": (11, 87), "act136": (13, 86),
           "act709": (11, 100), "act265": (11, 110), "act56": (13, 103), "act574": (31, 249)}
CUE = re.compile(r"\( *(deleted|repealed|omitted|there (?:is|are) no)\b", re.I)
EXPECTED = {
    "act265": {*(str(i) for i in (*range(34, 37), *range(45, 57), 95, 96)),
               "69b", "69c", "69d", "69e"},
    "act574": {str(i) for a, b in [(14, 16), (41, 42), (54, 55), (59, 64), (66, 70),
                                 (73, 74), (244, 245), (310, 311), (478, 489)]
               for i in range(a, b + 1)},
}


def run(root, summary=False):
    require_parsed(root)
    missing = mismatches = matched = 0
    for doc, (start, end) in WINDOWS.items():
        data = json.loads((root / f"data/parsed/structure/{doc}.json").read_text())
        notes = {n["page"] for n in data["notes"] if n["kind"] == "notes_page"}
        raw = subprocess.check_output(["pdftotext", "-layout", "-f", str(start), "-l", str(end),
                                       str(root / f"data/raw/{doc}.pdf"), "-"], text=True)
        printed = Counter((p, token.lower()) for p, page in enumerate(raw.split("\f"), start)
                          if p not in notes for token in CUE.findall(" ".join(page.split())))
        accounted = Counter()
        range_lines = set()
        for unit in data["units"]:
            if unit["status"] == "in_force":
                continue
            evidence = unit["status_evidence"]
            if not evidence or evidence["source"] != "printed placeholder":
                continue
            page, quote = evidence["page"], evidence["quote"]
            match = CUE.search(quote)
            if not match:
                continue
            if re.search(r"[-–—−]", quote[:match.start()]):
                key = (page, quote)
                if key in range_lines:
                    continue
                range_lines.add(key)
            accounted[page, match[1].lower()] += 1
        untracked = printed - accounted
        tracked = printed & accounted
        if untracked:
            print(f"{doc} untracked", dict(untracked))
        mismatches += untracked.total()
        matched += tracked.total()
        inactive = {u["label"] for u in data["units"] if u["kind"] == "s" and u["status"] != "in_force"}
        missing += len(EXPECTED.get(doc, set()) - inactive)
    print(f"printed placeholders matched: {matched}; unmatched: {mismatches}; missing range sections: {missing}")
    if not summary:
        assert missing == mismatches == 0


if __name__ == "__main__":
    run(Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT, "--summary" in sys.argv)
