# Notebook restyle verification

## Build and tests

```sh
uv run --frozen python tools/build_site.py
git diff --exit-code
uv run --frozen python -m unittest discover -s tests -p test_landing.py
uv run --frozen python -m unittest discover -s tests -p test_restyle.py
uv run --frozen python tools/check_site.py
```

The build produced 30 pages. Two landing tests and three restyle tests passed.
The tests check the published totals, stylesheet order, shared header,
disclaimer, local fonts and static STOP pose. The totals remain 3,156 checked
references in seven reprints and 26 findings, split into 10 genuine faults and
16 historical references.

The 30 pages use the same `site.css`. The landing page alone adds
`landing.css` after it. An `rg` comparison of the unique selector lines in
the two source stylesheets found zero matching selectors. The full navigation
labels fit in the mobile layout's estimated width from the shipped Caveat and
macOS system font metrics. Chromium layout measurement is pending.

## Local HTTP and interaction checks

Python's HTTP server bound to loopback on port 8792 for the root mount and
8793 for `/malaysia-law-lean-public/`. At each mount, `tools/check_site.py`
matched the bytes of 39 files and the directory index, checked 359 relative
references and verified the full disclaimer in all 30 footers. Curl returned
HTTP 200 for 90 distinct URLs per mount. The checker resolved all 84 fragment
occurrences against HTML IDs. Both verification servers were stopped.

All three site scripts passed `node --check`. A jsdom run exercised all 24
document and verdict combinations, checked the visible row IDs against the
CSV and verified the match count. It also checked the one-time reveal,
reduced-motion behaviour and the animated robot chest badge before and during
the STOP pose. These DOM checks simulate scroll and intersection events.

The WCAG relative-luminance calculation for the notebook text colours put
ink at 14.87:1 and muted text at 6.76:1 on plain paper, red at 6.73:1 on
the genuine badge and green at 5.44:1 on the historical badge. Green on the
darkest graph-paper grid intersection measured 4.52:1. Reveals translate
content by 8 pixels while keeping text at full opacity.

The publication tree passed checks for PDFs, absolute home paths and common
credential patterns. The change added no 81-character matches against the
archived provision and note text. All 26 list and detail excerpts match the
unchanged findings export.

## Browser checks and screenshots

One Playwright Chromium launch failed before navigation. The macOS sandbox
denied `bootstrap_check_in` for `Chromium.MachPortRendezvousServer` with error
1100. Real-browser layout, console and request checks, screenshots and visual
inspection are pending. The runner covers the seven requested page states at
both sizes, including reduced-motion variants, the final ELI5 pose and both
headers at 320, 360, 390 and 430 pixels. It also checks all 30 pages at both
mounts and exercises the no-JavaScript view.

```sh
uv run --with playwright playwright install chromium
uv run --with playwright python scripts/screenshots_restyle.py path/to/restyle-shots
```

Run these commands outside the restricted sandbox. Set the same
`PLAYWRIGHT_BROWSERS_PATH` for both commands to use a custom browser cache.
The runner uses port 8794 by default and stops its own servers when done.
