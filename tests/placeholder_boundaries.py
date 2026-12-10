"""A printed placeholder owns only its marker and has no children."""
import argparse
import json
from pathlib import Path

from audit_inputs import require_parsed

parser = argparse.ArgumentParser()
parser.add_argument("root", nargs="?", type=Path, default=Path(__file__).resolve().parents[1])
parser.add_argument("--summary", action="store_true")
args = parser.parse_args()
parsed = require_parsed(args.root)
violations = []
for path in sorted((parsed / "structure").glob("*.json")):
    units = json.loads(path.read_text())["units"]
    assert units, path
    parents = {unit["parent"] for unit in units}
    for unit in units:
        if unit["status"] == "in_force":
            continue
        lines = unit["lines"]
        if unit["id"] in parents or len(lines) > 1:
            violations.append((unit["id"], unit["page"], lines))
print(f"{len(violations)} non-in-force units own extra text or children")
if not args.summary:
    assert not violations, violations
