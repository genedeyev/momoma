# momoma — The RWA Brief work products

## What this is

This repository holds the source files and rendered deliverables for **The RWA Brief**, a single-brand publishing and advisory venture operating on `rwa.consulting`. Editorial register is McKinsey-on-RWA: regulator-safe, operator-framed, US + UK only, named-issuer anchors mandatory. The repo collects the underlying Typst sources, design-system tokens, and rendered PDFs/PNGs so the work products live in version control rather than only on a single laptop.

## Repository contents

- **`book-v2/`** — Typst sources for the ebook *How to Benefit from Tokenization — A Founder's Playbook for Real-World Asset Tokenization (US & UK)*. Includes `book.typ` (main), `book-body.typ`, `_common.typ` styling, Lane B cover sources (`cover-lane-b.typ`, `cover-lane-b-front.typ`), the `md2typ.py` markdown-to-Typst helper, and rendered outputs (`how-to-benefit-from-tokenization-v2.pdf`, `cover-preview-v2*.png`).
- **`design-v0/`** — early visual-identity exploration: one-page mood board (`mood-board.typ` / `mood-board.pdf`) and the v0 `tokens.json` design tokens.
- **`design-v1/`** — visual identity v1, presented as three directional options for board comparison:
  - `allocator/` — Deep Teal + Bronze, Grilli Type. **Canonical direction** (board accepted 2026-05-09).
  - `almanac/` — Ink + Cinnabar, Commercial Type. Alt-history; preserved per board decision.
  - `counsel/` — Graphite + Gilt, Klim Type. Alt-history; preserved per board decision.
  - `comparison.{typ,pdf,png}` — A3-landscape three-up comparison sheet.
  - `_common.typ` — shared layout/typography helpers.
  - `v1-options.md` — written rationale and board-scan summary.

## Build

All PDFs are rendered with [Typst](https://typst.app/). With `typst` on PATH:

```bash
# Book + cover (PDF)
typst compile book-v2/book.typ book-v2/how-to-benefit-from-tokenization-v2.pdf

# Book cover preview PNG (page 1 only)
typst compile book-v2/book.typ book-v2/cover-preview-v2.png --ppi 144 --pages 1

# v0 mood board
typst compile design-v0/mood-board.typ design-v0/mood-board.pdf

# v1 — three-option comparison sheet
typst compile design-v1/comparison.typ design-v1/comparison.pdf

# v1 — per-option mood + specimens (run for allocator | almanac | counsel)
typst compile design-v1/allocator/mood.typ design-v1/allocator/mood.pdf
typst compile design-v1/allocator/specimens.typ design-v1/allocator/specimens.pdf
```

The `md2typ.py` helper in `book-v2/` converts markdown drafts into the Typst include used by `book-body.typ`; it has no external dependencies beyond the Python 3 standard library.

## Brand canonical decisions

The following board minutes pin the brand decisions that the artefacts in this repo are aligned to:

- **MOM-17** — Single-brand consolidation. *The RWA Brief* is the only consumer-facing brand; the prior two-tier "Tokenized Capital" architecture is retired. Corporate domain: `rwa.consulting`.
- **MOM-35** — Book-cover lane. Lane B (cap-stack diagrammatic motif) is the accepted cover direction (rev 4). Lanes A and C are preserved as alt-history only.
- **MOM-58** — Visual identity v1. Option 3 *Allocator* (Deep Teal + Bronze, Grilli Type) is the accepted direction. *Almanac* and *Counsel* are preserved in `design-v1/` as alt-history per board decision.

Editorial contact: `editor@rwa.consulting`.
