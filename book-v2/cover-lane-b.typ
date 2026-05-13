// The RWA Brief — Book cover comp · LANE B — Diagrammatic motif (cap-stack ladder)
// Reference: editorial-style line diagram as visual signature. Monochrome only.
// Renders 3 pages: front cover, spine, back cover.
// Render: typst compile cover-lane-b.typ cover-lane-b.pdf

#import "_common.typ": *

// =====================================================================
// FRONT COVER
// =====================================================================
#set page(
  width: trim-w, height: trim-h,
  margin: (x: 12mm, y: 14mm),
  fill: ink,
)
#set text(font: sans, fill: text-on-ink, size: 9pt)
#set par(leading: 0.55em)

// Top: wordmark + hairline
#wordmark-small()
#v(3.5mm)
#hairline()

#v(8mm)

// Title — sized to share vertical space with diagram
#align(center, block(width: 100%, [
  #set par(leading: 0.18em)
  #text(font: serif, size: 38pt, weight: "regular", fill: text-on-ink, tracking: -0.015em)[
    How to\
    Benefit from\
    Tokenization
  ]
]))

#v(6mm)

// Subtitle
#align(center, block(width: 84%, [
  #set par(leading: 0.42em)
  #text(font: serif, size: 11pt, style: "italic", fill: text-on-ink-2)[
    A Founder's Playbook for Real-World Asset Tokenization — US & UK
  ]
]))

#v(11mm)

// Diagrammatic motif — the cap-stack ladder.
// Single-weight hairline rectangles, tracked-small-caps labels to the right.
// Token tranche rendered in gold accent — the only color, by design.
// Bars are right-anchored to a shared baseline so they "stack" visually with token at bottom.
#let cap-rung(w, label, accent: false) = box(width: 100%, [
  #set align(center)
  #stack(dir: ltr, spacing: 5mm,
    rect(
      width: w, height: 5mm,
      stroke: 0.5pt + (if accent { gold } else { line-on-ink }),
      fill: if accent { gold.transparentize(82%) } else { none },
      radius: 0pt,
    ),
    align(left + horizon, box(height: 5mm, align(horizon, text(
      font: sans, size: 6.4pt, tracking: 0.28em,
      fill: if accent { gold } else { text-on-ink },
      weight: "semibold", upper(label)
    )))),
  )
])

#align(center, block(width: 100%, [
  // bracket header
  #grid(
    columns: (1fr, auto, 1fr),
    column-gutter: 4mm,
    align: (right+horizon, center+horizon, left+horizon),
    line(length: 28mm, stroke: 0.4pt + line-on-ink),
    microcaps("Capital stack of an issuer", fill: text-on-ink-2, size: 6pt, tracking: 0.3em),
    line(length: 28mm, stroke: 0.4pt + line-on-ink),
  )
  #v(4mm)

  // Five rungs, descending width (visualizing seniority).
  #stack(spacing: 2.5mm,
    cap-rung(96mm, "Senior debt"),
    cap-rung(82mm, "Mezzanine"),
    cap-rung(68mm, "Preferred equity"),
    cap-rung(56mm, "Common equity"),
    cap-rung(40mm, "Token issuance", accent: true),
  )

  #v(3mm)
  // ground line + caption
  #line(length: 110mm, stroke: 0.4pt + line-on-ink)
  #v(2mm)
  #text(font: sans, size: 6pt, fill: text-on-ink-2, tracking: 0.16em, style: "italic")[
    Token issuance is one tranche, structured under existing securities law.
  ]
]))

#v(1fr)

// Author block at bottom — locked structural borrow
#author-block()

#v(3mm)

#align(center, microcaps("2026 · The RWA Brief · rwa.consulting", fill: text-on-ink-2, size: 6pt, tracking: 0.28em))

// =====================================================================
// SPINE
// =====================================================================
#pagebreak()
#set page(
  width: spine-w, height: trim-h,
  margin: (x: 2mm, y: 8mm),
  fill: ink,
)
#spine-content()

// =====================================================================
// BACK COVER — features a small decision-diagram motif (continuation of front)
// =====================================================================
#pagebreak()
#set page(
  width: trim-w, height: trim-h,
  margin: (x: 14mm, y: 14mm),
  fill: ink,
)
#set text(font: sans, fill: text-on-ink-2, size: 9pt)
#set par(leading: 0.55em, justify: true)

#align(center, microcaps("A briefing for issuers, CFOs and allocators", fill: gold-soft, size: 6.5pt, tracking: 0.3em))
#v(2.5mm)
#hairline()

#v(7mm)

// Pull-quote
#align(center, block(width: 92%, [
  #set par(leading: 0.4em)
  #text(font: serif, size: 16pt, style: "italic", fill: text-on-ink)[
    "In one weekend, decide if tokenization is right for your asset, pick the cheapest compliant path under US or UK rules, and know what to expect."
  ]
]))

#v(8mm)

// Decision-tree miniature — visual continuation of front motif
#let node(label, fill: none, stroke-color: line-on-ink, w: auto) = box(
  inset: (x: 3mm, y: 1.6mm),
  stroke: 0.5pt + stroke-color,
  fill: fill,
  text(font: sans, size: 6.4pt, tracking: 0.22em, fill: text-on-ink, weight: "semibold", upper(label))
)

#let edge(length: 6mm) = line(length: length, stroke: 0.4pt + line-on-ink)

#align(center, block(width: 100%, [
  #microcaps("Decision tree — Ch. 1", fill: text-on-ink-2, size: 6pt, tracking: 0.28em)
  #v(3mm)

  // top: ASSET
  #align(center, node("Your asset"))
  #v(2mm)
  #align(center, edge(length: 5mm))
  #v(2mm)

  // split: regulated vs unregulated
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 4mm,
    align: (center, center),
    [
      #node("Regulated security")
      #v(2mm)
      #edge(length: 5mm)
      #v(2mm)
      #node("Reg D / Reg A+ / Reg S")
      #v(2mm)
      #edge(length: 5mm)
      #v(2mm)
      #node("Issue token wrapper", fill: gold.transparentize(82%), stroke-color: gold)
    ],
    [
      #node("Cash-flowing real asset")
      #v(2mm)
      #edge(length: 5mm)
      #v(2mm)
      #node("FCA fund-token / SPV")
      #v(2mm)
      #edge(length: 5mm)
      #v(2mm)
      #node("Issue token wrapper", fill: gold.transparentize(82%), stroke-color: gold)
    ],
  )
]))

#v(1fr)

// Three-column key takeaways — same spec as A, repurposed
#block(width: 100%, [
  #hairline()
  #v(2.5mm)
  #grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 5mm,
    [
      #microcaps("Five asset classes", fill: gold-soft, size: 6pt, tracking: 0.22em) \
      #text(font: serif, size: 8.5pt, fill: text-on-ink)[That tokenize well in 2026 — and the ones that don't.]
    ],
    [
      #microcaps("Three worked deals", fill: gold-soft, size: 6pt, tracking: 0.22em) \
      #text(font: serif, size: 8.5pt, fill: text-on-ink)[\$5M private credit · \$20M US CRE · £30M UK SME equity.]
    ],
    [
      #microcaps("90-day plan", fill: gold-soft, size: 6pt, tracking: 0.22em) \
      #text(font: serif, size: 8.5pt, fill: text-on-ink)[Hand it to your lawyer and ops lead. Real numbers.]
    ],
  )
  #v(3mm)
  #hairline()
])

#v(5mm)

#grid(
  columns: (1fr, auto),
  column-gutter: 8mm,
  align: (left+horizon, right+horizon),
  [
    #microcaps("Gene Deyev", fill: text-on-ink, size: 8pt, tracking: 0.32em, weight: "semibold") \
    #v(0.6mm)
    #text(font: sans, size: 6.4pt, fill: text-on-ink-2, tracking: 0.14em)[CO-FOUNDER & CEO, STOBOX · \$500M+ TOKENIZED]
    #v(2mm)
    #microcaps("The RWA Brief · rwa.consulting", fill: text-on-ink-2, size: 5.6pt, tracking: 0.3em)
  ],
  [
    #block(width: 30mm, height: 12mm, stroke: 0.3pt + line-on-ink, fill: rgb("#FAFAF7"), inset: 1.5mm, [
      #set text(fill: text-primary)
      #align(center+horizon, [
        #text(font: mono, size: 5pt, tracking: 0.05em)[ISBN PLACEHOLDER]
        #v(0.3mm)
        #align(center, line(length: 100%, stroke: 1pt + black))
        #v(0.3mm)
        #text(font: mono, size: 4pt)[9 781234 567897]
      ])
    ])
    #v(1mm)
    #align(right, microcaps("US $29 · UK £24", fill: text-on-ink, size: 7pt, tracking: 0.24em, weight: "semibold"))
  ]
)
