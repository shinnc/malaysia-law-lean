"""Replay reviewed scope and recall examples against the output and cached PDF text."""
import argparse
import csv
import json
import re
from collections import defaultdict
from pathlib import Path

from audit_inputs import require_parsed

ROOT = Path(__file__).resolve().parents[1]
parser = argparse.ArgumentParser()
parser.add_argument("root", nargs="?", type=Path, default=ROOT)
parser.add_argument("--summary", action="store_true")
args = parser.parse_args()
PARSED = require_parsed(args.root)
rows = json.loads((PARSED / "references.json").read_text())
current = defaultdict(set)
for row in rows:
    key = row["document"], row["page"], row["location_id"], row["quote"]
    current[key].add((row["target"] or "", row["resolution"]))

expected = defaultdict(set)
reviewed_wrong = defaultdict(set)
with Path(__file__).with_suffix(".csv").open() as file:
    for row in csv.DictReader(file):
        key = row["document"], int(row["page"]), row["location"], row["quote"]
        expected[key].add((row["target"], row["resolution"]))
        reviewed_wrong[key].update(row["reviewed_wrong_targets"].split())

pages = {doc: json.loads((PARSED / "text" / f"{doc}.json").read_text())
         for doc in {key[0] for key in expected}}
failures = []
matched = 0
for key, outcomes in expected.items():
    doc, page, _, quote = key
    source = pages[doc][page - 1]["layout"]
    normalize = lambda text: re.sub(r"\s+", "", text).casefold()
    # A citation can continue on the next physical page of the reprint.
    if normalize(quote) not in normalize(source):
        source += pages[doc][page]["layout"]
    assert normalize(quote) in normalize(source), (doc, page, quote)
    if current[key] != outcomes:
        failures.append((key, outcomes, current[key]))
    matched += len(current[key] & outcomes)
print(f"{len(expected) - len(failures)}/{len(expected)} PDF mentions, "
      f"{matched}/{sum(map(len, expected.values()))} outcomes matched")
wrong_matches = sum(
    any(target == wrong and verdict == "resolved"
        for (*location, quote), outcomes in current.items()
        if tuple(location) == key[:3] and (quote.casefold() in key[3].casefold()
                                          or key[3].casefold() in quote.casefold())
        for target, verdict in outcomes)
    for key, wrong_targets in reviewed_wrong.items() for wrong in wrong_targets
)
print(f"{wrong_matches}/{sum(map(len, reviewed_wrong.values()))} reviewed wrong targets still resolved")
if not args.summary:
    assert not failures and not wrong_matches, (failures, wrong_matches)
