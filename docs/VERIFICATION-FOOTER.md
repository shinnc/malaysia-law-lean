# Footer width verification

The shared stylesheet removed the paragraph cap. The site generator copied
the updated stylesheet to `site/site.css`. The stylesheet diff is one
deletion in each copy.

```diff
-footer p { max-width: 76ch; }
```

The rule has no replacement. The paragraph fills the content box of
`footer.wrap` through normal block layout. The `.data-page :is(p, blockquote)`
rule applies within `main`, which ends before the footer. The landing
stylesheet and media queries add no footer paragraph cap.

## Browser measurements

Playwright 1.65.3 ran headless Chromium 159.0.8154.6 in a local Linux
container. The baseline was the generated site archived from commit
`2c84ce2`. The second sweep used the regenerated site. Each sweep measured
all 30 pages at 1440×900 and 390×844, in CSS pixels. The measured ratio is
the paragraph's bounding-box width divided by the footer's content-box
width. All 60 final cases had an exact match, and all 120 cases passed
`document.documentElement.scrollWidth <= innerWidth`. Comparing the reports
also confirmed exact disclaimer wording, Newsreader at 16 px and weight
400 with 24 px line height, and RGB color `79, 89, 107` in both builds.

| Page | Viewport | Before container px | Before text px | Before ratio | After container px | After text px | After ratio |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `index.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `index.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `findings.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `findings.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `finding/9639295c2591106e.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `finding/9639295c2591106e.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `stats.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `stats.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `about.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `about.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `finding/19cd999ac3d02fc4.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `finding/19cd999ac3d02fc4.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `finding/2241c1f5a1a7271d.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `finding/2241c1f5a1a7271d.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `finding/24634cca7365acda.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `finding/24634cca7365acda.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `finding/2e3454331f6b6d3f.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `finding/2e3454331f6b6d3f.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `finding/3dbe944259c3f893.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `finding/3dbe944259c3f893.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `finding/53fbaea624112069.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `finding/53fbaea624112069.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `finding/541a69ac8723a5e3.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `finding/541a69ac8723a5e3.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `finding/55265c86a24a4680.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `finding/55265c86a24a4680.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `finding/7640db0524caf327.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `finding/7640db0524caf327.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `finding/87303e6b4d50e114.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `finding/87303e6b4d50e114.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `finding/8cfb7c8bf5970976.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `finding/8cfb7c8bf5970976.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `finding/9465dc6f05e90d94.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `finding/9465dc6f05e90d94.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `finding/9bc7eca843d0530d.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `finding/9bc7eca843d0530d.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `finding/b0a7f4c836190457.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `finding/b0a7f4c836190457.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `finding/b86c6f487160125a.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `finding/b86c6f487160125a.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `finding/b91f51f8a27441d9.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `finding/b91f51f8a27441d9.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `finding/be6d9b7790a2851b.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `finding/be6d9b7790a2851b.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `finding/c1b1153da88fa732.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `finding/c1b1153da88fa732.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `finding/c46ac2541726ebaf.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `finding/c46ac2541726ebaf.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `finding/cab2d0f30226301c.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `finding/cab2d0f30226301c.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `finding/d10f0def3c279863.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `finding/d10f0def3c279863.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `finding/e887972e24c2e891.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `finding/e887972e24c2e891.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `finding/ee57a34f9e4189fc.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `finding/ee57a34f9e4189fc.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `finding/f645017ecdb4907c.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `finding/f645017ecdb4907c.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |
| `finding/fe7343df7a88d4ec.html` | 1440×900 | 1080 | 684 | 0.6333 | 1080 | 1080 | 1.0000 |
| `finding/fe7343df7a88d4ec.html` | 390×844 | 358 | 358 | 1.0000 | 358 | 358 | 1.0000 |

Native macOS Chromium hit Mach port bootstrap error 1100 on its sole
attempt, before navigation. The measurements and screenshots used the
Linux Chromium run.

## Rebuild, tests, and HTTP

```sh
uv run --frozen python tools/build_site.py
git diff --exit-code
uv run --frozen python -m unittest -v tests.test_fonts tests.test_landing tests.test_restyle
```

The rebuild produced 30 pages from 26 findings and seven reprints, and
`git diff --exit-code` exited zero. Eight public Python tests passed across
the font, landing, and restyle suites.
The two local viewer tests, `test_generated_pages` and `test_http_pages`,
were skipped because the public checkout lacks the private PDF cache,
parsed data, and local findings results. Private-data scripts under
`tests/` also remained outside the public suite.

Python's HTTP server used `127.0.0.1:8792` at both `/` and
`/malaysia-law-lean-public/`. At each mount, `tools/check_site.py --url`
verified 30 exact footer disclaimers, 26 findings, 359 valid local
references and anchors, and byte-identical responses for 39 files plus
the directory index. Curl returned HTTP 200 for 90 distinct local URLs
at each mount, including 50 URLs with fragments. The checker resolved
each fragment to a unique ID.

## Leakage check

The Git history scan included filenames and blob contents. It found zero
PDFs, absolute macOS home paths, or credential-marker matches. Gitleaks
also reported zero findings.

## Browser rerun and screenshot list

```sh
mkdir -p ../footer-before
git archive 2c84ce2 site | tar -xf - -C ../footer-before
uv run --frozen --with playwright==1.65.3 playwright install chromium
uv run --frozen --with playwright==1.65.3 python scripts/footer_check.py before ../footer-before.json --site ../footer-before/site --shots ../footer-fix-shots/before
uv run --frozen --with playwright==1.65.3 python scripts/footer_check.py after ../footer-after.json --shots ../footer-fix-shots/after
```

The scratch `footer-fix-shots/` folder has these six bottom-of-page
screenshots in each of `before/` and `after/`.

- `desktop-landing-footer.png`
- `desktop-findings-footer.png`
- `desktop-about-footer.png`
- `mobile-landing-footer.png`
- `mobile-findings-footer.png`
- `mobile-about-footer.png`
