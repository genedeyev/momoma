// Option 2 — Almanac · Mood-board (A4)
// Ink + Cinnabar — FT Weekend / Bloomberg Businessweek / Monocle lineage.

#import "../_common.typ": *

#let ink         = rgb("#0E1116")  // very dark warm graphite, NOT navy
#let paper       = rgb("#FAF6EE")  // ivory
#let salmon      = rgb("#F4D9C5")  // distinctive issue-masthead field (FT-pink, warmer)
#let cinnabar    = rgb("#C44424")  // saturated rusty red-orange — accent
#let forest      = rgb("#1F4339")  // yield · stable
#let brick       = rgb("#8C2F39")  // risk · regulator alert
#let citation    = rgb("#635D52")
#let divider     = rgb("#1F4339")  // hairline in forest, not grey
#let muted       = rgb("#797469")

#let display-font = ("Didot", "Bodoni 72", "Times New Roman")
#let text-font    = ("Iowan Old Style", "Charter", "Times New Roman")
#let ui-font      = ("DIN Alternate", "DIN Condensed", "Helvetica Neue", "Arial")
#let mono-font    = ("Courier New", "Menlo")

#set page(paper: "a4", margin: (x: 11mm, y: 9mm), fill: paper)
#set text(font: ui-font, size: 7.5pt, fill: ink)
#set par(leading: 0.55em)

#grid(columns: (1fr, auto), align: (left, right),
  microcaps([Option 2 · Almanac · Ink + Cinnabar — Mood-board], color: ink, font: ui-font),
  microcaps([The RWA Brief · Visual Identity v1 · MOM-56], color: muted, font: ui-font),
)
#v(1.5mm)
#hairline(color: ink, weight: 0.6pt)
#v(2.5mm)

// Hero — masthead set on the salmon field, FT-style
#block(width: 100%, fill: salmon, inset: (x: 5mm, y: 4mm))[
  #grid(columns: (1fr, auto), align: (left+horizon, right+horizon),
    [#text(font: ui-font, size: 6.8pt, weight: "semibold",
      tracking: 0.22em, fill: ink, upper("RWA.consulting · Almanac edition"))],
    [#text(font: mono-font, size: 6.8pt, fill: ink)[No. 014 · Fri 9 May 2026]],
  )
  #v(1.5mm)
  #hairline(color: ink, weight: 0.5pt)
  #v(1.2mm)
  #text(font: display-font, size: 32pt, weight: "bold",
    tracking: -0.018em, fill: ink)[The RWA Brief]
  #v(-1mm)
  #text(font: text-font, size: 9pt, fill: ink)[
    Where real-world assets meet on-chain markets.
  ]
  #v(1.5mm)
  #grid(columns: (auto, 1fr), align: (left+horizon, right+horizon),
    [#block(fill: cinnabar, inset: (x: 2.5mm, y: 1.2mm))[
      #text(font: ui-font, size: 6.5pt, weight: "bold",
        tracking: 0.18em, fill: paper, upper("This issue · operator desk"))]],
    [#text(font: ui-font, size: 6.5pt, weight: "semibold",
      tracking: 0.20em, fill: ink, upper("US · UK · 5-min read"))],
  )
]
#v(2.5mm)

// 2-col body
#grid(columns: (1fr, 1fr), column-gutter: 6mm, row-gutter: 4mm,

  // ===== PALETTE =====
  [
    #label("01 · Palette — six semantic tokens",
      font: ui-font, color: muted)
    #v(2mm)
    #grid(columns: (1fr, 1fr, 1fr), column-gutter: 2mm, row-gutter: 2mm,
      swatch("Ink (primary)", "#0E1116", "Headlines · ink — not navy", ink, ink: ink, mono: mono-font),
      swatch("Ivory paper", "#FAF6EE", "Page · web · book interior", paper, ink: ink, mono: mono-font),
      swatch("Cinnabar accent", "#C44424", "Issue strap · rule · highlight tranche", cinnabar, ink: paper, mono: mono-font),

      swatch("Salmon issue field", "#F4D9C5", "Issue masthead background — distinctive", salmon, ink: ink, mono: mono-font),
      swatch("Forest", "#1F4339", "Yield · stable · divider hairline", forest, ink: paper, mono: mono-font),
      swatch("Brick", "#8C2F39", "Risk · regulator alert", brick, ink: paper, mono: mono-font),
    )
    #v(1.2mm)
    #text(font: ui-font, size: 6.2pt, fill: muted)[
      WCAG AA contrast (body text on ivory): ink/ivory 16.4:1 (AAA);
      cinnabar/ivory 4.7:1 (AA at 14pt+, accent only — never body);
      cinnabar with paper text 4.7:1 (AA large); forest/ivory 9.0:1 (AAA);
      ink-on-salmon 13.5:1 (AAA — masthead is fully accessible).
    ]
  ],

  // ===== TYPE =====
  [
    #label("02 · Type system — Commercial Type",
      font: ui-font, color: muted)
    #v(2mm)
    #type-specimen(
      "Schnyder S · Bold · display",
      "The RWA Brief",
      "High-contrast neo-classical / didone. Magazine register. Used by " +
      "Vanity Fair and the New York Times Style Magazine. Stand-in: Didot.",
      display-font: display-font, caption-font: ui-font,
      size: 24pt, weight: "bold", ink: ink, caption-color: muted,
    )
    #v(2.5mm)
    #type-specimen(
      "Lyon Text · Regular · 9–11pt body",
      "Distribution, not custody, is what PS23/x reaches.",
      "Designed by Kai Bernau (Commercial Type) for editorial reading; used " +
      "by NYT Magazine. Italic reserved for named issuers + citations. Stand-in: Iowan Old Style.",
      display-font: text-font, caption-font: ui-font,
      size: 11pt, weight: "regular", ink: ink, caption-color: muted,
    )
    #v(2.5mm)
    #type-specimen(
      "Atlas Grotesk · Medium · UI / sans",
      "ISSUER · YIELD · CITATION",
      "Used by The Guardian US and Wallpaper*. Editorial humanist grotesque, " +
      "warmer than Helvetica. Stand-in: DIN Alternate.",
      display-font: ui-font, caption-font: ui-font,
      size: 12pt, weight: "semibold", ink: ink, caption-color: muted,
    )
    #v(2.5mm)
    #text(font: ui-font, size: 6.2pt, fill: muted)[
      *License — premium commercial.* Commercial Type (commercialtype.com):
      Schnyder S + Lyon Text + Atlas Grotesk + Atlas Typewriter — full web + desktop pack
      ≈ \$2,200–4,000 USD for a single-brand publication. One-time per family.
      Self-hosted as woff2; no CDN runtime dependency.
    ]
  ],

  // ===== MOTIF =====
  [
    #label("03 · Motif — Lane B cap-stack, Almanac skin",
      font: ui-font, color: muted)
    #v(2mm)
    #block(width: 100%, fill: paper, [
      #text(font: text-font, size: 7.5pt, fill: ink)[
        Lane B (cap-stack ladder) is preserved. Almanac re-skins it as a
        *publication infographic*: solid block construction, ink fill on
        debt tranches (knocked-out ivory text), open ivory fill on equity,
        cinnabar on the tokenized tranche only. Reads like a Bloomberg
        Businessweek "How it works" sidebar.
      ]
      #v(2mm)
      #grid(columns: (1fr, auto), column-gutter: 2mm, row-gutter: 0.8mm,
        align: (left+horizon, right+horizon),
        [#block(width: 100%, height: 4.5mm, fill: ink, inset: (x: 2mm, y: 0pt))[
          #set align(left+horizon)
          #text(font: display-font, size: 6.8pt, weight: "bold", fill: paper)[Senior secured debt]
        ]],
        [#text(font: mono-font, size: 6.5pt, fill: ink, weight: "bold")[£12.0M]],

        [#block(width: 100%, height: 4.5mm, fill: ink.lighten(35%), inset: (x: 2mm, y: 0pt))[
          #set align(left+horizon)
          #text(font: display-font, size: 6.8pt, weight: "bold", fill: paper)[Mezzanine]
        ]],
        [#text(font: mono-font, size: 6.5pt, fill: ink, weight: "bold")[£4.5M]],

        [#block(width: 100%, height: 4.5mm, fill: paper, stroke: 0.5pt + ink,
          inset: (x: 2mm, y: 0pt))[
          #set align(left+horizon)
          #text(font: display-font, size: 6.8pt, weight: "bold", fill: ink)[Common equity]
        ]],
        [#text(font: mono-font, size: 6.5pt, fill: ink, weight: "bold")[£8.0M]],

        [#block(width: 100%, height: 4.5mm, fill: cinnabar, inset: (x: 2mm, y: 0pt))[
          #set align(left+horizon)
          #text(font: display-font, size: 6.8pt, weight: "bold", fill: paper)[Tokenized equity (new)]
        ]],
        [#text(font: mono-font, size: 6.5pt, fill: cinnabar, weight: "bold")[£5.5M]],
      )
      #v(1.2mm)
      #text(font: ui-font, size: 5.6pt, fill: muted)[
        £30M UK SME · FCA-aligned · *worked example, not investment advice*
      ]
    ])
    #v(2mm)
    #text(font: ui-font, size: 6.4pt, fill: muted)[
      *Iconography:* solid + flat, single-cinnabar accent, no gradients.
      *Charts:* bars in ink, target value highlighted in cinnabar, axes in
      forest hairline (0.5pt). All labels in Atlas Grotesk · tabular figures.
      *Photography:* duotone (ink + ivory) for portraits; product shots banned.
    ]
  ],

  // ===== REFERENCES =====
  [
    #label("04 · Reference register (research, do not copy)",
      font: ui-font, color: muted)
    #v(2mm)
    #grid(columns: (auto, 1fr), column-gutter: 3mm, row-gutter: 1.6mm,
      align: (left+top, left+top),
      [#block(fill: cinnabar, inset: (x: 1.6mm, y: 0.4mm))[
        #text(font: mono-font, size: 6.5pt, weight: "bold", fill: paper)[01]]],
      [#text(font: text-font, size: 7.6pt, fill: ink)[
        *FT Weekend / FT Alphaville* — salmon paper, didone masthead, ink + single hot
        accent. Almanac is what FT would design if FT were issuer-side, not press.
      ]],
      [#block(fill: cinnabar, inset: (x: 1.6mm, y: 0.4mm))[
        #text(font: mono-font, size: 6.5pt, weight: "bold", fill: paper)[02]]],
      [#text(font: text-font, size: 7.6pt, fill: ink)[
        *Bloomberg Businessweek* — issue-as-object, infographic-led sidebars,
        confident hot-color blocks. Closest cousin to the digest sidebar.
      ]],
      [#block(fill: cinnabar, inset: (x: 1.6mm, y: 0.4mm))[
        #text(font: mono-font, size: 6.5pt, weight: "bold", fill: paper)[03]]],
      [#text(font: text-font, size: 7.6pt, fill: ink)[
        *Monocle* — paid-publication craft, precise grid, image discipline.
        Where Almanac sits when the issue strap is muted.
      ]],
    )
    #v(2.5mm)
    #hairline(color: divider, weight: 0.4pt)
    #v(2mm)
    #label("05 · One-paragraph rationale", font: ui-font, color: muted)
    #v(1mm)
    #text(font: text-font, size: 7.6pt, fill: ink)[
      *Almanac* is the editorial publication. The salmon issue field
      (`#F4D9C5`) is the FT-pink homage transposed warmer; nobody else in
      the RWA space prints on a paper colour. The didone masthead (Schnyder S)
      and Lyon Text body together are the magazine standard the audience
      already reads on Saturdays — but the cinnabar accent (`#C44424`) and
      ink-on-salmon header give us a register only this brand owns. Best fit
      if the board wants the digest to *feel like a publication* rather than
      a research note — and if we want the strongest stopping power on a
      crowded LinkedIn / inbox.
    ]
  ],
)

#v(3mm)
#hairline(color: divider, weight: 0.3pt)
#v(1.2mm)
#text(font: ui-font, size: 6pt, fill: muted)[
  Designer · The RWA Brief · Visual Identity v1 — Option 2 of 3 · 2026-05-09 ·
  Render stand-ins: Didot · Iowan Old Style · DIN Alternate · Courier New.
]
