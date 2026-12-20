# Malaysian federal law in Lean 4

[![Check public findings](https://github.com/shinnc/malaysia-law-lean/actions/workflows/check.yml/badge.svg?branch=main)](https://github.com/shinnc/malaysia-law-lean/actions/workflows/check.yml)

**Live site:** <https://malaysia-law-lean.pages.dev/>

This research project parses English reprints of the Federal Constitution and
six Acts from the Attorney General's Chambers (AGC), then uses Lean 4 to check
whether extracted cross-references resolve in the generated provision tables.

The audit flagged **26 records**. The review classified **9 as apparent drafting
faults**, **16 as historical references**, and **1 as an editorial note**. The
nine genuine rows cover eight distinct apparent textual faults. Two records
cover two targets of one printed citation. The editorial note records a repeal.

## How verdicts were produced

The pipeline flags candidates. An AI-assisted review checked the PDF context
for all 26 records. The validation also records visual spot checks on selected
pages. The publication joins the regenerated candidates to the reviewed
verdicts and reasons in [data/verdicts.csv](data/verdicts.csv) by finding ID.
The extraction's `historical` flag records past-use context and remains true for
the editorial note.

Parts of the pipeline, proofs, review and site were produced with AI coding
assistants under Shinn Chong's direction. Builds and tests checked the results.
Findings are automated and AI-assisted and have not been reviewed by a lawyer.

## Browse

Open [site/index.html](site/index.html) in a browser. The findings page has
filters for document and verdict. Each finding gives the provision, a short
printed reference, the reviewer’s reason, and the official PDF page. The
[CSV](results/faults.csv) and [JSON](results/faults.json) contain the same findings.

## Verify and reproduce

[Check public findings](.github/workflows/check.yml) runs on pull requests,
pushes to `main` and manual runs in GitHub Actions. It rebuilds the site,
checks for uncommitted changes, runs Python tests, and builds and audits the
Lean proofs. It also tests that Lean or the audit rejects invalid proofs.
Each run downloads seven reprints from AGC and checks their SHA-256 digests
against [the reviewed sources](results/sources.json) before parsing them.
The runner regenerates the test data and checks the quotes and findings.
The workflow fails if a download fails, a digest changes or any test skips.
The PDFs and parsed text stay on the temporary runner.

Run `lake build` with the Lean version in `lean-toolchain`. The Lean proof tables
are included. Use `uv run --frozen python tools/build_site.py` to rebuild the
static site from its tracked inputs. Allow about 6 GB of free RAM for a clean
Lean build. The measured peak child memory and elapsed time are in the
[verification results](docs/VERIFICATION.md).

For a full local run, install `uv`, Python 3.15.3, `elan`, and Poppler's
`pdftotext`. Run `scripts/regenerate.sh` from the project root to download the
official PDFs, parse them, rebuild Lean, check the quotes, and open the
loopback-only full-text viewer. Read [REPRODUCE.md](REPRODUCE.md) for setup and
output locations.

## What Lean checks

A live-reference theorem checks that the generated target exists and is marked
active. Failure certificates check that a target is absent or has an inactive
status in the tables selected by the Python generator. Lean does not verify
that the generator chose the right table for a failure certificate. It also
checks provision and reference ID uniqueness, list counts, and that the outcome lists contain the same reference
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
citations or choose the wrong target. Articles 152 and 160b of the Federal
Constitution name Malay as the national language and provide for a prescribed
Malay text of the Constitution to prevail in a conflict. The study leaves the
authoritative text for each instrument, later amendments and legal effect
unverified. Check the Malay text and applicable amendments before relying on
a finding. The [review summary](docs/review-summary.md) describes known parser
and proof gaps. [Source reprints](site/about.html#const).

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

## Terms of use and licence

The AGC portal terms distinguish online versions and print-outs from official
printed reprints and Gazette copies. The terms direct readers to Percetakan
Nasional Malaysia Berhad for authoritative printed Gazette copies and carry
AGC's copyright notice. [AGC portal terms](https://lom.agc.gov.my/tnc.php).

This publication includes only short citation excerpts. The MIT licence covers
Shinn Chong's code and findings. PyMuPDF is available under AGPL 3.0 or an
Artifex commercial licence and runs in the local pipeline. The static site
bundles no PyMuPDF code. [LICENSE](LICENSE) · [NOTICE](NOTICE).

## Disclaimer

Unofficial research project. Not legal advice. Independent of the Attorney General's Chambers (AGC) and the Government of Malaysia.
Only short citation excerpts are quoted. the AGC portal terms distinguish its online versions and print-outs from official printed reprints and Gazette copies. Get authoritative printed Gazette copies from Percetakan Nasional Malaysia Berhad.
Findings are automated and AI-assisted and may be wrong. Check the cited reprint and the applicable law before relying on them.

[AGC portal terms](https://lom.agc.gov.my/tnc.php) · [Full disclaimer](DISCLAIMER).
