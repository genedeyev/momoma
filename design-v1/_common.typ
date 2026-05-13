// The RWA Brief — Visual Identity v1 — shared helpers
// Used by all three direction sheets. Tokens are passed in by the caller so
// each direction can apply its own palette/type without duplicating layout code.

#let microcaps(body, font: ("Helvetica Neue",), size: 6.5pt, color: rgb("#403c34"), tracking: 0.18em) = text(
  font: font, size: size, weight: "semibold",
  tracking: tracking, fill: color, upper(body)
)

#let label(body, font: ("Helvetica Neue",), color: rgb("#6b6357")) = text(
  font: font, size: 6pt, weight: "semibold",
  tracking: 0.16em, fill: color, upper(body)
)

#let hairline(color: rgb("#1A1A1A"), weight: 0.4pt) = line(
  length: 100%, stroke: weight + color
)

// Generic swatch chip.  Hex written below the chip in mono.
#let swatch(name, hex, role, fill, ink: rgb("#1A1A1A"), mono: ("Menlo",)) = block(
  width: 100%,
  inset: 0pt,
  [
    #block(width: 100%, height: 18mm, fill: fill, inset: 0pt)
    #v(1.5mm)
    #text(font: ("Helvetica Neue",), size: 6.5pt, weight: "semibold",
      tracking: 0.14em, fill: ink, upper(name))
    #v(-0.6mm)
    #text(font: mono, size: 6pt, fill: ink)[#hex]
    #v(-0.6mm)
    #text(font: ("Helvetica Neue",), size: 6pt, fill: ink.lighten(35%))[#role]
  ],
)

// A "type specimen" block — display sample + caption.
#let type-specimen(face-name, sample, caption,
  display-font: ("Hoefler Text",),
  caption-font: ("Helvetica Neue",),
  size: 28pt,
  weight: "regular",
  ink: rgb("#1A1A1A"),
  caption-color: rgb("#6b6357"),
) = block(
  width: 100%,
  [
    #text(font: display-font, size: size, weight: weight, tracking: -0.005em, fill: ink, sample)
    #v(1mm)
    #label(face-name, color: caption-color)
    #v(-1mm)
    #text(font: caption-font, size: 6.2pt, fill: caption-color)[#caption]
  ],
)

// Cap-stack diagram (Lane B motif, abstracted so each direction can re-skin)
//
// `tranches` is an array of (label, amount-text, fill, ink, accent: bool).
// `accent-color` is used for the highlighted ("tokenized") tranche only.
#let cap-stack(
  title: "Cap stack — £30M UK SME equity",
  subtitle: "Worked example · UK SME tokenized equity round (FCA-aligned)",
  tranches: (),
  accent-color: rgb("#B08D3C"),
  ink: rgb("#1A1A1A"),
  paper: rgb("#F5F1E8"),
  rule: rgb("#B8B0A0"),
  display-font: ("Hoefler Text",),
  ui-font: ("Helvetica Neue",),
  mono-font: ("Menlo",),
) = block(
  width: 100%,
  inset: 0pt,
  [
    #microcaps(title, color: ink, font: ui-font)
    #v(0.5mm)
    #text(font: display-font, size: 13pt, weight: "semibold", fill: ink)[
      Capital structure · senior to junior
    ]
    #v(0.4mm)
    #text(font: ui-font, size: 6.4pt, fill: ink.lighten(30%))[#subtitle]
    #v(2.5mm)
    // Stack ladder
    #for tr in tranches [
      #let (lbl, amt, fill-col, txt-col, accent) = tr
      #grid(
        columns: (54mm, 1fr, 22mm),
        column-gutter: 2mm,
        align: (left+horizon, left+horizon, right+horizon),
        // Tranche label cell
        [
          #block(
            width: 100%, height: 9mm, fill: fill-col, inset: (x: 3mm, y: 0pt),
            stroke: if accent { 0.6pt + accent-color } else { 0.3pt + rule },
          )[
            #set align(left + horizon)
            #text(font: display-font, size: 9pt, weight: "semibold", fill: txt-col)[#lbl]
          ]
        ],
        // hairline + amount cell (optional notes)
        [
          #if accent {
            block(width: 100%, height: 9mm, inset: (x: 2mm, y: 0pt))[
              #set align(left + horizon)
              #text(font: ui-font, size: 6.5pt, weight: "semibold",
                tracking: 0.14em, fill: accent-color, upper("← tokenized tranche"))
            ]
          } else { v(9mm) }
        ],
        // Amount cell
        [
          #set align(right + horizon)
          #text(font: mono-font, size: 8.5pt, weight: "regular", fill: ink)[#amt]
        ],
      )
      #v(1.3mm)
    ]
    #v(2mm)
    #hairline(color: rule, weight: 0.3pt)
    #v(1.4mm)
    #text(font: ui-font, size: 5.6pt, fill: ink.lighten(40%))[
      Sources: FCA PS23/x retail-distribution rules (illustrative);
      issuer cap-table reconstruction.  *Worked example — not investment advice.*
    ]
  ],
)

// Worked-example sidebar (one of $5M / $20M / £30M)
#let worked-example(
  flag: "£30M",
  title: "UK SME tokenized equity round",
  subtitle: "FCA-aligned · operator-led",
  bullets: (),
  ink: rgb("#1A1A1A"),
  paper: rgb("#F5F1E8"),
  callout-bg: rgb("#EDE6D6"),
  rule: rgb("#B8B0A0"),
  accent: rgb("#B08D3C"),
  display-font: ("Hoefler Text",),
  ui-font: ("Helvetica Neue",),
  mono-font: ("Menlo",),
) = block(
  width: 100%,
  fill: callout-bg,
  inset: (x: 5mm, y: 5mm),
  stroke: 0.3pt + rule,
  [
    #grid(columns: (auto, 1fr), column-gutter: 3mm,
      align: (left+horizon, left+horizon),
      [
        #block(fill: accent, inset: (x: 2mm, y: 1mm))[
          #text(font: mono-font, size: 7.5pt, weight: "semibold", fill: paper)[#flag]
        ]
      ],
      [
        #microcaps("Worked example", color: ink, font: ui-font)
      ],
    )
    #v(1.5mm)
    #text(font: display-font, size: 12.5pt, weight: "semibold", fill: ink)[#title]
    #v(-0.6mm)
    #text(font: ui-font, size: 6.4pt, fill: ink.lighten(30%))[#subtitle]
    #v(2.5mm)
    #for b in bullets [
      #grid(columns: (4mm, 1fr), column-gutter: 0mm,
        align: (left+top, left+top),
        [#text(font: mono-font, size: 7pt, fill: accent)[•]],
        [#text(font: ui-font, size: 6.8pt, fill: ink)[#b]],
      )
      #v(1.2mm)
    ]
  ],
)

// Digest masthead — web spec at 720px column.  Renders in print as a
// stylized representation of the same.
#let digest-masthead(
  issue-no: "No. 014",
  date: "Friday, 9 May 2026",
  kicker: "Where real-world assets meet on-chain markets.",
  headline: "Apollo's $50M private-credit token, BlackRock BUIDL crosses $2.4B, and what the FCA's PS-letter actually means",
  ink: rgb("#1A1A1A"),
  paper: rgb("#F5F1E8"),
  accent: rgb("#B08D3C"),
  rule: rgb("#B8B0A0"),
  display-font: ("Hoefler Text",),
  text-font: ("Charter",),
  ui-font: ("Helvetica Neue",),
  mono-font: ("Menlo",),
  invert: false,
  field-fill: none,
) = block(
  width: 100%,
  fill: if field-fill != none { field-fill } else { paper },
  inset: (x: 6mm, y: 6mm),
  stroke: 0.3pt + rule,
  [
    #let header-ink = if invert { paper } else { ink }
    #grid(
      columns: (auto, 1fr, auto),
      column-gutter: 4mm,
      align: (left+horizon, center+horizon, right+horizon),
      [
        #text(font: ui-font, size: 6.5pt, weight: "semibold",
          tracking: 0.22em, fill: header-ink, upper("RWA.consulting"))
      ],
      [],
      [
        #text(font: mono-font, size: 6.5pt, fill: header-ink)[#issue-no · #date]
      ],
    )
    #v(2mm)
    #hairline(color: header-ink, weight: 0.5pt)
    #v(2mm)
    // The masthead wordmark
    #text(font: display-font, size: 36pt, weight: "regular",
      tracking: -0.012em, fill: header-ink)[The RWA Brief]
    #v(-1mm)
    #text(font: text-font, size: 8.5pt, fill: header-ink.lighten(20%))[#kicker]
    #v(2.5mm)
    #hairline(color: header-ink, weight: 0.3pt)
    #v(2mm)
    // Lead headline
    #text(font: display-font, size: 14pt, weight: "semibold", fill: header-ink,
      tracking: -0.005em)[#headline]
    #v(2.5mm)
    #grid(
      columns: (auto, 1fr, auto),
      column-gutter: 3mm,
      align: (left+horizon, left+horizon, right+horizon),
      [
        #block(fill: accent, inset: (x: 2.5mm, y: 1.2mm))[
          #text(font: ui-font, size: 6.2pt, weight: "semibold",
            tracking: 0.16em, fill: paper, upper("This week"))
        ]
      ],
      [
        #text(font: ui-font, size: 6.5pt, fill: header-ink.lighten(20%))[
          5-minute read · Issuer briefing · CFO + allocator desk
        ]
      ],
      [
        #text(font: ui-font, size: 6.2pt, weight: "semibold",
          tracking: 0.18em, fill: header-ink, upper("US · UK"))
      ],
    )
  ],
)
