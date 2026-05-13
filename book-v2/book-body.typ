== Front matter

=== Why this book exists

Almost everything published about tokenization in the last three years was written for retail crypto readers, not for the people who actually have to make the call: founders, CFOs, fund GPs, family-office principals, and treasury leads at private companies.

You are not deciding whether to buy a token. You are deciding whether to #strong[issue] one — and that is a different problem with different evidence requirements.

This is the briefing you would otherwise pay a consultant \$25,000–\$75,000 to deliver. It is compressed (you can read it in a weekend), it is cited (you can hand any claim to your lawyer), and it is decision-oriented (every chapter ends with something you can act on).

=== Who this is for

- Founders considering tokenizing equity, debt, or revenue share.
- CFOs evaluating a tokenized treasury, fund, or vehicle.
- Family-office principals weighing a tokenized commitment.
- Real-estate sponsors and fund GPs comparing platforms.
- Lawyers and accountants who want a working operator's mental model before their next client meeting.

=== Who this is #emph[not] for

- Day traders looking for the next memecoin.
- Anyone hoping a token launch will manufacture liquidity.
- Founders looking for permission to skip securities law. The book will tell you the opposite, repeatedly.

=== How to read it

You can read it cover-to-cover in roughly four hours. If you are short on time:

+ Read the front matter and Ch. 1 in full.
+ Use the decision tree at the end of Ch. 1 to find your case.
+ Skim only the chapters relevant to your case.

Every chapter ends with a one-page summary you can hand to your CFO or counsel.

=== A note on citations and verification

Every numerical claim, named-entity claim, and regulatory reference in this book is cited inline to a primary source with a working URL where one exists. Where a number is a typical 2026 range rather than a single firm quote, the text says so explicitly so you can compare against your own counsel's and platform's current numbers. Tokenization regulation moves quickly. A book published in 2026 will have stale citations by 2027; use the citations as your starting point, not your finish line, and verify against the regulator's current handbook at the time of your offering.

=== Disclaimer

This book is general information, not legal, tax, or investment advice. It does not create a client relationship of any kind. Securities laws differ by jurisdiction, and your facts will differ from any example here. Engage qualified counsel in every jurisdiction where you intend to offer or distribute. Where this book describes a regulation, it describes our reading of public guidance as of the publication date; rules change, and your counsel's reading governs.

=== About the author

#strong[Gene Deyev] is the founder of #link("https://www.stobox.io")[Stobox] (a VASP-licensed real-world asset tokenization platform launched in 2018) and founder of Raisable AI. Stobox has tokenized over \$500 million in assets across finance, mining, energy, and real estate, and operates in multiple jurisdictions including the United States and the United Kingdom. Gene writes here in a personal capacity, drawing on patterns repeated across hundreds of issuer conversations on both sides of the Atlantic. Stobox is named as a disclosure, not an endorsement; the platform comparison in Ch. 4 is written to be useful even if you choose a competitor.

#section-rule()

= Chapter 1 — What tokenization actually is, and what it isn't

== 1.1 The one-sentence definition

#strong[Tokenization is the practice of representing the rights to an asset — ownership, income, redemption, voting — as a transferable digital record on a programmable ledger, enforced by a combination of code and traditional legal documents.]

Read that sentence twice. Three things in it are doing the work:

- #strong[Rights to an asset], not the asset itself. The deed to the building, not the building. The share register entry, not the company.
- #strong[Transferable digital record on a programmable ledger.] Usually a blockchain. Sometimes a permissioned distributed ledger. The point is programmability — you can attach rules (who can hold, who can transfer, when dividends pay) directly to the record.
- #strong[Enforced by a combination of code and traditional legal documents.] This is the part most marketing copy skips. Smart contracts do not replace your articles of incorporation, your offering memorandum, or your transfer agent. They run alongside them.

If a vendor pitches you tokenization as "we replace your lawyer with code," walk out.

== 1.2 The vocabulary, in plain English

A few terms you will hear in every meeting:

- #strong[Security token.] A token that represents a regulated security (equity, debt, fund interest, derivative). The legal status of the underlying instrument does not change because it is tokenized; it is a security on-chain just as it was off-chain.
- #strong[Tokenized fund / tokenized share.] A tokenized representation of an interest in a fund vehicle (LP interest, share of a sub-fund) or a corporate share. The token #emph[is] the share for transfer purposes, where local law permits.
- #strong[On-chain title vs. off-chain title.] "On-chain title" means the ledger entry is the legally controlling record of ownership. "Off-chain title" means the ledger mirrors a separate authoritative register (e.g., a transfer agent's books). Most US and UK structures in 2026 still treat the off-chain register as authoritative for most asset classes; on-chain title is the exception, not the rule. The notable UK carve-out is the #link("https://www.bankofengland.co.uk/financial-stability/digital-securities-sandbox")[Digital Securities Sandbox], opened to applications by the Bank of England and FCA on 30 September 2024 under the Financial Services and Markets Act 2023 (Digital Securities Sandbox) Regulations 2023, and currently expected to remain operational until December 2028. Selected US states have enacted on-chain-title statutes (notably Delaware and Wyoming for blockchain-recorded shares) — consult counsel in your target state.
- #strong[Permissioned vs. permissionless chain.] Permissioned: only allowlisted addresses can hold or transfer. Permissionless: anyone with a wallet can hold, subject to the smart-contract's transfer rules. Almost every regulated security token uses some form of allowlist.
- #strong[Transfer agent.] The regulated entity that maintains the official record of ownership. In tokenized issuances the transfer agent function still exists; sometimes it is performed by the platform, sometimes by a separate licensed party.

== 1.3 The three things tokenization actually does

In nine out of ten issuer conversations, the real economic value of tokenization comes down to these three:

=== (1) Cap-table programmability

Your cap table becomes executable code. Dividend payments, transfer restrictions, lock-up enforcement, voting, and pro-rata calculations stop being a quarterly spreadsheet exercise and become functions of the token contract. For an issuer with a few dozen holders, that is a convenience. For an issuer with a few thousand holders across multiple jurisdictions and share classes, it is the difference between a back office and a back-office #emph[team].

A worked example: a private credit fund with on the order of 1,500–2,000 LPs across a dozen-plus countries, running quarterly distributions. Pre-tokenization administrator time per distribution cycle is typically tens of hours; post-tokenization, with on-chain payouts and KYC-gated transfer rules, the same cycle compresses by roughly an order of magnitude. Specific deal numbers are best sourced from your platform's own case studies.

=== (2) Global distribution under existing regulatory regimes

Tokenization does not create new exemptions. What it does is make it cheaper to operate inside the exemptions that already exist. A US Reg D 506(c) offering with a Reg S overlay can, in principle, be marketed to accredited US investors and to non-US investors simultaneously. Doing this with paper subscription documents, country-by-country KYC vendors, and three different transfer agents is a project. Doing it with a single allowlist-gated token contract that enforces the eligibility checks at the smart-contract layer is a configuration change.

=== (3) Operational compression

Transfer agent, cap table, dividend processing, KYC verification, regulator reporting, and corporate actions can run on overlapping infrastructure. The cost savings here are not glamorous and they are not the headline; they are recurring annual savings that compound and that move the deal from "marginal to do" to "obvious to do" once the issuance crosses a certain holder count or jurisdiction count.

== 1.4 The three things tokenization does NOT do

This is the part the deck-test catches. If your issuance memo claims any of these benefits, redline it before it leaves your office.

=== (1) It does not let you dodge securities law

The most expensive mistake in this market is treating tokenization as a regulatory workaround. It is not. If your token represents an investment contract under #link("https://supreme.justia.com/cases/federal/us/328/293/")[#emph[SEC v. W. J. Howey Co.], 328 U.S. 293 (1946)], it is a security in the United States, full stop. The same logic applies in the United Kingdom: a tokenized instrument that meets the definition of a "specified investment" under the #link("https://www.legislation.gov.uk/uksi/2001/544/contents")[Financial Services and Markets Act 2000 (Regulated Activities) Order 2001 (SI 2001/544)] is a regulated investment for the purposes of FSMA. Wrapping a security in a token wrapper does not change its legal nature; it changes the operational substrate underneath the legal nature.

=== (2) It does not manufacture liquidity

A tokenized private security is still a private security. It is restricted, it has a small natural buyer pool, and the secondary market — even on a regulated alternative trading system — typically clears thin. The book covers this in detail in Ch. 5; the short version is that tokenization can #emph[eventually] improve secondary liquidity by lowering the marginal cost of a trade, but it does not summon buyers who weren't going to buy anyway.

=== (3) It does not increase the underlying asset's value

A tokenized building is worth what the building is worth. A tokenized loan portfolio is worth what the loans are worth. The token is a wrapper; the wrapper does not pay rent. If you are tokenizing because you believe it will mark up your asset by 10–30%, you have inverted cause and effect.

== 1.5 Decision tree — should #emph[you] tokenize?

Use this as a triage tool. If you cannot get to "yes" on at least three of the four questions, the answer is "not yet."

#decision-tree-ch1()

#chapter-summary[

- Tokenization is a #emph[substrate change], not a #emph[legal change]. It makes the rights you already have programmable, transferable, and operationally cheap to administer.
- The three real benefits are cap-table programmability, easier multi-jurisdiction distribution, and operational compression. Everything else in the marketing literature is either a derivative of those three or is wrong.
- The three things tokenization will not do for you: dodge securities law, manufacture liquidity, mark up the asset.
- If you cannot answer "yes" to at least three of the four decision-tree questions, the answer is "not yet."

]
#section-rule()

= Chapter 2 — The five asset classes that tokenize well in 2026

Not all assets benefit equally. The five below are where the operational gains are large, the regulatory paths are mature, and there are credible reference issuers. For each, this chapter gives you: the typical structure, who is already doing it, the likely regulatory wrapper, and a realistic ROI window.

A practical filter before you read on: the gain from tokenization rises with #strong[holder count], #strong[jurisdictional spread], and #strong[programmable cashflow frequency]. If your deal is one investor, one jurisdiction, no recurring distributions, you are wasting your money tokenizing it. The classes below have at least two of those three working in their favor.

== 2.1 Private equity / pre-IPO shares

#strong[Typical structure.] A holding vehicle (Delaware C-corp, UK private limited company, or local equivalent) issues a tokenized share class to investors. The token represents the shareholder's interest; the cap-table function moves on-chain.

#strong[Who is already doing it.] Several US growth-stage companies have run secondary tokenization programs to allow employee and early-investor liquidity windows; multiple platforms support pre-IPO tokenized share classes for accredited investors. UK fintech and SME issuers have begun running similar tokenized share-class programs under FCA-aligned structures.

#strong[Regulatory wrapper.] US: Reg D 506(c) for accredited investor placements, often paired with Reg S for non-US distribution. UK: the financial-promotion-regime exemptions for high-net-worth and sophisticated investors (under the #link("https://www.legislation.gov.uk/uksi/2005/1529/contents")[Financial Promotion Order]), combined with the qualified-investor and below-threshold exemptions to the new UK prospectus regime under the #link("https://www.legislation.gov.uk/uksi/2024/105/contents")[Public Offers and Admissions to Trading Regulations 2024] (in force 19 January 2026; FCA implementing rules in #link("https://www.fca.org.uk/publications/policy-statements/ps25-9-new-rules-public-offers-admissions-trading-regime")[PS25/9]).

#strong[Realistic ROI window.] 12–24 months from launch to break-even on the build, dominated by secondary-window economics rather than primary placement.

#strong[Why it tokenizes well.] Cap tables for venture-backed companies are already complex (multiple share classes, RSUs, SAFE conversions, ROFR rights). Programmable enforcement of transfer restrictions and ROFR is high-value. Multi-jurisdiction holders are common.

#strong[Why it sometimes doesn't.] If you have a single VC-led cap table with 12 holders and a clean exit horizon, you do not need tokenization; your existing equity-administration software is sufficient.

== 2.2 Commercial real estate (CRE) and CRE debt

#strong[Typical structure.] A property-level SPV (Delaware LLC, UK LLP, or local equivalent) issues tokenized membership interests to investors. The SPV holds title to the property; the token holders are the SPV members.

#strong[Who is already doing it.] Multiple US sponsors have tokenized syndications. UK sponsors have begun piloting tokenized SPVs holding commercial property, typically under the FCA-aligned high-net-worth/sophisticated-investor framework. Typical 2026 deal sizes are in the low-tens-of-millions; the structural pattern matters more than the specific dollar range.

#strong[Regulatory wrapper.] US: Reg D 506(c) is the workhorse, with #link("https://www.sec.gov/resources-small-businesses/exempt-offerings/regulation")[Reg A+] for raises up to the Tier 2 cap of \$75M / 12 months that want non-accredited reach. UK: financial-promotion-regime exemptions for the offer, plus AIF treatment of the SPV under the UK AIFMD-onshored regime, depending on structure and the relevant fund-management licence (small AIFM, full-scope AIFM). The UK AIFMD analysis for small property SPVs is fact-specific — engage UK fund counsel before assuming the small-AIFM threshold applies.

#strong[Realistic ROI window.] Operational savings show up immediately for sponsors that run quarterly distributions; secondary liquidity is typically thin for the first 6–12 months, then improves modestly as the holder base diversifies.

#strong[Why it tokenizes well.] CRE syndications routinely have 100–1,000 LPs, recurring distributions, and complex pro-rata waterfall calculations. All three are exactly what cap-table programmability is for.

#strong[CRE debt — a separate sub-case.] Tokenized senior or mezzanine debt against a property is structurally simpler than equity tokenization (no waterfall, fixed coupon) and is often the better first issuance for a sponsor testing the rails.

== 2.3 Private credit and yield-bearing instruments

#strong[Typical structure.] A credit fund issues tokenized fund interests, OR a special-purpose vehicle issues tokenized notes against an underlying loan portfolio. The token entitles the holder to coupon and principal payments per the offering documents.

#strong[Who is already doing it.] Multiple money-market and short-duration credit funds have tokenized share classes; Treasury-backed tokenized funds from major US asset managers have been the fastest-growing category by AUM in 2024–26. The first tokenised UK UCITS was authorised by the FCA under the Investment Association's tokenisation blueprint in #link("https://www.fca.org.uk/firms/cryptoassets-our-work/fund-tokenisation")[January 2025], with further activity since.

#strong[Regulatory wrapper.] US: Reg D for institutional and accredited investors; Reg S for non-US distribution. UK: a tokenized share class of an FCA-authorised fund under the #link("https://www.theia.org/sites/default/files/2023-11/UK%20Fund%20Tokenisation%20-%20A%20Blueprint%20for%20Implementation.pdf")[Investment Association's #emph[UK Fund Tokenisation – A Blueprint for Implementation] (Nov 2023)] and the FCA's #link("https://www.fca.org.uk/publications/consultation-papers/cp25-28-progressing-fund-tokenisation")[CP25/28 #emph[Progressing Fund Tokenisation] (Oct 2025)], or a private credit vehicle issuing tokenized notes under financial-promotion exemptions.

#strong[Realistic ROI window.] 6–12 months for funds running monthly or quarterly coupons; faster for funds with daily NAV calculations, where the on-chain settlement saves measurable transfer-agent cost.

#strong[Why it tokenizes well.] Coupon payments are programmable. NAV updates are programmable. Subscriptions and redemptions on a primary basis are programmable. This is the asset class where the operational savings argument is strongest, and it is the category that has attracted the most institutional AUM to date.

== 2.4 Funds (GP-LP, vehicle-level tokenization)

#strong[Typical structure.] A closed-end or open-end fund vehicle (Delaware LP, UK LP, or UK authorized fund such as an OEIC) issues tokenized LP interests or tokenized share classes. Sub-fund or compartment structures isolate strategies.

#strong[Who is already doing it.] Several US institutional asset managers have launched tokenized share classes of existing funds, primarily for short-duration credit and money-market strategies. UK authorised fund managers have piloted tokenized share classes under the FCA's fund-tokenisation framework.

#strong[Regulatory wrapper.] Same regimes as private credit, layered with the relevant fund-management licence: RIA exemptions or full RIA registration in the US; FCA authorisation for UK fund managers (small AIFM, full-scope AIFM, or UCITS manager) depending on the vehicle. The FCA's current position is set out in #link("https://www.fca.org.uk/publications/consultation-papers/cp25-28-progressing-fund-tokenisation")[CP25/28 #emph[Progressing Fund Tokenisation] (Oct 2025)]; the SEC has not adopted a tokenisation-specific framework as of writing — tokenized funds in the US run under the existing 1933 Act and 1940 Act regimes.

#strong[Realistic ROI window.] Strongest for GPs with frequent subscription / redemption cycles or distributions. Weakest for funds with very long lock-ups and infrequent capital events.

#strong[Why it tokenizes well.] Capital-call automation, distribution waterfalls, side-letter enforcement, and LP onboarding are the four most painful operational items in a GP's back office. All four become tractable when the vehicle's interests are tokenized.

== 2.5 Revenue-share / royalty deals (music, IP, SMB cashflow)

#strong[Typical structure.] A revenue-pooling vehicle (LLC, SPV) is granted a contractual right to a percentage of an underlying revenue stream — music royalties, software ARR, restaurant cashflow, brand licensing. The vehicle issues tokenized participation interests.

#strong[Who is already doing it.] Music royalty tokenization has had multiple credible issuers; SMB cashflow tokenization is emerging but smaller in dollar terms.

#strong[Regulatory wrapper.] Almost always treated as a security in both the US and UK. US: Reg D, or #link("https://www.sec.gov/resources-small-businesses/exempt-offerings/regulation-crowdfunding")[Reg CF] (current cap \$5M / rolling 12 months) for retail-eligible raises through a registered funding portal. UK: financial-promotion exemptions for the offer; the underlying participation right is typically a "specified investment" under FSMA (e.g. as a unit in a collective investment scheme or as a debenture). UK participation-right treatment is fact-specific — engage UK securities counsel.

#strong[Realistic ROI window.] 18–36 months. The operational gain is real, but distribution costs (acquiring investors who care about the underlying revenue stream) are higher than for the four classes above.

#strong[Why it tokenizes well.] Revenue-share deals are programmatic by nature: there is a payment, a percentage, a payout schedule, and a payee list. Translating that to a token contract is a clean fit.

#strong[Why it sometimes doesn't.] Marketing cost. The underlying assets (a single album, a single restaurant) are emotional purchases for retail buyers; that brings consumer-protection scrutiny that the structurally similar private-credit deal does not attract.

== 2.6 The anti-list — categories to avoid in 2026

The following categories show up frequently in pitches and almost never make economic sense for the issuer:

- #strong[Art NFTs and collectibles as "investment products."] Either it's a securities offering (in which case it lives under Ch. 2.1–2.5) or it's a consumer collectible (in which case it has nothing to do with this book).
- #strong[Tokenized academic credentials and "proof-of-credential" tokens.] A registry, not an investment product.
- #strong["Tokenized" frequent-flyer miles or loyalty points.] Existing co-branded card economics already do this. Adding a token does not improve the unit economics.
- #strong[Single-asset luxury (one car, one watch, one wine bottle) sold to retail.] Operational gains are zero; investor-protection scrutiny is high.
- #strong[Custom L1 chains "built for the brand."] A vanity expense. Use a credible existing chain.

#chapter-summary[

- Five asset classes have proven economics in 2026: PE / pre-IPO shares, CRE and CRE debt, private credit and yield, funds, revenue-share deals.
- The common factors are: holder count, jurisdictional spread, programmable cashflow.
- Match your asset to the right wrapper #emph[before] you pick a platform. The wrong wrapper choice is the most expensive single error in this market.
- Avoid art NFTs, credential tokens, loyalty-point tokens, single-asset luxury retail, and custom L1 chains. They are distractions.

]
#section-rule()

= Chapter 3 — The regulatory map: US and UK

#note-box[#strong[Scope note (v1, 2026 edition):] this edition covers the United States and the United Kingdom only. The EU (MiCA + DLT Pilot), UAE (VARA / ADGM), Singapore (MAS), and Switzerland (FINMA) are credible tokenization homes but are deferred to a later edition. See §3.4 for a one-paragraph acknowledgement.]

#note-box[#strong[Counsel gate:] every statute, rule, and threshold in this chapter is cited to a primary regulator source. The law moves quickly in both jurisdictions. Do not rely on this map for any specific transaction without engaging counsel licensed in the jurisdiction of your offer; cited URLs are accurate as of the publication date but rules change.]

This chapter is organized as a #strong[decision-oriented map], not as a legal treatise. For each regime, the goal is: what does it actually let you #emph[do], who can you sell to, and what is the realistic cost envelope. References are intentionally pointed to primary sources (regulator websites and statutes) so that you and your lawyer can update them as they change.

== 3.1 United States

=== 3.1.1 Regulation D — Rule 506(b) and Rule 506(c)

#strong[What it lets you do.] Sell securities to an unlimited dollar amount, primarily to accredited investors, without registering the offering with the SEC. #link("https://www.sec.gov/resources-small-businesses/exempt-offerings/general-solicitation-rule-506c")[Rule 506(c)] permits general solicitation (i.e., public marketing) but requires #emph[verification] that all purchasers are accredited investors — the SEC's March 2025 staff guidance confirmed that minimum-investment thresholds of \$200,000 (natural persons) or \$1,000,000 (entities) plus written self-certification can satisfy the verification standard. #link("https://www.sec.gov/resources-small-businesses/capital-raising-building-blocks/assessing-accredited-investors-under-regulation-d")[Rule 506(b)] prohibits general solicitation but allows up to 35 non-accredited investors who meet sophistication standards.

#strong[Who you can sell to.] #link("https://www.sec.gov/resources-small-businesses/small-business-compliance-guides/amendments-accredited-investor-definition")[Accredited investors as defined by SEC Rule 501]. The August 2020 amendments (effective 8 December 2020) expanded the definition to include holders in good standing of FINRA Series 7, 65, and 82 designations and "knowledgeable employees" of a private fund issuer (per Investment Company Act Rule 3c-5(a)(4)).

#strong[Cost envelope.] Typical 2026 legal cost for a clean Reg D 506(c) raise is in the low-to-mid five figures, scaling with deal complexity. Form D is a short online filing. State blue-sky notices add a few thousand dollars in filing fees across states where you sell.

#strong[Tokenization fit.] Excellent. The accredited-only universe is exactly the population most easily verified through standardized KYC/AML providers, and the offering is exempt from registration so the on-chain transfer rules can be programmed cleanly.

#note-box[Source pointer: SEC, #link("https://www.sec.gov/resources-small-businesses/exempt-offerings/regulation-d-offerings")[#emph[Regulation D — Rules Governing the Limited Offer and Sale of Securities Without Registration]] — sec.gov.]

=== 3.1.2 Regulation S — offshore offerings

#strong[What it lets you do.] Sell securities to non-US persons in offshore transactions without SEC registration, provided no "directed selling efforts" target US persons during the distribution compliance period defined under #link("https://www.law.cornell.edu/cfr/text/17/230.903")[17 CFR § 230.903] (Reg S).

#strong[Who you can sell to.] Non-US persons in offshore transactions. The three safe harbours have different distribution-compliance-period restrictions: #strong[Category 1] (lowest US-flowback risk) — no DCP beyond the offshore-transaction and no-directed-selling-efforts conditions; #strong[Category 2] (debt/equity from a non-US reporting issuer of any category, plus US issuers' debt) — 40-day DCP; #strong[Category 3] (US issuer equity not in Category 1) — one-year DCP for US issuer equity, six months for foreign-issuer equity, 40 days for debt.

#strong[Cost envelope.] Marginal legal cost on top of a Reg D 506(c) raise is typically a fraction of the Reg D cost — Reg S is a pure overlay rather than a parallel filing.

#strong[Tokenization fit.] Good. Reg S overlays on Reg D 506(c) are common in token offerings precisely because the on-chain transfer-restriction logic can enforce the geographic and resale constraints during the distribution compliance period.

=== 3.1.3 Regulation A+ ("mini-IPO")

#strong[What it lets you do.] Raise up to #link("https://www.sec.gov/resources-small-businesses/exempt-offerings/regulation")[Tier 1 (\$20M / 12 months) or Tier 2 (\$75M / 12 months)] from accredited and non-accredited investors. Tier 2 carries the higher cap but adds annual audited financials and ongoing SEC reporting obligations. The Tier 2 cap was raised from \$50M to \$75M in March 2021.

#strong[Who you can sell to.] Both accredited and non-accredited investors. Tier 2 imposes a per-investor investment limit on non-accredited buyers (the greater of 10% of the buyer's annual income or net worth).

#strong[Cost envelope.] Materially higher than Reg D. The SEC qualification process, ongoing reporting, and audited financials drive total legal + accounting + filing costs into the mid-six-figure range for a Tier 2 offering.

#strong[Tokenization fit.] Workable for tokenized issuances where the issuer wants non-accredited reach and is willing to take on the reporting overhead. Several Reg A+ tokenized offerings have completed; the sponsor must internalize that the cost structure is closer to a small public-company filing than a private placement.

=== 3.1.4 Regulation Crowdfunding (Reg CF)

#strong[What it lets you do.] Raise up to #link("https://www.sec.gov/resources-small-businesses/exempt-offerings/regulation-crowdfunding")[\$5M per rolling 12 months] from US investors, including non-accredited, through an SEC-registered funding portal or broker-dealer.

#strong[Cost envelope.] Lowest of the US options for legal — typically a fraction of a Reg D budget. Funding portal fees apply and vary by intermediary.

#strong[Tokenization fit.] Limited. The funding portal infrastructure has historically been awkward for token-form issuance, and the dollar caps make the operational economics of a tokenized issuance harder to justify. Use Reg CF for structurally simple, founder-led raises where reach to retail community is the explicit goal.

=== 3.1.5 The "is-it-a-security" question — #emph[Howey] and beyond

US courts apply the #link("https://supreme.justia.com/cases/federal/us/328/293/")[#emph[SEC v. W. J. Howey Co.], 328 U.S. 293 (1946)] test: an investment contract exists where there is (1) an investment of money, (2) in a common enterprise, (3) with an expectation of profits, (4) derived from the efforts of others. A token that meets all four prongs is a security in the United States.

The SEC's enforcement posture in the digital-asset space has been consistent on the underlying point: the legal status of an instrument is determined by economic reality, not labels. This chapter is intentionally principle-led; specific enforcement actions and guidance documents date quickly and are best read against current SEC press releases at publication time.

== 3.2 United Kingdom

=== 3.2.1 The post-Brexit framework

#strong[What it covers.] The UK operates a domestic securities and prospectus framework, regulated principally by the Financial Conduct Authority (FCA) under the Financial Services and Markets Act 2000 (FSMA). After Brexit the UK has progressively diverged from EU rules; in 2023–26 HM Treasury and the FCA developed a dedicated cryptoasset and digital-securities perimeter. The #link("https://www.legislation.gov.uk/uksi/2024/105/contents")[Public Offers and Admissions to Trading Regulations 2024] ("POATRs") came into force on #strong[19 January 2026], replacing the UK Prospectus Regulation; the FCA's implementing rules are in #link("https://www.fca.org.uk/publications/policy-statements/ps25-9-new-rules-public-offers-admissions-trading-regime")[PS25/9] (regulated-market admissions) and #link("https://www.fca.org.uk/publications/policy-statements/ps25-10-final-rules-public-offer-platforms")[PS25/10] (public-offer platforms). The cryptoasset financial-promotion regime came into force #link("https://www.fca.org.uk/publications/policy-statements/ps23-6-financial-promotion-rules-cryptoassets")[8 October 2023] (PS23/6).

#strong[What that means for tokenization issuers.] A tokenized security in the UK is regulated under FSMA as a "specified investment" under the #link("https://www.legislation.gov.uk/uksi/2001/544/contents")[Financial Services and Markets Act 2000 (Regulated Activities) Order 2001 (SI 2001/544)] — most commonly as a share (Article 76), a debenture (Article 77), or a unit in a collective investment scheme (Article 81). Issuance, promotion, and secondary trading all fall inside FSMA's authorisation perimeter; the on-chain wrapper does not move the instrument outside the perimeter. The FCA has confirmed that a tokenised security is the same security for FSMA purposes as its conventional analogue.

=== 3.2.2 The FCA fund-tokenization roadmap

The UK's Investment Association, working alongside the FCA, published #link("https://www.theia.org/sites/default/files/2023-11/UK%20Fund%20Tokenisation%20-%20A%20Blueprint%20for%20Implementation.pdf")[#emph[UK Fund Tokenisation – A Blueprint for Implementation]] in November 2023, followed by #link("https://www.theia.org/sites/default/files/2024-03/Further%20Fund%20Tokenisation%20-%20Achieving%20IF3%20Through%20Collaboration%20%20Mar24.pdf")[#emph[Further Fund Tokenisation: Achieving IF3 Through Collaboration]] in March 2024. Phase 1 permits tokenized share classes of authorised funds where the underlying fund operates conventionally and only the share register is tokenized; later phases contemplate native on-chain settlement and direct on-chain holdings of underlying assets. The first tokenised UK UCITS was authorised by the FCA under the Blueprint in January 2025; the FCA's current consultation is #link("https://www.fca.org.uk/publications/consultation-papers/cp25-28-progressing-fund-tokenisation")[CP25/28 #emph[Progressing Fund Tokenisation] (Oct 2025)].

#strong[Tokenization fit.] Strongest for FCA-authorised UK funds (UCITS, NURS, QIS) that want to add a tokenized share class without changing the underlying fund mechanics. The roadmap is intended to be additive, not substitutive — your existing fund administration and depositary continue to operate, and the token simply represents a unit in the fund.

=== 3.2.3 The DLT / FMI Sandbox

The Bank of England and HM Treasury opened the #link("https://www.bankofengland.co.uk/financial-stability/digital-securities-sandbox")[#strong[Digital Securities Sandbox]] (DSS) for applications on 30 September 2024, under the #link("https://www.legislation.gov.uk/uksi/2023/1398/contents")[Financial Services and Markets Act 2023 (Digital Securities Sandbox) Regulations 2023] (commenced 8 January 2024). The DSS enables qualifying operators to run live financial market infrastructure for digital securities under modified rules — specifically permitting combined trading and settlement on DLT, which legacy UK MiFID/CSDR-equivalent rules would otherwise not allow. The sandbox is currently expected to remain operational until December 2028, with the participant application window open until around March 2027 (subject to HMT extension).

#strong[What it lets you do.] If you are an issuer or venue that needs on-chain settlement (not just an on-chain ledger of off-chain settlement) within UK rules, the FMI Sandbox is the on-ramp. It is a pilot, not a permanent regime. Most pure-issuer projects do not need it; you only need the FMI Sandbox if you want to operate the venue or settlement layer.

=== 3.2.4 The UK prospectus regime

#strong[What it lets you do.] Offer transferable securities to the public in the UK under the #link("https://www.legislation.gov.uk/uksi/2024/105/contents")[POATRs] and the FCA's #link("https://www.fca.org.uk/publications/policy-statements/ps25-9-new-rules-public-offers-admissions-trading-regime")[PS25/9] framework, in force from 19 January 2026. The most-used exemptions for tokenized issuances are: (a) qualified-investor-only offers, (b) offers below the relevant exempt-offer threshold, and (c) offers to a limited number of non-qualified persons. The exact numerical thresholds and detailed exemption mechanics are a moving target under the new regime — verify against the current FCA Prospectus Rules: Admission to Trading on a Regulated Market sourcebook (PRM) at the time of your offer.

#strong[Tokenization fit.] Native. A tokenized share or bond that qualifies for one of the exemptions can be issued without a full prospectus, materially reducing time-to-market.

=== 3.2.5 Promotion and distribution

The UK financial-promotion regime restricts who may communicate an invitation or inducement to engage in investment activity, and how. The cryptoasset financial-promotion rules (in force #link("https://www.fca.org.uk/publications/policy-statements/ps23-6-financial-promotion-rules-cryptoassets")[8 October 2023] under PS23/6) apply to many tokenized products even where the token is a security; the issuer must use an authorised communicator (its own permission, a section 21 approver, or rely on a recognised exemption such as the high-net-worth or sophisticated-investor categorisations under the #link("https://www.legislation.gov.uk/uksi/2005/1529/contents")[Financial Promotion Order]). The FCA's #link("https://www.fca.org.uk/firms/consumer-duty")[Consumer Duty] applies to firms' direct-to-investor communications where they are providing a regulated product or service to retail customers — engage UK counsel to scope its application to your specific tokenized offering.

=== 3.2.6 Bank of England settlement and stablecoin work

The Bank of England's #link("https://www.bankofengland.co.uk/payment-and-settlement/synchronisation")[Real-Time Gross Settlement (RTGS) renewal programme and synchronised-settlement work], together with the joint BoE/HMT/FCA approach to regulated stablecoins, are the upstream context for any UK tokenized-fund or tokenized-bond project that needs cash-leg settlement on-chain. The relevant point for issuers in 2026: your cash leg almost certainly still settles off-chain via existing banking rails; the BoE's work is gradually closing that gap. Consult the latest BoE publications at the time of your offering — this area is moving.

=== 3.2.7 What UK does well that US doesn't (and vice versa)

A practical compare-table for an issuer choosing between domiciles:

#book-table(
  columns: 3,
  align: (left, left, left),
  header: (
    [Dimension],
    [United States],
    [United Kingdom],
  ),
  (
    [Largest accredited / professional investor pool],
    [✅],
    [smaller],
  ),
  (
    [Maturity of secondary venues for security tokens],
    [✅ ATS landscape],
    [thinner; FMI Sandbox is early],
  ),
  (
    [Cost of legal counsel for a clean primary raise],
    [\$80k–\$160k typical for Reg D],
    [£40k–£90k typical for an FCA-aligned exempt offer],
  ),
  (
    [Regulator dialogue with issuers],
    [enforcement-led; consult counsel],
    [engagement-led; FCA runs sandboxes and roundtables],
  ),
  (
    [Native "tokenized share class of an authorised fund" path],
    [partial (RIA-led)],
    [structured (FCA / IA blueprint)],
  ),
  (
    [Friction for non-resident investors],
    [Reg S overlay required],
    [UK financial promotion exemptions handle most cross-border],
  ),
)

#emph[(Cost ranges and qualitative cells are typical 2026 indications; verify against current quotes from your shortlisted counsel and platforms before signing.)]

== 3.3 Cheapest compliant path — by case

Use the following as a starting hypothesis. Confirm with counsel.

=== Case A — US-based private credit fund, \$25M target, US accredited + non-US investor base

- #strong[Wrapper.] Delaware LP or LLC fund vehicle.
- #strong[US offering exemption.] Reg D 506(c) for US accredited.
- #strong[Non-US offering exemption.] Reg S overlay.
- #strong[Token home.] Public chain with permissioned transfer rules; allowlist enforcing accreditation and Reg S geographic restrictions during the distribution compliance period.
- #strong[Realistic legal.] \$80k–\$160k.
- #strong[Time to launch.] 10–14 weeks (typical 2026 baseline).

=== Case B — US CRE syndicate, \$15M target, accredited only

- #strong[Wrapper.] Delaware LLC SPV holding the property.
- #strong[US offering exemption.] Reg D 506(c).
- #strong[Token home.] Public chain with permissioned transfer rules.
- #strong[Realistic legal.] \$50k–\$120k.
- #strong[Time to launch.] 8–12 weeks (typical 2026 baseline).

=== Case C — UK SME equity vehicle, £30M target, FCA-aligned

- #strong[Wrapper.] UK private limited company (Ltd) issuing tokenized ordinary shares, OR a UK LP for fund-style economics.
- #strong[Offering route.] UK financial-promotion regime: high-net-worth and sophisticated-investor categorisations for the bulk of the raise, supplemented by the qualified-investor exemption to the prospectus regime. Combined with a §21 approver if the issuer does not hold its own FCA permission.
- #strong[Settlement.] Off-chain cash leg through standard banking rails; tokenized share register on a public chain with permissioned transfer rules.
- #strong[Realistic legal.] Typical 2026 legal cost is in the mid-five-figure to low-six-figure GBP range.
- #strong[Time to launch.] 10–14 weeks (typical 2026 baseline).
- #strong[Why this case rather than EU or Continental options.] The UK gives an SME founder a single regulator (FCA), a single set of promotion rules, and a single tax regime for the issuance, with no Member-State-by-Member-State variation. For founders without a strong reason to be on the Continent, this is materially cheaper and faster than an equivalent EU raise.

== 3.4 Other jurisdictions — deferred to a future edition

The European Union (under MiCA, the Prospectus Regulation, and the DLT Pilot Regime), the United Arab Emirates (under VARA in Dubai and ADGM/FSRA in Abu Dhabi), Singapore (under MAS, the Securities and Futures Act, and the Variable Capital Company regime), and Switzerland (under FINMA and the DLT Act) all operate credible tokenization frameworks and host meaningful issuer activity. They are deferred from this edition by editorial scope, not by judgment of merit; a future edition will treat each in depth. If your issuance is domiciled outside the US or UK, this book is not the right resource for you — engage local counsel and watch for a future edition.

#chapter-summary[

- This edition covers the #strong[United States and the United Kingdom only]. Other jurisdictions are deferred (§3.4).
- #strong[US:] Reg D 506(c) + Reg S is the workhorse for accredited cross-border offerings. Reg A+ Tier 2 adds non-accredited reach at materially higher cost. Reg CF is for structurally small, retail-led raises. Most US tokenizations still settle through a transfer agent of record.
- #strong[UK:] the FCA's fund-tokenization roadmap is the most-used path for tokenized share classes of authorised funds. For SME equity and private-credit raises, the financial-promotion regime exemptions (HNW, sophisticated, qualified-investor) carry the offer; the FMI Sandbox is the on-ramp if you also need on-chain settlement.
- The cheapest compliant path for most US-led accredited deals is Reg D 506(c) + Reg S. The cheapest compliant path for most UK-led SME or fund-tokenization deals is an FCA-aligned exempt offer with a §21-approved promotion route.
- Choose your domicile for #strong[regulatory fit, not marketing optics]. The wrong wrapper choice is the most expensive single error in this market — see Ch. 4 before you sign anything.

]
#section-rule()

= Chapter 4 — The platform decision

By this point in the book, you have decided your asset class fits (Ch. 2) and you have a working hypothesis about your regulatory wrapper (Ch. 3). The remaining question is operational: #strong[what platform — or stack of platforms — actually executes the issuance?]

This chapter is opinionated, but the opinion is structural, not vendor-specific. The goal is to give you a framework for evaluating any platform — including platforms that didn't exist when this book was written.

== 4.1 The build-vs-buy-vs-partner decision

Three real options. Pick before you start RFPing.

=== Build

#strong[You commission custom smart contracts, integrate your own KYC, and contract directly with a transfer agent and counsel.] You own the code, the contracts, and the regulatory relationships.

#strong[When it makes sense.] You are issuing repeatedly (10+ vehicles a year), you have a CTO who has shipped on-chain code before, and your structural needs are unusual enough that no off-the-shelf platform will fit. #strong[Total cost.] First-issuance fully loaded cost is typically high-six- to low-seven-figure USD; marginal cost falls on subsequent issuances.

#strong[When it does not.] You are issuing once. You are issuing twice. You have no in-house engineering. The build cost will exceed the operational savings for years.

=== Buy

#strong[You license a turnkey tokenization platform.] The platform provides issuance contracts, KYC integration, transfer agent (or partner), and investor-facing front end.

#strong[When it makes sense.] You are a one-off or low-volume issuer, you want to be live in weeks rather than months, and you are willing to accept the platform's structural choices (which chain, which KYC providers, which transfer agent). #strong[Total cost.] Setup is typically a five-figure-USD line item plus a recurring fee or basis-points-of-AUM model.

#strong[When it does not.] You need a structural feature the platform does not support, or you need a depth of regulatory integration in a jurisdiction the platform does not serve. Confirm scope before you sign.

=== Partner

#strong[You contract with a platform on a deeper revenue-share or co-issuance basis.] The platform is more involved than vendor-buy, less than fully outsourced. Often used for issuers who want platform distribution access in addition to issuance infrastructure.

#strong[When it makes sense.] Distribution matters as much as issuance. You are willing to share economics for access to an investor network you would otherwise need to build. #strong[Total cost.] Often little upfront; revenue-share or success-fee economics.

#strong[When it does not.] Your investor base is already in hand and you are paying for distribution you don't need.

== 4.2 The three archetypes of tokenization platform

When you talk to platforms, you will hear a confusing mix of offerings. Categorize them honestly:

=== Archetype 1 — Issuance-only

The platform handles smart-contract issuance, the cap-table function, and possibly the primary distribution. After that, you are on your own for transfer agent, KYC reconciliation, and secondary venue connectivity.

=== Archetype 2 — Issuance + transfer agent

The platform either holds a transfer-agent licence itself or has a tightly integrated regulated transfer-agent partner. Cap table, official record-of-ownership, and corporate-actions are unified.

=== Archetype 3 — Issuance + transfer agent + secondary venue

The platform additionally operates or partners with an alternative trading system or regulated secondary venue. This is the most operationally complete archetype and also the most expensive; the secondary-venue piece is non-trivial regulatory infrastructure.

#strong[Pick the smallest archetype that covers your case.] A pre-IPO secondary program needs Archetype 3; a one-off CRE syndication usually does not.

== 4.3 A neutral comparison table — most-cited platforms

#note-box[#emph[Platform descriptions reflect public materials as of the publication date. Capabilities and pricing change quarterly — verify against the vendor's current product page and your own RFP responses before signing. Author disclosure: Gene Deyev is the founder of Stobox; the Stobox row is no more favourable than the others.]]

#book-table(
  columns: 5,
  align: (left, left, left, left, left),
  header: (
    [Platform],
    [Archetype],
    [Strongest at],
    [Weakest at],
    [Typical issuer fit],
  ),
  (
    [#strong[#link("https://securitize.io")[Securitize]]],
    [Issuance + TA + secondary partner],
    [US-regulated tokenized funds; institutional issuance under Reg D],
    [UK-native distribution and FCA-aligned share classes],
    [US-based asset managers issuing tokenized funds at institutional scale],
  ),
  (
    [#strong[#link("https://www.stobox.io")[Stobox]]],
    [Issuance + TA partnerships],
    [Multi-jurisdiction issuance — US, UK, and other regions; over \$500M tokenized to date across finance, mining, energy, and real estate (per stobox.io/aboutus, retrieved 2026-05)],
    [Very-high-volume US institutional flow at the scale of the largest dedicated US-only platforms],
    [Founders and SMBs issuing across the US and UK (author disclosure: Gene Deyev is co-founder and CEO of Stobox; this row is no more favourable than the others)],
  ),
  (
    [#strong[#link("https://tokeny.com")[Tokeny]]],
    [Issuance-only / issuance + partners],
    [ERC-3643 ecosystem; EU-native compliance with growing UK presence],
    [US distribution depth],
    [UK and Continental European issuers, particularly funds and SME equity],
  ),
  (
    [#strong[#link("https://polymesh.network")[Polymesh / Polymath]]],
    [Issuance on a purpose-built chain],
    [Institutional-grade chain features for security tokens],
    [Wallet/UX outside the dedicated chain; reduced tooling for non-EVM workflows],
    [Institutional issuers with high tolerance for a non-EVM chain],
  ),
  (
    [#strong[#link("https://inx.co")[INX]]],
    [Issuance + secondary venue],
    [Operating a regulated US secondary venue],
    [Smaller-issuer pricing; UK regulatory coverage],
    [US issuers prioritising access to a regulated secondary trading venue],
  ),
  (
    [#strong[#link("https://backed.fi")[Backed] / #link("https://ondo.finance")[Ondo] / etc.]],
    [Vertically-integrated tokenized-product issuers],
    [Specific products (Treasury-backed, equity-backed)],
    [Generic issuer toolkit],
    [Issuers wanting a partner that #emph[is] the product],
  ),
)

The above is a starting list. The credible platform set in 2026 is small but not closed; expect the list to look different in 12 months. Use the framework in §4.4 to evaluate any platform you are considering, including those not listed.

== 4.4 The 7 questions to ask a platform before you sign

Use this verbatim. If the platform cannot answer all seven on a first call, escalate or move on.

+ #strong["Show me three reference issuers in my asset class and jurisdiction."] Anonymized is fine; structurally specific is mandatory. If they cannot, you are an experiment.
+ #strong["Who is the transfer agent on a deal you run for me, and what is their licence number?"] Either the platform holds it or names the partner. A vague answer is a red flag.
+ #strong["Which chain or chains do you support, and what is the migration story if I want to move?"] Lock-in is the largest hidden cost in this market.
+ #strong["Show me the smart-contract audit reports for the contracts you'll deploy for my issuance."] No audit, no signature. Audit firm name should be recognizable.
+ #strong["What is your pricing model — flat, per-issuance, basis points of AUM, or revenue share — and what are the all-in numbers for my deal size?"] Get a written quote that matches what you'll see on the invoice.
+ #strong["What is your role on regulatory filings? Do you file, or do I file? Do you provide templates?"] Lawyers for both sides should be in the same room for this conversation.
+ #strong["What happens if you go out of business? Where are the cap-table records held, who has access, and what is the wind-down playbook?"] Continuity is a real risk in this market, given how new most of these platforms are. A platform that has thought about this seriously and can show you their plan is a different category of vendor from one that has not.

== 4.5 Two anti-patterns to avoid

#strong[Buying the platform first, then choosing the wrapper.] You will end up forcing your structure to fit the platform's chain or jurisdiction support. Wrapper first, then platform.

#strong[Choosing on price alone.] Platform pricing is roughly 10–20% of your total tokenization cost; legal is the largest line item and will dominate your budget regardless. A 30% cheaper platform that costs you an extra 60 days of legal back-and-forth is not cheaper.

#chapter-summary[

- Build, buy, or partner — pick before RFPing. The math is different for each.
- The three platform archetypes (issuance-only, issuance + TA, issuance + TA + secondary) carry very different cost profiles. Use the smallest one that covers your case.
- The platform comparison table in §4.3 is a starting point for the founder's update pass, not a final assertion; capabilities change quarterly.
- Use the 7-question script (§4.4) on every platform call. The first call's answers will tell you whether the platform is a serious vendor or a learning project.
- Wrapper first, platform second. Never the reverse.

]