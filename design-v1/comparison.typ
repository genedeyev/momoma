// Visual Identity v1 — three-option comparison sheet (A3 landscape)
// One page · same shape per option · so the board can pick apples-to-apples.

#import "_common.typ": *

// ===== Option palettes =====
#let p1 = (
  name: "Counsel · Graphite + Gilt",
  ink: rgb("#1A1A1A"), paper: rgb("#F5F1E8"), accent: rgb("#B08D3C"),
  rule: rgb("#B8B0A0"), muted: rgb("#7A7368"), forest: rgb("#1D4D3F"),
  oxblood: rgb("#6F1D1B"), callout: rgb("#EDE6D6"),
  display: ("Hoefler Text", "Times New Roman"),
  text:    ("Charter", "Iowan Old Style"),
  ui:      ("Helvetica Neue", "Arial"),
  mono:    ("Menlo", "Courier New"),
  field:   rgb("#F5F1E8"),
)
#let p2 = (
  name: "Almanac · Ink + Cinnabar",
  ink: rgb("#0E1116"), paper: rgb("#FAF6EE"), accent: rgb("#C44424"),
  rule: rgb("#1F4339"), muted: rgb("#797469"), forest: rgb("#1F4339"),
  oxblood: rgb("#8C2F39"), callout: rgb("#F4D9C5"),
  display: ("Didot", "Bodoni 72"),
  text:    ("Iowan Old Style", "Charter"),
  ui:      ("DIN Alternate", "Helvetica Neue"),
  mono:    ("Courier New", "Menlo"),
  field:   rgb("#F4D9C5"),
)
#let p3 = (
  name: "Allocator · Deep Teal + Bronze",
  ink: rgb("#0F3D3E"), paper: rgb("#F4EFE6"), accent: rgb("#92571F"),
  rule: rgb("#C4B89E"), muted: rgb("#6E6657"), forest: rgb("#87702A"),
  oxblood: rgb("#6E1D1F"), callout: rgb("#E8E0D0"),
  display: ("Big Caslon", "Hoefler Text"),
  text:    ("Charter", "Iowan Old Style"),
  ui:      ("Avenir Next", "Helvetica Neue"),
  mono:    ("Menlo", "Courier New"),
  field:   rgb("#0F3D3E"),
)

#set page(paper: "a3", flipped: true, margin: (x: 12mm, y: 10mm), fill: rgb("#FFFFFF"))
#set text(font: ("Helvetica Neue",), size: 7.5pt, fill: black)
#set par(leading: 0.55em)

#grid(columns: (1fr, auto), align: (left, right),
  microcaps([Visual Identity v1 — three-direction comparison],
    color: black, font: ("Helvetica Neue",)),
  microcaps([The RWA Brief · Designer · MOM-56 · 2026-05-09],
    color: rgb("#7A7368"), font: ("Helvetica Neue",)),
)
#v(1mm)
#hairline(color: black, weight: 0.6pt)
#v(2.5mm)

// ===== Three columns, one per option =====
#let render-option(p, idx) = block(
  width: 100%,
  inset: 0pt,
  [
    // Column header
    #grid(columns: (auto, 1fr), column-gutter: 3mm,
      align: (left+horizon, left+horizon),
      [#block(fill: p.accent, inset: (x: 2.5mm, y: 1.4mm))[
        #text(font: p.ui, size: 7pt, weight: "bold",
          tracking: 0.18em, fill: p.paper, upper("Option " + str(idx)))]],
      [#text(font: p.display, size: 14pt, weight: "semibold", fill: p.ink)[#p.name]],
    )
    #v(2.5mm)

    // Masthead block (matches that option's invert/field treatment)
    #let invert = idx == 3   // Allocator inverts on teal
    #block(width: 100%, fill: p.field, inset: (x: 5mm, y: 5mm),
      stroke: 0.4pt + p.ink)[
      #let mh-ink = if invert { p.paper } else { p.ink }
      #grid(columns: (1fr, auto), align: (left+horizon, right+horizon),
        [#text(font: p.ui, size: 6.2pt, weight: "semibold",
          tracking: 0.22em, fill: mh-ink, upper("RWA.consulting"))],
        [#text(font: p.mono, size: 6.2pt, fill: mh-ink)[No. 014 · 9 May]],
      )
      #v(1.2mm)
      #line(length: 100%, stroke: 0.4pt + mh-ink)
      #v(1.2mm)
      #text(font: p.display, size: 26pt, weight: "regular",
        tracking: -0.012em, fill: mh-ink)[The RWA Brief]
      #v(-0.8mm)
      #text(font: p.text, size: 7.5pt, fill: mh-ink.lighten(15%))[
        Where real-world assets meet on-chain markets.
      ]
      #v(1.5mm)
      #line(length: 100%, stroke: 0.3pt + mh-ink.lighten(20%))
      #v(1.2mm)
      #text(font: p.display, size: 11pt, weight: "semibold",
        tracking: -0.005em, fill: mh-ink)[
        Apollo's \$50M private-credit token, BlackRock BUIDL crosses \$2.4B
      ]
    ]
    #v(3mm)

    // Cap-stack mini
    #block(width: 100%, [
      #microcaps("Cap-stack · £30M UK SME", color: p.muted, font: p.ui)
      #v(1mm)
      #grid(columns: (1fr, auto), column-gutter: 2mm, row-gutter: 0.7mm,
        align: (left+horizon, right+horizon),
        [#block(width: 100%, height: 4.4mm,
          fill: if idx == 1 { p.callout } else if idx == 2 { p.ink } else { p.ink },
          stroke: if idx == 1 { 0.3pt + p.rule } else { none },
          inset: (x: 2mm, y: 0pt))[
          #set align(left+horizon)
          #text(font: p.display, size: 6.6pt, weight: "semibold",
            fill: if idx == 1 { p.ink } else { p.paper })[Senior secured debt]
        ]],
        [#text(font: p.mono, size: 6.4pt, fill: p.ink, weight: "bold")[£12.0M]],

        [#block(width: 100%, height: 4.4mm,
          fill: if idx == 1 { p.paper } else if idx == 2 { p.ink.lighten(40%) } else { p.ink.lighten(35%) },
          stroke: if idx == 1 { 0.3pt + p.rule } else { none },
          inset: (x: 2mm, y: 0pt))[
          #set align(left+horizon)
          #text(font: p.display, size: 6.6pt, weight: "semibold",
            fill: if idx == 1 { p.ink } else { p.paper })[Mezzanine]
        ]],
        [#text(font: p.mono, size: 6.4pt, fill: p.ink, weight: "bold")[£4.5M]],

        [#block(width: 100%, height: 4.4mm,
          fill: p.paper, stroke: 0.4pt + p.ink, inset: (x: 2mm, y: 0pt))[
          #set align(left+horizon)
          #text(font: p.display, size: 6.6pt, weight: "semibold", fill: p.ink)[Common equity]
        ]],
        [#text(font: p.mono, size: 6.4pt, fill: p.ink, weight: "bold")[£8.0M]],

        [#block(width: 100%, height: 4.4mm,
          fill: p.accent,
          stroke: 0.4pt + p.accent, inset: (x: 2mm, y: 0pt))[
          #set align(left+horizon)
          #text(font: p.display, size: 6.6pt, weight: "semibold",
            fill: if idx == 1 { p.ink } else { p.paper })[Tokenized equity (new)]
        ]],
        [#text(font: p.mono, size: 6.4pt, fill: p.accent, weight: "bold")[£5.5M]],
      )
    ])
    #v(3mm)

    // Palette swatches strip
    #block(width: 100%, [
      #microcaps("Palette · ink · paper · accent · risk · yield · callout",
        color: p.muted, font: p.ui)
      #v(1.2mm)
      #grid(columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr), column-gutter: 1.5mm,
        block(width: 100%, height: 8mm, fill: p.ink),
        block(width: 100%, height: 8mm, fill: p.paper, stroke: 0.3pt + p.rule),
        block(width: 100%, height: 8mm, fill: p.accent),
        block(width: 100%, height: 8mm, fill: p.oxblood),
        block(width: 100%, height: 8mm, fill: p.forest),
        block(width: 100%, height: 8mm, fill: p.callout, stroke: 0.3pt + p.rule),
      )
    ])
    #v(2mm)

    // Type spec line
    #block(width: 100%, [
      #microcaps("Type · proposed", color: p.muted, font: p.ui)
      #v(0.6mm)
      #text(font: p.display, size: 8pt, weight: "semibold", fill: p.ink)[
        #if idx == 1 [Tiempos Headline · Tiempos Text]
        else if idx == 2 [Schnyder S · Lyon Text]
        else [GT Sectra · GT Alpina]
      ]
      #v(-0.4mm)
      #text(font: p.ui, size: 7pt, fill: p.ink.lighten(20%))[
        #if idx == 1 [+ National 2 · National 2 Mono — Klim Type Foundry]
        else if idx == 2 [+ Atlas Grotesk · Atlas Typewriter — Commercial Type]
        else [+ GT America (Std + Compressed) · JetBrains Mono — Grilli Type]
      ]
    ])
    #v(2.5mm)

    // One-liner rationale
    #block(width: 100%, fill: p.callout, inset: (x: 4mm, y: 3mm), [
      #text(font: p.text, size: 7.4pt, fill: p.ink)[
        #if idx == 1 [
          *Best fit:* sober consulting-note register · CFO + issuer reading
          · McKinsey/Brookfield/Stripe-Press lineage. Quietest, most regulator-safe.
        ] else if idx == 2 [
          *Best fit:* editorial-publication register · stopping power on a
          crowded inbox · FT Weekend / Bloomberg Businessweek lineage. Most distinctive masthead.
        ] else [
          *Best fit:* institutional-research register · allocator + analyst
          desk · Apollo / Brookfield / Blackstone IR lineage. "Charts are the brand."
        ]
      ]
    ])
  ],
)

#grid(columns: (1fr, 1fr, 1fr), column-gutter: 5mm,
  render-option(p1, 1),
  render-option(p2, 2),
  render-option(p3, 3),
)

#v(5mm)
#hairline(color: rgb("#C0C0C0"), weight: 0.3pt)
#v(1.2mm)
#grid(columns: (1fr, 1fr), column-gutter: 4mm,
  [#text(font: ("Helvetica Neue",), size: 6.2pt, fill: rgb("#7A7368"))[
    All three options respect MOM-54 hard constraints: no system/default fonts,
    no italic-as-default, no \#1F2A44-ish navy, and Lane B cap-stack motif preserved.
    Render stand-ins are noted on each option's mood-board sheet; production faces are
    the named commercial families.
  ]],
  [#align(right)[#text(font: ("Helvetica Neue",), size: 6.2pt, fill: rgb("#7A7368"))[
    Designer · The RWA Brief · Visual Identity v1 — board comparison sheet · 2026-05-09
  ]]],
)
