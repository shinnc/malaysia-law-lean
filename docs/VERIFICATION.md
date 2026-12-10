# Release verification

The public site has 30 pages for 26 flagged records in seven dated English
reprints. The verdicts are 9 apparent drafting faults, 16 historical references
and 1 editorial note. The 9 genuine rows cover 8 distinct printed citations.
The study checks the cached editions. See the [review summary](review-summary.md)
and [sources](../site/about.html).

## Lean and cached pipeline

A clean run of `bash tools/run_all.sh` replayed the pipeline with seven cached
PDFs, Lean 4.31.0, Python 3.11.14 and Poppler 26.11.0. The input digests matched
the publication metadata. The stage-5 run of `lake build` completed **85 jobs**
in 99.44 seconds, with **6,036.2 MiB** maximum child RSS on an Apple Silicon
Mac. The measured RSS is for the peak child process.

| Result | Count |
| --- | ---: |
| Provisions in generated tables | 6,902 |
| Extracted reference rows | 3,156 |
| Live lookups checked | 2,990 |
| Certificates for absent or inactive targets | 26 |
| Rows with no Lean check | 140 |
| Source theorem declarations | 971 |
| Compiled project theorems audited | 1,010 |

The claim about coverage reconciles the pipeline's reference counts with 751
nonempty Lean live-reference groups, 26 failure theorems and 140 unchecked
rows. Twenty-five publication records have certificates. One certificate
covers a reference outside the publication, and the editorial record uses PDF
page evidence.

After `lake build`, run `bash tools/audit.sh` to repeat the pipeline's
`audit_all` step. The source scan covered 84 Lean files. The compiled audit
checked 844 public and 166 private theorems. Of those, 966 used no axioms,
17 used only `propext`, and 27 used `propext` and `Quot.sound`.

`tests/lean_mutations.py` rejected all six existing invalid proof mutations.
A seventh mutation temporarily changed the Act 265 certificate to
`by decide +native`. The mutated Lean build passed, while the audit exited 1
and reported the unexpected `_native.decide.ax_1_1` axiom. The test restored
the original source. The restored Lean build and full audit passed.

The replay regenerated all 84 Lean source files byte for byte. All 26 printed
quotes matched their stated PDF pages, and the 25 certificate links matched
their Lean record IDs, source provisions, page numbers, targets and digests.
`shasum -a 256 -c .local/results/reproducibility.sha256` verified 118 files.
`uv run --frozen python tools/publish_findings.py --check` matched all 26
regenerated rows to the reviewed JSON and summary. Regenerating the measured
landing inputs reproduced the tracked metrics.

## Site and tests

Two `uv run --frozen python tools/build_site.py` runs produced identical
SHA-256 manifests for all 40 site files. `tools/check_site.py` verified 30
identical footers and 390 relative links and anchors. A loopback Python HTTP
server served the site at both `/` and `/malaysia-law-lean-public/`. The checker
matched bytes for 40 files and the directory index per mount. Curl returned
HTTP 200 for every file and all 30 page-relative favicon links at each mount.

`uv run --frozen python -m unittest discover -s tests -v` passed all 24 tests
with regenerated data. In a tree without the corpus it passed 12 and skipped
12 with an explicit prerequisite message. Ten skipped tests use regenerated
pipeline data and two exercise the local full-text viewer. The two standalone
structure scans require the complete seven-document set before checking its
contents. A YAML parser checked the pull-request and manual check workflow.

Playwright 1.65.3 with Linux Chromium 159.0.8154.6 checked all 30 pages at
1440×900, 390×844 and 320×844. It found zero console errors, failed or external
requests, and horizontal overflows. Nav stayed on one row and the footer
paragraph filled its container. The brand used a monospace font for “Lean”,
and 198 legal heading measurements confirmed Newsreader 600. Findings
filters showed 26, 9, 16 and 1 rows by verdict and matched the CSV for every
document filter combination. The landing screenshot script passed on desktop
and mobile, including the animated scroll and count effects, clipboard copy,
the final “FLAGGED” story, and the five reduced-motion and no-JavaScript panels.

## Limits

The cached replay verified the stated English reprints and the proof and
publication outputs. The run used the existing PDF cache. The reviewer
classifications are AI-assisted, and the legal effect and current status of the
references remain unverified.
