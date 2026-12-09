# Malaysian federal law in Lean 4

This research project parses English reprints of the Federal Constitution and
six Acts from the Attorney General's Chambers (AGC), then uses Lean 4 to check
whether extracted cross-references resolve in the generated provision tables.

The audit flagged **26 records**. Review classified **10 as genuine faults**
and **16 as historical references**. A genuine fault is a citation that
appears broken or outdated in the reviewed reprint. A historical reference points
to earlier law where the surrounding text gives a reason to refer to it.
Two records cover two targets of one printed citation. The genuine count
includes one AGC editorial note about a repeal.

## Browse

Open [site/index.html](site/index.html) in a browser. The findings page has
filters for document and verdict. Each finding gives the provision ID, a short
printed reference, the reviewer’s reason, and the official PDF page. The
[CSV](results/faults.csv) and [JSON](results/faults.json) contain the same findings.

## Verify and reproduce

Run `lake build` with the Lean version in `lean-toolchain`. The Lean proof tables
are included. Use `uv run --frozen python tools/build_site.py` to rebuild the
static site from its tracked inputs. [Verification results](docs/VERIFICATION.md)
record the checks run for this release.

For a full local run, install `uv`, Python 3.11, `elan`, and Poppler's
`pdftotext`. Run `scripts/regenerate.sh` from the project root to download the
official PDFs, parse them, rebuild Lean, check the quotes, and open the
loopback-only full-text viewer. Read [REPRODUCE.md](REPRODUCE.md) for setup and
output locations.

## What Lean checks

A live-reference theorem checks that the generated target exists and is marked
active. Failure certificates check that a target is absent or has an inactive
status in the generated tables. Lean also checks provision and reference ID
uniqueness, list counts, and that the outcome lists contain the same reference
IDs as the full generated reference list. The partition is a check on IDs.
Lean verifies table lookups for 25 findings. The AGC editorial note has PDF
evidence.

The public Lean modules keep IDs, page numbers, status flags, target links, and
SHA-256 digests. Each provision digest hashes the UTF-8 bytes of its parsed body
lines joined with a newline. Each reference digest hashes the UTF-8 bytes of
the extracted citation. Digests support comparison with a local regeneration.
The Lean theorems do not recalculate them or compare them to the PDFs. The
full local pipeline keeps the text on disk so the parser and viewer can use it,
and separately checks printed quotes with Poppler. It emits the same text-free
Lean format.

The checks cover the English reprints at their stated dates. Parsing can miss
citations or choose the wrong target. The checks leave later amendments, the
authoritative language, and legal effect unverified. The
[review summary](docs/review-summary.md) describes known parser and proof gaps.

## Sources and reprint dates

Source: Attorney General's Chambers, Malaysia. The Contracts Act date is the
date through which the cover says amendments were included.

| Document | Reprint date |
| --- | --- |
| Federal Constitution | 2025-11-30 |
| Interpretation Acts 1948 and 1967 (Act 388) | 2015-05-01 |
| Contracts Act 1950 (Act 136) | 2006-01-01 |
| Personal Data Protection Act 2010 (Act 709) | 2026-09-15 |
| Employment Act 1955 (Act 265) | 2023-08-01 |
| Evidence Act 1950 (Act 56) | 2017-11-01 |
| Penal Code (Act 574) | 2023-07-04 |

[Official PDF links](site/about.html) and [source metadata](results/sources.json).

## Terms of use of source

AGC describes downloads as for reference. Section 3 of the Copyright Act 1987
excludes official legislative texts from the definition of a literary work.
The portal gives no explicit licence to republish its reprints, and the status
of its editorial material is unclear. This publication includes only short
citation excerpts. The [MIT licence](LICENSE) covers Shinn Chong's code and
findings. [NOTICE](NOTICE) describes the exclusions. [AGC terms of use](https://lom.agc.gov.my/tnc.php).

## Disclaimer

Unofficial research project. Not legal advice. Not affiliated with or endorsed by the Attorney General's Chambers of Malaysia or the Government of Malaysia.
Law text is not reproduced here; for the law, use the official source at lom.agc.gov.my.
Online reprints are not the authentic Gazette text (Interpretation Acts 1948 and 1967 s.61; Revision of Laws Act 1968).
Findings are automated and may be wrong; check against the official reprint before relying on them.
