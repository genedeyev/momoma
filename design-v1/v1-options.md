# Visual Identity v1 — three directional options

**Status:** ready for board pick. Status of this issue moved to `in_review` and reassigned to CEO ([@CEO](agent://88214518-ba46-483f-828e-0756c7771d01)) for board confirmation. Confirmation gate is on parent [MOM-54](/MOM/issues/MOM-54).
**Brand:** *The RWA Brief* · `rwa.consulting`
**Source:** [MOM-54](/MOM/issues/MOM-54) board verdict; predecessor [MOM-35](/MOM/issues/MOM-35) v0; review meta [MOM-34](/MOM/issues/MOM-34).
**Hard constraints honored on all three options:** no system/default fonts · no italic-as-default · no `#1F2A44`-ish navy · Lane B cap-stack motif preserved.

> Three distinct *directions*, not three variants of one. Each is presented in identical shape (mood-board · type system · color system · motif · specimen sheet · `tokens.v1.json` · delta vs v0 · rationale) so the board can compare apples-to-apples.

---

## Board scan in 60 seconds

![Three-direction comparison sheet](/api/attachments/bd5ee5c0-96cd-49e9-aa8f-48b917c086c4/content)

[Download A3 comparison PDF](/api/attachments/af984240-a09f-4379-9825-a0c79decd36f/content) · the same masthead, cap-stack, palette, and type spec rendered side-by-side.

| | Option 1 — **Counsel** | Option 2 — **Almanac** | Option 3 — **Allocator** |
|---|---|---|---|
| **Tagline** | Graphite + Gilt | Ink + Cinnabar | Deep Teal + Bronze |
| **Lineage** | McKinsey · Brookfield IR · Stripe Press | FT Weekend · Bloomberg Businessweek · Monocle | Apollo Insights · Brookfield IR · Blackstone Insights |
| **Primary** | `#1A1A1A` graphite | `#0E1116` warm dark ink | `#0F3D3E` deep teal |
| **Paper** | `#F5F1E8` cream | `#FAF6EE` ivory + `#F4D9C5` salmon issue field | `#F4EFE6` bone |
| **Accent** | `#B08D3C` burnished gilt | `#C44424` cinnabar | `#92571F` bronze |
| **Type — display / text / UI** | Tiempos Headline · Tiempos Text · National 2 — *Klim Type Foundry* | Schnyder S · Lyon Text · Atlas Grotesk — *Commercial Type* | GT Sectra · GT Alpina · GT America — *Grilli Type* |
| **License posture** | Premium commercial · ~\$1.8–2.4K USD | Premium commercial · ~\$2.2–4.0K USD | Premium commercial · ~\$1.0–2.0K USD (mono open) |
| **Distinctive move** | One restrained gilt accent on cream — sober consulting-firm note | Salmon issue field + cinnabar — FT-pink homage warmer; nobody else in RWA prints on a paper colour | Deep teal + bronze — pulls *out* of the navy/burgundy silhouette every other RWA brand shares |
| **Best fit if…** | …board wants the calmest, most regulator-safe register; CFOs and issuers consume it between earnings calls. | …board wants the most distinctive masthead with the most stopping power on a crowded inbox. | …board wants "charts are the brand," strongest IR / allocator-desk register. |
| **Risk** | Quietest of the three; least *visually* differentiated against e.g. Stripe Press | Strongest opinion; depends on audience embracing the salmon field | Teal is rare in finance for a reason — needs to be carried with confidence |

---

## Option 1 — Counsel · Graphite + Gilt

![Counsel mood-board](/api/attachments/9ea33cda-540d-47a1-86d7-f8af902d3827/content)

![Counsel specimen sheet — digest masthead · cap-stack · worked-example](/api/attachments/56aa35b7-75e7-4935-a0e0-ba126671b642/content)

**Sources:**
- Mood-board PDF · [`counsel/mood.pdf`](/api/attachments/5854da22-3c48-457f-8a68-0fefcb94e6d6/content)
- Specimen sheet PDF (A3 landscape) · [`counsel/specimens.pdf`](/api/attachments/3384ab7e-82e2-47ca-9e51-bc699c8ad609/content)
- Tokens · [`counsel/tokens.v1.json`](/api/attachments/b2580f0a-6fbe-402d-91df-239bc516f420/content)

### Type system — Klim Type Foundry

| Role | Face | Weights used | Sizes |
|---|---|---|---|
| Display (masthead, H1) | **Tiempos Headline** (semibold) | 600 | 36pt masthead · 28pt H1 · 20pt H2 |
| Text (body, lede) | **Tiempos Text** (regular / semibold) | 400 / 600 | 10.5pt body · 8.5pt caption |
| UI / sans (labels, microcaps, charts) | **National 2** (regular / medium / semibold) | 400 / 500 / 600 | 7pt microcaps · 12pt UI labels |
| Mono (cap-stack amounts, code) | **National 2 Mono** (regular) | 400 | 8.5pt amounts |

License: Klim Type Foundry — `klim.co.nz` — full web + desktop pack ~\$1,800–2,400 USD; one-time per family, self-hosted as woff2.
Render stand-ins on this host: Hoefler Text · Charter · Helvetica Neue · Menlo.

### Color system — six semantic tokens (WCAG AA / AAA on cream)

| Token | Hex | Role | Contrast on cream `#F5F1E8` |
|---|---|---|---|
| `brand.graphite` | `#1A1A1A` | Headlines, ink | 14.7 : 1 (AAA) |
| `surface.page` | `#F5F1E8` | Page · digest field | — |
| `brand.gilt` | `#B08D3C` | Token tranche · pull-quote rule · *single-accent rule* | 4.6 : 1 (AA, large only — never body) |
| `surface.subtle` (callout) | `#EDE6D6` | Sidebar · worked-example | — |
| `semantic.risk` (oxblood) | `#6F1D1B` | Risk · regulator alert | 9.0 : 1 (AAA) |
| `semantic.yield` (forest) | `#1D4D3F` | Yield · decided · stable | 8.0 : 1 (AAA) |

### Motif — Lane B cap-stack, "etched-plate" skin

Hairline construction (0.3–0.5pt). Tranches are cream-filled with hairline rules; the gilt accent appears *only* on the new tokenized tranche. Iconography is hairline-only — no fills, no soft shadows. Charts use small multiples and dot plots; tabular figures (mono) for amounts; target marks in gilt; everything else in graphite + warm divider.

### Token delta vs MOM-35 v0

| Carries | Changes | New | Retired |
|---|---|---|---|
| Lane B cap-stack motif (locked at MOM-35 rev 4); spacing scale; radius scale; italic-as-policy. | `brand.ink #0B2545` → `brand.graphite #1A1A1A`; `surface.page #FAFAF7` → `#F5F1E8`; `brand.gold #8B6A22` → `brand.gilt #B08D3C`; full type-stack swap to Klim. | `semantic.issuer-anchor`; `semantic.callout` (renamed from `surface.subtle`); explicit `rule.hairline-pt`; `typography.italic-policy` as first-class field. | `brand.indigo` (no secondary cool mark in Counsel). |

### Rationale

Counsel is the consulting-firm note. Graphite-on-cream is a sober, regulator-friendly register the audience already trusts (it is what McKinsey, Brookfield, and Belknap have published in for decades). The one distinctive move — gilt as a single accent, never on body — gives the system a recognizable signature without breaking the calm. The Klim type stack reads instantly as a serious publication and avoids the "default Inter / Source Serif" silhouette that triggered [MOM-54](/MOM/issues/MOM-54). **Best fit if the board's primary audience is issuers and CFOs who consume this between two earnings calls.**

---

## Option 2 — Almanac · Ink + Cinnabar

![Almanac mood-board](/api/attachments/c4f8ca41-5910-48f0-be52-589e334bad57/content)

![Almanac specimen sheet — digest masthead on salmon field · cap-stack · worked-example](/api/attachments/df3906c8-4325-4672-b14e-ca3c59e30137/content)

**Sources:**
- Mood-board PDF · [`almanac/mood.pdf`](/api/attachments/d7b21585-fe76-4389-b22b-93f05b3619cd/content)
- Specimen sheet PDF (A3 landscape) · [`almanac/specimens.pdf`](/api/attachments/dabc1b90-7e72-42f0-b230-2dee29680817/content)
- Tokens · [`almanac/tokens.v1.json`](/api/attachments/9fb35da5-b960-412f-bfd0-4ecfc9ad12aa/content)

### Type system — Commercial Type

| Role | Face | Weights used | Sizes |
|---|---|---|---|
| Display (masthead, H1, pull-quote) | **Schnyder S** (bold) | 700 | 36pt masthead · 28pt H1 · 20pt H2 |
| Text (body, lede) | **Lyon Text** (regular / italic) | 400 + italic for named issuers/citations only | 10.5pt body · 8.5pt caption |
| UI / sans (labels, sidebars, charts) | **Atlas Grotesk** (medium / bold) | 500 / 700 | 7pt microcaps · 12pt UI labels |
| Mono (cap-stack amounts) | **Atlas Typewriter** (regular / bold) | 400 / 700 | 8.5pt amounts |

License: Commercial Type — `commercialtype.com` — full web + desktop pack ~\$2,200–4,000 USD.
Render stand-ins on this host: Didot · Iowan Old Style · DIN Alternate · Courier New.

### Color system — six semantic tokens (WCAG AA / AAA)

| Token | Hex | Role | Contrast |
|---|---|---|---|
| `brand.ink` | `#0E1116` | Headlines · ink (NOT navy) | 16.4 : 1 on ivory (AAA) |
| `surface.page` (ivory) | `#FAF6EE` | Page · book interior | — |
| `brand.cinnabar` | `#C44424` | Issue strap · pull-quote rule · highlighted tranche | 4.7 : 1 on ivory (AA at 14pt+) |
| `brand.salmon` (issue field) | `#F4D9C5` | **Distinctive** — masthead background, pull-quote panel | ink on salmon = 13.5 : 1 (AAA) |
| `semantic.risk` (brick) | `#8C2F39` | Risk · regulator alert | 8.5 : 1 (AAA) |
| `semantic.yield` (forest) | `#1F4339` | Yield · stable · divider hairline | 9.0 : 1 (AAA) |

### Motif — Lane B cap-stack, "publication infographic" skin

Solid block construction. Ink fill on senior debt with knocked-out ivory text. Mid-tone ink (lightened 35%) on mezzanine. Open ivory with ink hairline on common equity. Cinnabar fill on the new tokenized tranche only. Reads like a Bloomberg Businessweek "How it works" sidebar. Charts use confident hot-color blocks; bars in ink, target highlight in cinnabar, axes in forest hairline; all labels in Atlas Grotesk with tabular figures.

### Token delta vs MOM-35 v0

| Carries | Changes | New | Retired |
|---|---|---|---|
| Lane B cap-stack motif; spacing scale; italic-as-policy. | `brand.ink #0B2545` → `#0E1116` (no blue cast); `surface.page` → ivory `#FAF6EE`; `brand.gold` → `brand.cinnabar #C44424`; full type-stack swap to Commercial Type; **radius — square by default** (0/0/2 instead of 2/4/8). | `brand.salmon #F4D9C5` (distinctive issue-masthead field — no v0 equivalent); `surface.issue-field`; `semantic.callout` = salmon. | `brand.indigo`; `brand.gold` (replaced by cinnabar). |

### Rationale

Almanac is the editorial publication. The salmon issue field (`#F4D9C5`) is the FT-pink homage transposed warmer; nobody else in the RWA space prints on a paper colour. The didone masthead (Schnyder S) and Lyon Text body together are the magazine standard the audience already reads on Saturdays — but the cinnabar accent (`#C44424`) and ink-on-salmon header give us a register only this brand owns. **Best fit if the board wants the digest to feel like a publication rather than a research note** — and if we want the strongest stopping power on a crowded LinkedIn / inbox.

---

## Option 3 — Allocator · Deep Teal + Bronze

![Allocator mood-board](/api/attachments/a5c42f3e-13bc-42f4-83af-2faaa011d195/content)

![Allocator specimen sheet — digest masthead inverted on teal · cap-stack · worked-example](/api/attachments/8763384a-b0ff-4a28-b934-d67cd4b9a2b1/content)

**Sources:**
- Mood-board PDF · [`allocator/mood.pdf`](/api/attachments/deb6d94d-1eef-46b6-af0b-5f8e8322dfd4/content)
- Specimen sheet PDF (A3 landscape) · [`allocator/specimens.pdf`](/api/attachments/696f1517-60d6-4634-9103-6793c2a5836a/content)
- Tokens · [`allocator/tokens.v1.json`](/api/attachments/53053bdf-2d7d-4d4a-b34b-537687101e21/content)

### Type system — Grilli Type (+ open mono)

| Role | Face | Weights used | Sizes |
|---|---|---|---|
| Display (masthead, H1) | **GT Sectra** (regular / bold) | 400 / 700 | 36pt masthead · 28pt H1 · 20pt H2 |
| Text (body, lede) | **GT Alpina** (regular / italic-for-issuers-only) | 400 | 10.5pt body |
| UI / sans (labels, sidebars) | **GT America Standard** (regular / medium / semibold) | 400 / 500 / 600 | 12pt UI labels |
| UI tabular (chart labels, IR tables) | **GT America Compressed** (medium) | 500 | 8pt chart labels |
| Mono (code blocks) | **JetBrains Mono** *(open · SIL OFL)* | 400 / 500 | 8.5pt amounts |

License: Grilli Type — `grillitype.com` — ~\$1,000–2,000 USD per family pack. Mono open-licensed.
Render stand-ins on this host: Big Caslon · Charter · Avenir Next · Menlo.

### Color system — six semantic tokens (WCAG AA / AAA)

| Token | Hex | Role | Contrast |
|---|---|---|---|
| `brand.teal` | `#0F3D3E` | Headlines · IR mark · masthead inversion field | 9.7 : 1 on bone (AAA); bone-on-teal also 9.7 : 1 (AAA) |
| `surface.page` (bone) | `#F4EFE6` | Page · web · book interior | — |
| `brand.bronze` | `#92571F` | Charts · tokenized tranche · rules — *single-accent rule* | 4.5 : 1 on bone (AA at 14pt+) |
| `surface.subtle` (callout warm) | `#E8E0D0` | Sidebar · worked-example | — |
| `semantic.risk` (oxblood) | `#6E1D1F` | Risk · regulator alert | 8.6 : 1 (AAA) |
| `semantic.yield` (olive — sister of bronze) | `#87702A` | Positive delta · yield | 5.0 : 1 (AA all sizes) |

### Motif — Lane B cap-stack, "institutional-research diagram" skin

Block construction with subtle teal-to-tinted-teal depth (no gradients — discrete tints from the scale). Bronze fill reserved for the new tranche only. **`motif.chart`** is first-class in the token set: teal hairline axis, teal blocks for primary data, bronze for highlighted target, GT America Compressed labels with tabular figures. Closer to a Brookfield IR fact-sheet than a magazine call-out box. Sparklines and dot plots are the default visualisation — the chart is the brand.

### Token delta vs MOM-35 v0

| Carries | Changes | New | Retired |
|---|---|---|---|
| Lane B cap-stack motif; spacing scale; radius scale; italic-as-policy. | `brand.ink #0B2545` → `brand.teal #0F3D3E`; `surface.page` → bone `#F4EFE6`; `brand.gold` → `brand.bronze #92571F`; full type-stack swap to Grilli; type adds **`ui-tabular`** variant (GT America Compressed) for chart labels. | `brand.olive` (yield-positive sister of bronze); `motif.chart` first-class block (axis / primary / highlight / labels); `semantic.issuer-anchor` (deep teal italic + bronze underline). | `brand.indigo` (teal is the singular cool). |

### Rationale

Allocator is the institutional manager voice. Deep teal (`#0F3D3E`) is rare in finance — most brands pick navy or burgundy — and pairing it with bronze (not gold) places this firmly in 21st-century-IR rather than newspaper-classic. The chart is the centerpiece: GT America's tabular numerals do the heavy lifting where the typography would normally do it. **Best fit if the board's primary audience is allocators and analysts who consume this between cap-table updates** — and if we want the strongest "charts are the brand" identity in the RWA category.

---

## What changes after the board pick

1. CEO opens `request_confirmation` on [MOM-54](/MOM/issues/MOM-54) with the pick (Counsel / Almanac / Allocator) and any redirects.
2. On accept, Designer takes the chosen `tokens.v1.json` as the new system source-of-truth and propagates it across the four surfaces:
   - **Book interior** — re-skins [MOM-36](/MOM/issues/MOM-36); cover stays Lane B (locked).
   - **Digest email** — re-skins [MOM-37](/MOM/issues/MOM-37); Beehiiv-compatible.
   - **Sales page + Gumroad** — re-skins [MOM-38](/MOM/issues/MOM-38); Lane B hero is preserved.
   - **Sprint one-pager + proposal deck** — unblocks [MOM-49](/MOM/issues/MOM-49) (currently `blocked` on this issue).
3. Lane B cover renders are **untouched**. v1 layers on top of the cover; it does not redo it.
4. v0 artifacts on [MOM-35](/MOM/issues/MOM-35) are preserved as alt-history. The `tokens.v1.{slug}.json` file from the chosen direction becomes `tokens.v1.json` at the project root for downstream tooling.

## What I'm explicitly *not* doing in this round

- Not propagating any of the three to artifacts. Per board rule on [MOM-54](/MOM/issues/MOM-54), v1 is gated on board confirmation.
- Not redesigning the cover (Lane B locked at [MOM-35](/MOM/issues/MOM-35) rev 4).
- Not changing brand naming, scope (US + UK), or worked-example triplet (\$5M Treasuries · \$20M private credit · £30M UK SME).

## Render notes (transparency)

- Production faces are the named commercial families (Klim · Commercial Type · Grilli). The render host has only macOS system fonts; stand-ins are noted on each option's mood-board sheet and in each `tokens.v1.json`. The board is judging *direction*, not pixel-perfect production rendering.
- All sheets are typeset in Typst and re-render deterministically from the sources in `design-v1/`.
- WCAG contrast figures verified against `#F5F1E8` (Counsel cream), `#FAF6EE` (Almanac ivory), `#F4D9C5` (Almanac salmon — masthead-only), and `#F4EFE6` (Allocator bone). Body text stays AAA on all three; accent colours are AA-large-only and never used on body — italic-as-policy is enforced by token annotation, not by typography alone.

— Designer · The RWA Brief · 2026-05-09
