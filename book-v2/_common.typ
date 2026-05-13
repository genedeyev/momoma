// Shared brand tokens (mirrors tokens.json) — locked v0.
// Do not deviate without a fresh request_confirmation on MOM-35.

#let ink            = rgb("#0B2545")  // brand.ink
#let indigo         = rgb("#13315C")  // brand.indigo
#let gold           = rgb("#8B6A22")  // brand.gold
#let gold-soft      = rgb("#A07A2C")
#let surface-page   = rgb("#FAFAF7")  // warm paper
#let surface-subtle = rgb("#F1EFE7")
#let line-rule      = rgb("#C9C3B2")
#let line-on-ink    = rgb("#7A8AAB")  // hairline visible on deep blue
#let text-primary   = rgb("#0F172A")
#let text-secondary = rgb("#475569")
#let text-muted     = rgb("#64748B")
#let text-on-ink    = rgb("#FAFAF7")
#let text-on-ink-2  = rgb("#C9D2E2")  // muted text on ink

// Stand-in fonts (canonical: Source Serif 4 / Inter / JetBrains Mono — SIL OFL, not installed on build host).
#let serif  = ("New York", "Charter", "Times New Roman", "Times", "serif")
#let sans   = ("SF Pro Display", "Helvetica Neue", "Helvetica", "Arial", "sans-serif")
#let mono   = ("Menlo", "Courier New", "Courier", "monospace")

// Book trim: 6 x 9 in. Spine: 0.3 in (sized for ~40pp at 0.0072 in/page paper stock + cover allowance).
#let trim-w   = 6in
#let trim-h   = 9in
#let spine-w  = 0.3in

// ----- editorial helpers -----

#let microcaps(body, fill: text-on-ink-2, size: 7pt, tracking: 0.22em, weight: "medium") = text(
  font: sans, size: size, weight: weight, tracking: tracking, fill: fill, upper(body)
)

#let hairline(stroke-color: line-on-ink, weight: 0.4pt, length: 100%) = line(
  length: length, stroke: weight + stroke-color
)

// Tracked author small-caps with hairline rules above and below — locked structural borrow.
#let author-block(
  name: "Gene Deyev",
  credentials: "Co-Founder & CEO, Stobox · $500M+ tokenized assets · Operating since 2018",
  fill-name: text-on-ink,
  fill-cred: text-on-ink-2,
  fill-rule: line-on-ink,
) = block(width: 100%, [
  #hairline(stroke-color: fill-rule)
  #v(2.5mm)
  #align(center, microcaps(name, fill: fill-name, size: 10.5pt, tracking: 0.36em, weight: "semibold"))
  #v(1.5mm)
  #align(center, text(font: sans, size: 6.6pt, fill: fill-cred, tracking: 0.16em, upper(credentials)))
  #v(2.8mm)
  #hairline(stroke-color: fill-rule)
])

// Wordmark — small, top-of-cover position.
#let wordmark-small(fill: text-on-ink, sub-fill: text-on-ink-2) = block(width: 100%, [
  #align(center, microcaps("The RWA Brief", fill: fill, size: 8.5pt, tracking: 0.34em, weight: "semibold"))
  #v(1.2mm)
  #align(center, text(font: sans, size: 5.8pt, fill: sub-fill, tracking: 0.28em, weight: "regular", upper("Where real-world assets meet on-chain markets")))
])

// Spine content drawn into whatever page is active; rotate 90° so reading is bottom-to-top.
#let spine-content(fg: text-on-ink, fg-2: text-on-ink-2, rule-color: line-on-ink) = align(center + horizon, rotate(-90deg, reflow: true, block(width: trim-h - 16mm, [
  #grid(
    columns: (auto, 1fr, auto),
    column-gutter: 4mm,
    align: (left+horizon, center+horizon, right+horizon),
    text(font: sans, size: 7pt, weight: "semibold", tracking: 0.3em, fill: fg, upper("Gene Deyev")),
    text(font: serif, size: 10.5pt, weight: "regular", fill: fg)[How to Benefit from Tokenization],
    text(font: sans, size: 6.5pt, weight: "medium", tracking: 0.3em, fill: fg-2, upper("The RWA Brief")),
  )
])))
