"""Write the current pilot summary from deterministic pipeline outputs."""
from collections import Counter

from common import PARSED, RESULTS, load


def main():
    references = load(PARSED / "reference-counts.json")
    summary = load(RESULTS / "summary.json")
    verification = load(RESULTS / "verification.json")
    lines = [
        "# Malaysian federal law in Lean 4", "",
        "This pilot reads the AGC English reprint only, as at its stated date. Which language text is authoritative may differ by instrument and was not checked. The Malay text and later amendments may differ.", "",
        "Lean checks reference outcomes against the generated provision tables. A **table-checked**",
        "candidate has a Lean certificate for an absent or inactive target in those tables. PDF quote",
        "verification confirms the printed words and page. Scope and legal effect require separate review.",
        "For each reprint, Lean checks the reference counts, ID uniqueness, and that every extracted",
        "reference ID occurs once among the live checks, failure certificates and unchecked rows.", "",
        "The historical flag identifies contextual evidence of past use.", "",
        "Illustration units in Acts 136, 56 and 574 contain their printed headings and examples,",
        "including example labels and continuation lines. The parser stores marked Explanations,",
        "Exceptions and provisos in separate units. The boundary scan checks line starts and margins.",
        "Reference recall is measured on the cached pages and remains incomplete.", "",
        "| Reprint | As at | Sections or articles | Subdivisions | References | Resolved | Unresolved |",
        "| --- | --- | ---: | ---: | ---: | ---: | ---: |",
    ]
    for entry in load(PARSED / "extraction.json"):
        doc = entry["id"]
        units = load(PARSED / "structure" / f"{doc}.json")["units"]
        counts = Counter(unit["kind"] for unit in units)
        subdivisions = sum(counts[k] for k in ("clause", "subsection", "paragraph", "subparagraph", "item"))
        refs = references[doc]
        lines.append(f"| {entry['title']} | {entry['reprint_as_at']} | {counts['s'] + counts['art']} | "
                     f"{subdivisions} | {refs['total']} | {refs['resolved']} | {refs['unresolved']} |")
    lines += ["", f"The pipeline exported {summary['total']} candidates, including {verification['table_checked']} "
              "table-checked candidates. Current reprint status is unverified for every candidate.", "",
              "| Candidate kind | Count |", "| --- | ---: |"]
    lines += [f"| {kind.replace('_', ' ')} | {count} |" for kind, count in summary["by_kind"].items()]
    lines += ["", "The pilot uses the locally cached PDFs and Lean core. The source URLs, dates and",
              "PDF hashes are recorded in [the acquisition manifest](../../data/raw/MANIFEST.json).", ""]
    (RESULTS / "REPORT.md").write_text("\n".join(lines), encoding="utf-8")
    print("Wrote .local/results/REPORT.md from the current reprint counts and verified findings.")


if __name__ == "__main__":
    main()
