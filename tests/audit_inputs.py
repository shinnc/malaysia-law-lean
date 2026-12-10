"""Shared prerequisite for checks which need the regenerated corpus."""

DOCUMENTS = ("const", "act136", "act265", "act388", "act56", "act574", "act709")
NEEDS_CORPUS = "requires regenerated PDFs and parsed tables (scripts/regenerate.sh)"


def require_parsed(root):
    parsed = root / "data/parsed"
    if not parsed.exists():
        print(f"SKIP: {NEEDS_CORPUS}")
        raise SystemExit(0)
    expected = {f"{document}.json" for document in DOCUMENTS}
    structures = {path.name for path in (parsed / "structure").glob("*.json")}
    if structures != expected:
        raise ValueError(f"Expected all seven parsed structures. File differences: {structures ^ expected}")
    return parsed
