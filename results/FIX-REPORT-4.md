# Round-four fix report

This is a summary of the local pilot's round-four results for the release inputs.

- The parser separated the 35 misplaced Penal Code explanations and exceptions
  checked by the reviewer. The parser also addressed marked illustrations
  and tested line positions and page boundaries against the embedded PDF text.
- The Lean generator added per-document reference ID uniqueness and partition
  checks. Mutation tests rejected a missing unchecked row, dropped checked
  outcomes, and IDs moved between the checked and unchecked lists.
- The release inputs yielded 6,902 provision units and 3,156 reference rows.
  Of the 26 candidates, 25 had Lean table certificates. All 26 full candidate
  citations matched the PDF on their stated pages using Poppler reading order.
- The original run reported 5 dangling targets, 20 inactive targets and 1
  editorial repeal note. Reviewed verdicts combine these categories with
  the context on the page and are published in the findings exports.
- The independent replay reported deterministic generated outputs. Its
  clean Lean build took about 152 seconds and reached about 6.1 GB of
  maximum resident memory. Runtime depends on the machine and cache state.
- The local pilot could not verify current reprint status in its automated
  report. The reviewer separately compared portal listings and PDF hashes
  on 2026-12-09. Those checks leave later amendments unverified.

The source review sampled extraction, precision and layout. The
[review summary](../docs/review-summary.md) records the open scope,
partition and parser issues. [Release verification](../docs/VERIFICATION.md)
covers the text-free build.
