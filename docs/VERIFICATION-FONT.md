# Typography verification

## Rebuild and tests

The final commit rebuilt all 30 pages from a fresh local clone. The rebuild
left the worktree clean. Two landing tests, three restyle tests, three font
tests, and the site checker passed.

```sh
uv run --frozen python tools/build_site.py
git diff --exit-code
git status --porcelain
uv run --frozen python -m unittest discover -s tests -p test_landing.py
uv run --frozen python -m unittest discover -s tests -p test_restyle.py
uv run --frozen python -m unittest discover -s tests -p test_fonts.py
uv run --frozen python tools/check_site.py
```

The generated stylesheet matches `tools/site/site.css`. Across all 30 HTML
files, the only markup changes are the shared navbar span and the 26 detail
heading classes. Page titles, citations, and footer text match the baseline.

## HTTP verification

Python's HTTP server bound to `127.0.0.1:8792` for each mount in turn. At
both `/` and `/malaysia-law-lean-public/`, `tools/check_site.py --url`
verified 359 relative references, 30 exact footer disclaimers, and 39
files plus the directory index with HTTP 200 and byte-identical responses.
Curl returned HTTP 200 for all 90 distinct local URLs at each mount. The
checker resolved all 84 fragment occurrences to unique IDs. Both server
runs stopped when verification finished.

## Browser verification

Playwright 1.65.3 ran headless Firefox 159.0 in a local Linux container.
The baseline was `7318ff2`. Both builds passed the checks on all 30 pages at
320 and 390 CSS pixels. The four main links and brand shared one 45 px row
in both builds. The document had no horizontal overflow, and text in all
26 finding cards, 26 detail titles, and seven source titles stayed within
its heading box. The About URL opened with `#const` visible below the nav.

| Element | Before | After |
| --- | --- | --- |
| Navbar `Malaysia Law in` on all 30 pages | Caveat 700 | Caveat 700 |
| Navbar `Lean` on all 30 pages | Caveat 700 | System monospace stack 700 |
| Findings card headings and links | Caveat 700 | Newsreader 600 |
| Detail `h1` and `mark`, including `24634cca7365acda` and `9639295c2591106e` | Caveat 700 | Newsreader 600 |
| About statute headings | Caveat 700 | Newsreader 600 |
| Stats reprint name links | Newsreader 400 | Newsreader 600 |
| Page headings and checked section headings | Caveat 700 | Caveat 700 |

The exact computed stacks were `Caveat, Segoe Print, cursive`,
`Newsreader, Georgia, serif`, and `ui-monospace, SF Mono, Menlo, Consolas,
Liberation Mono, monospace`. Newsreader uses the existing self-hosted font.
The only visible full brand name is in the navbar. The landing eyebrow
describes the audit in Lean 4. The plain brand name also appears in page
`<title>` elements and `NOTICE`.

### Screenshots

Scratch `font-fix-shots/` contains the final screenshots. Its `before/`
folder contains a matching baseline for each image. The desktop
1440×900 and mobile 390×844 sets each include the landing brand, findings,
the historical `const/art25/1` detail, About at `#const`, and Stats. Each
build also has four nav crops at 320 and 390 px on the landing and detail
pages. The visual comparison confirmed the brand baseline, the yellow
accent under the detail title, and the wrapping on narrow screens.

On macOS, Chromium exited before navigation with Mach port bootstrap error
1100. Firefox and WebKit also exited during their native launches. The
macOS Chromium proof remains open. To run the checks on a machine with
Playwright Chromium available, pass any writable output directory.

```sh
uv run --frozen --with playwright==1.65.3 playwright install chromium
uv run --frozen --with playwright==1.65.3 python scripts/fonts_check.py ../font-fix-shots
```
