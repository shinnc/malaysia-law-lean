"""A gap citation uses the page where the designation is enacted."""
import sys
from pathlib import Path

from audit_inputs import require_parsed

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "tools"))
from checks import designation_evidence
from common import PARSED, load

require_parsed(PARSED.parent.parent)
doc = load(PARSED / "structure/act265.json")
s37 = next(unit for unit in doc["units"] if unit["id"] == "act265/s37")
quote, page = designation_evidence(s37, doc)
assert page == 41 and quote.startswith("37. (1) (a)"), (quote, page)
print(f"Act 265 section 37 evidence: PDF page {page}, {quote}")
