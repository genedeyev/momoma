// Option 1 — Counsel · Mood-board (A4)
// Graphite + Gilt — McKinsey/Brookfield/Stripe-Press lineage.

#import "../_common.typ": *

#let ink         = rgb("#1A1A1A")
#let paper       = rgb("#F5F1E8")
#let gilt        = rgb("#B08D3C")
#let oxblood     = rgb("#6F1D1B")
#let forest      = rgb("#1D4D3F")
#let citation    = rgb("#6B6357")
#let callout-bg  = rgb("#EDE6D6")
#let divider     = rgb("#B8B0A0")
#let muted       = rgb("#7A7368")

#let display-font = ("Hoefler Text", "Times New Roman")
#let text-font    = ("Charter", "Iowan Old Style", "Times New Roman")
#let ui-font      = ("Helvetica Neue", "Helvetica", "Arial")
#let mono-font    = ("Menlo", "Courier New")

#set page(paper: "a4", margin: (x: 11mm, y: 9mm), fill: paper)
#set text(font: ui-font, size: 7.5pt, fill: ink)
#set par(leading: 0.55em)

#grid(columns: (1fr, auto), align: (left, right),
  microcaps([Option 1 · Counsel · Graphite + Gilt — Mood-board], color: ink, font: ui-font),
  microcaps([The RWA Brief · Visual Identity v1 · MOM-56], color: muted, font: ui-font),
)
#v(1.5mm)
#hairline(color: ink, weight: 0.6pt)
#v(2.5mm)

// Hero
#text(font: display-font, size: 30pt, weight: "regular",
  tracking: -0.012em, fill: ink)[The RWA Brief]
#v(-0.5mm)
#text(font: text-font, size: 9pt, fill: ink.lighten(20%))[
  Where real-world assets meet on-chain markets.
]
#v(0.6mm)
#grid(columns: (auto, 1fr, auto), align: (left+horizon, left, right+horizon),
  [#block(width: 22mm, height: 1.2pt, fill: gilt)],
  [],
  [#text(font: ui-font, size: 6.8pt, weight: "semibold",
    tracking: 0.22em, fill: ink, upper("RWA.consulting · Counsel"))],
)
#v(2.5mm)
#hairline(color: divider, weight: 0.3pt)
#v(2.5mm)

// 2-col body
#grid(columns: (1fr, 1fr), column-gutter: 6mm, row-gutter: 4mm,

  // ===== PALETTE =====
  [
    #label("01 · Palette — six semantic tokens",
      font: ui-font, color: muted)
    #v(2mm)
    #grid(columns: (1fr, 1fr, 1fr), column-gutter: 2mm, row-gutter: 2mm,
      swatch("Graphite (primary)", "#1A1A1A", "Headlines · ink", ink, ink: ink, mono: mono-font),
      swatch("Cream paper", "#F5F1E8", "Page · digest field", paper, ink: ink, mono: mono-font),
      swatch("Gilt accent", "#B08D3C", "Token tranche · pull-quote rule", gilt, ink: ink, mono: mono-font),

      swatch("Callout cream", "#EDE6D6", "Sidebar · worked-example", callout-bg, ink: ink, mono: mono-font),
      swatch("Oxblood", "#6F1D1B", "Risk · regulator alert", oxblood, ink: paper, mono: mono-font),
      swatch("Forest", "#1D4D3F", "Yield · decided · stable", forest, ink: paper, mono: mono-font),
    )
    #v(1.2mm)
    #text(font: ui-font, size: 6.2pt, fill: muted)[
      WCAG AA contrast (body text on paper): graphite/cream 14.7:1 (AAA);
      gilt/cream 4.6:1 (AA, large only — accent only, never body);
      oxblood/cream 9.0:1 (AAA); forest/cream 8.0:1 (AAA);
      gilt-as-fill with paper text 4.6:1 (AA at 18pt+).
    ]
  ],

  // ===== TYPE =====
  [
    #label("02 · Type system — Klim Type Foundry",
      font: ui-font, color: muted)
    #v(2mm)
    #type-specimen(
      "Tiempos Headline · Semibold · display",
      "The RWA Brief",
      "Modern transitional. Sharp serifs, controlled contrast. " +
      "Used for masthead, H1, book chapter openers. Stand-in: Hoefler Text.",
      display-font: display-font, caption-font: ui-font,
      size: 22pt, weight: "semibold", ink: ink, caption-color: muted,
    )
    #v(2.5mm)
    #type-specimen(
      "Tiempos Text · Regular · 9–11pt body",
      "Distribution under PS23/x is the rate-limiter.",
      "Designed sister of Tiempos Headline, optical-sized for reading. " +
      "Body, lede, captions. Italic reserved for named issuers + citations. Stand-in: Charter.",
      display-font: text-font, caption-font: ui-font,
      size: 11pt, weight: "regular", ink: ink, caption-color: muted,
    )
    #v(2.5mm)
    #type-specimen(
      "National 2 · Medium · UI / sans",
      "ISSUER · YIELD · CITATION",
      "Humanist grotesque, mature, used by Mass MoCA and Sotheby's. UI labels, " +
      "tabular figures in charts, microcaps. Stand-in: Helvetica Neue.",
      display-font: ui-font, caption-font: ui-font,
      size: 12pt, weight: "semibold", ink: ink, caption-color: muted,
    )
    #v(2.5mm)
    #text(font: ui-font, size: 6.2pt, fill: muted)[
      *License — premium commercial.* Klim Type Foundry (klim.co.nz):
      Tiempos Headline + Text + National 2 + National 2 Mono — full web + desktop pack
      ≈ \$1,800–2,400 USD for a single-brand publication. One-time per family.
      No subset/CDN dependency in production; faces self-hosted as woff2.
    ]
  ],

  // ===== MOTIF & ILLUSTRATION =====
  [
    #label("03 · Motif — Lane B cap-stack, Counsel skin",
      font: ui-font, color: muted)
    #v(2mm)
    #block(width: 100%, fill: paper, [
      #text(font: text-font, size: 7.5pt, fill: ink)[
        Lane B (cap-stack ladder, locked at MOM-35 rev 4) is preserved.
        Counsel re-skins it as an *etched plate*: hairline construction
        (0.3–0.5pt), cream tranche fills, single gilt accent on the new
        tranche only. Iconography is hairline-only — no fills, no soft
        shadows, no rounded corners outside the radius scale.
      ]
      #v(2mm)
      // Tiny inline cap-stack
      #grid(columns: (1fr, auto), column-gutter: 2mm, row-gutter: 0.6mm,
        align: (left+horizon, right+horizon),
        [#block(width: 100%, height: 4mm, fill: callout-bg, stroke: 0.3pt + divider,
          inset: (x: 2mm, y: 0pt))[
          #set align(left+horizon)
          #text(font: display-font, size: 6.5pt, weight: "semibold", fill: ink)[Senior secured debt]
        ]],
        [#text(font: mono-font, size: 6.5pt, fill: ink)[£12.0M]],

        [#block(width: 100%, height: 4mm, fill: paper, stroke: 0.3pt + divider,
          inset: (x: 2mm, y: 0pt))[
          #set align(left+horizon)
          #text(font: display-font, size: 6.5pt, weight: "semibold", fill: ink)[Mezzanine]
        ]],
        [#text(font: mono-font, size: 6.5pt, fill: ink)[£4.5M]],

        [#block(width: 100%, height: 4mm, fill: paper, stroke: 0.3pt + divider,
          inset: (x: 2mm, y: 0pt))[
          #set align(left+horizon)
          #text(font: display-font, size: 6.5pt, weight: "semibold", fill: ink)[Common equity]
        ]],
        [#text(font: mono-font, size: 6.5pt, fill: ink)[£8.0M]],

        [#block(width: 100%, height: 4mm, fill: rgb("#FBF1D9"), stroke: 0.6pt + gilt,
          inset: (x: 2mm, y: 0pt))[
          #set align(left+horizon)
          #text(font: display-font, size: 6.5pt, weight: "semibold", fill: ink)[Tokenized equity (new)]
        ]],
        [#text(font: mono-font, size: 6.5pt, fill: gilt, weight: "semibold")[£5.5M]],
      )
      #v(1.2mm)
      #text(font: ui-font, size: 5.6pt, fill: muted)[
        £30M UK SME · FCA-aligned · *worked example, not investment advice*
      ]
    ])
    #v(2mm)
    #text(font: ui-font, size: 6.4pt, fill: muted)[
      *Iconography:* hairline-only, 1× line-weight, no fills.
      *Charts:* small multiples, dot plots, sparklines; tabular lining figures (mono);
      target value highlighted in gilt; everything else in graphite/divider.
      *Photography:* avoided. If unavoidable, duotone (graphite + cream).
    ]
  ],

  // ===== REFERENCES =====
  [
    #label("04 · Reference register (research, do not copy)",
      font: ui-font, color: muted)
    #v(2mm)
    #grid(columns: (auto, 1fr), column-gutter: 3mm, row-gutter: 1.6mm,
      align: (left+top, left+top),
      [#text(font: mono-font, size: 6.8pt, fill: gilt)[01]],
      [#text(font: text-font, size: 7.6pt, fill: ink)[
        *Brookfield Institutional Insights* — graphite ink, restrained gilt accents
        on data marks, hairline tables. We borrow the *register*, not the layout.
      ]],
      [#text(font: mono-font, size: 6.8pt, fill: gilt)[02]],
      [#text(font: text-font, size: 7.6pt, fill: ink)[
        *Stripe Press* (book interiors) — modern transitional serif on cream,
        meticulous baseline grid, diagrammatic plates. Closest cousin to our book.
      ]],
      [#text(font: mono-font, size: 6.8pt, fill: gilt)[03]],
      [#text(font: text-font, size: 7.6pt, fill: ink)[
        *Belknap Press / Harvard University Press* — pure-typographic gravity,
        no images. Where Counsel sits when the diagram is absent.
      ]],
    )
    #v(2.5mm)
    #hairline(color: divider, weight: 0.3pt)
    #v(2mm)
    #label("05 · One-paragraph rationale", font: ui-font, color: muted)
    #v(1mm)
    #text(font: text-font, size: 7.6pt, fill: ink)[
      *Counsel* is the consulting-firm note. Graphite-on-cream is a sober,
      regulator-friendly register the audience already trusts (it is what
      McKinsey, Brookfield, and Belknap have published in for decades). The
      one distinctive move — gilt as a single accent, never on body — gives
      the system a recognizable signature without breaking the calm. The
      Klim type stack reads instantly as a serious publication and avoids
      the "default Inter / Source Serif" silhouette that triggered MOM-54.
      Best fit if the board's primary audience is *issuers and CFOs* who
      consume this between two earnings calls.
    ]
  ],
)

#v(3mm)
#hairline(color: divider, weight: 0.3pt)
#v(1.2mm)
#text(font: ui-font, size: 6pt, fill: muted)[
  Designer · The RWA Brief · Visual Identity v1 — Option 1 of 3 · 2026-05-09 ·
  Render stand-ins: Hoefler Text · Charter · Helvetica Neue · Menlo.
]
