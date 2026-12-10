# Reproduce the audit

Run commands from the project root. The project pins Python 3.11.14 in
`mise.toml`, Lean 4.31.0 in `lean-toolchain`, and PyMuPDF 1.27.2.3 in `uv.lock`.
The source run used Poppler 26.11.0. Install `uv`, `elan`, and Poppler, then
put their commands on your PATH. Use mise to install the pinned Python if you
have it, or use `uv python install 3.11.14`.

## Build from the public files

```sh
lake build
uv run --frozen python tools/build_site.py
uv run --frozen python tools/check_site.py
```

Allow about 6 GB of free RAM and a few minutes for a clean Lean build.
See the measured time and maximum child RSS in [Verification](docs/VERIFICATION.md).

Open `site/index.html` directly. The first run of Lake or uv may download the
toolchain or Python dependencies. The site generator uses tracked publication
records and the Python standard library.

## Regenerate locally from AGC

```sh
scripts/regenerate.sh
```

The script installs the pinned Python dependencies and uses `tools/acquire.py`
to download missing PDFs from AGC. The pipeline checks cached file integrity,
extracts and parses the documents, resolves citations, generates and builds
Lean, runs regression and proof checks, and verifies the exported quotes
against PDF pages. Set `--cached` as the first argument to use existing PDFs
and their acquisition manifest without making new PDF requests.

The script prints the local viewer address when it is ready. It serves on
`127.0.0.1:8780` by default. Pass `--port 0` to choose a free port, or pass a
specific port. Press Ctrl+C to stop the server. To start the viewer again with
the existing data, run `uv run --frozen python tools/viewer.py`.

- PDFs and the acquisition manifest go to `data/raw/`.
- Text, provision trees, and reference rows go to `data/parsed/`.
- Full local reports, quote samples, and hashes go to `.local/results/`.
  Run `shasum -a 256 -c .local/results/reproducibility.sha256` from the root.
  To inspect one finding against the PDF, run
  `uv run --frozen python tools/review_pages.py <finding-id>`.
- The full-text viewer generates its pages in memory. The tracked `site/`
  directory holds the findings-only viewer.
- The local run regenerates the Lean modules in place. The generated Lean
  format contains digests and structural data.

Compare the PDF digests in `data/raw/MANIFEST.json` with the publication inputs
in `results/sources.json`. AGC may replace a PDF at the same URL. The
published verdicts describe only the audited inputs. The local viewer marks
candidates from a changed PDF as unreviewed. Keep the PDFs, parsed files, and
full local reports out of public commits.


To compare regenerated candidates with their reviewed publication records,
run `uv run --frozen python tools/publish_findings.py --check`. The join uses
the tracked verdicts and reasons and requires the reviewed PDF digests.
To refresh the landing metrics after running the pipeline from a clean Lean
build, run `uv run --frozen python tools/landing_stats.py --record-audit`
and then rebuild the site.
