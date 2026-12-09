"""Check generated Lean source without treating quoted statute text as Lean code."""
import re
from pathlib import Path

FORBIDDEN = re.compile(r"\b(sorry|admit|sorryAx|native_decide|axiom|implemented_by|extern|unsafe)\b")
STRING = re.compile(r'"(?:\\.|[^"\\])*"', re.S)


def forbidden(source):
    stripped = STRING.sub(lambda match: "\n" * match[0].count("\n") + " ", source)
    return [(stripped.count("\n", 0, match.start()) + 1, match[0]) for match in FORBIDDEN.finditer(stripped)]


def main():
    files = [Path("MyLaw.lean"), *sorted(Path("MyLaw").rglob("*.lean"))]
    failures = [(file, line, term) for file in files for line, term in forbidden(file.read_text())]
    if failures:
        for file, line, term in failures:
            print(f"{file}:{line}: forbidden Lean construct {term}")
        raise SystemExit(1)
    print(f"Audit: scanned {len(files)} Lean files for forbidden constructs outside strings.")


if __name__ == "__main__":
    main()
