"""Check the 94 PDF-side verdicts. Run after reference extraction."""
import csv
import json
import sys
from collections import Counter
from pathlib import Path

from audit_inputs import require_parsed

ROOT = Path(__file__).resolve().parent.parent


def run(root, intermediate=False):
    require_parsed(root)
    refs = json.loads((root / "data/parsed/references.json").read_text())
    cases = list(csv.DictReader((ROOT / "tests/reference_verdicts.csv").open()))
    tally = Counter()
    failures = []
    for case in cases:
        candidates = [ref for ref in refs
                      if ref["document"] == case["document"] and ref["page"] == int(case["pdf_page"])
                      and case["quote"].casefold() in ref["quote"].casefold()
                      and (ref["location_id"] == case["location"] or ref["target"] == case["target"])]
        flagged = [ref for ref in candidates
                   if ref["resolution"] in {"inactive", "absent"} and ref["target"] == case["target"]
                   and not ref.get("explicit_repeal", False)]
        verdict = case["verdict"]
        if verdict.startswith("false positive"):
            if flagged:
                failures.append(case)
                tally["false positives remaining"] += 1
            else:
                tally["false positives cleared"] += 1
        elif flagged and ("historical" not in verdict or any(ref.get("historical") for ref in flagged)):
            tally["historical retained" if "historical" in verdict else "genuine retained"] += 1
        else:
            failures.append(case)
            tally["positive missing"] += 1
    print(dict(tally))
    if not intermediate:
        assert not failures, [(r["ref_id"], r["location"], r["quote"]) for r in failures]
    return failures


if __name__ == "__main__":
    for row in run(Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT, "--intermediate" in sys.argv):
        print(row["verdict"], row["location"], row["quote"], row["target"])
