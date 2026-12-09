"""Write a stable manifest of cached inputs and regenerated pilot outputs."""

import hashlib

from common import PARSED, RAW, RESULTS, ROOT

paths = [
    *RAW.glob("*"),
    *(ROOT / "data" / name for name in ("reference-context.json", "parse-overrides.json")),
    *PARSED.rglob("*.json"),
    *(ROOT / "MyLaw").rglob("*.lean"),
    ROOT / "MyLaw.lean",
    *(RESULTS / name for name in (
        "faults.csv", "faults.json", "summary.json", "reference-sample.json",
        "section-spot-checks.txt", "verification.json",
    )),
]
rows = [f"{hashlib.sha256(path.read_bytes()).hexdigest()}  {path.relative_to(ROOT).as_posix()}"
        for path in sorted(paths)]
content = "\n".join(rows) + "\n"
(RESULTS / "reproducibility.sha256").write_text(content, encoding="utf-8")
print(f"SHA-256 manifest: {len(rows)} files, {hashlib.sha256(content.encode()).hexdigest()}")
