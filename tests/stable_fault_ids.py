"""Change Article 4's status in memory and compare unaffected findings."""
import sys
from pathlib import Path

from audit_inputs import require_parsed

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

from checks import audit_references
from common import PARSED, load
from references import Catalog, extract

require_parsed(ROOT)
docs = [load(PARSED / "structure" / f"{doc['id']}.json") for doc in load(PARSED / "extraction.json")]


def run():
    catalog = Catalog(docs)
    findings = {}
    for doc in docs:
        refs = extract(catalog, doc)
        certs = {ref["id"]: "MyLaw.Refs." + ref["id"].replace("-", "_") for ref in refs}
        for fault in audit_references(doc, refs, certs):
            key = (fault["document"], fault["location_id"], fault["page"], fault["quote"], fault["kind"],
                   next(ref["target"] for ref in refs if ref["id"] == fault["reference_id"]))
            findings[key] = fault["id"]
    return findings


before = run()
assert not any(key[4] == "self_reference" for key in before)
const = next(doc for doc in docs if doc["id"] == "const")
art4 = next(unit for unit in const["units"] if unit["id"] == "const/art4")
assert art4["status"] == "in_force"
art4["status"] = "repealed"
after = run()
common = before.keys() & after.keys()
unrelated = {key for key in common if not key[1].startswith("const/art4/") and key[-1] != "const/art4"}
changed = sum(before[key] != after[key] for key in unrelated)
new = after.keys() - before.keys()
false_article_hits = [key for key in new if key[3] in {"section 2 or section 4", "sections 4, 7 and 8"}]
assert not false_article_hits and unrelated and changed == 0
print(f"Article 4 mutation: {len(new)} new findings, {len(false_article_hits)} of the two reviewed false findings")
print(f"Article 4 mutation: {len(before)} to {len(after)} findings, {len(unrelated)} unrelated retained, {changed} changed IDs")
