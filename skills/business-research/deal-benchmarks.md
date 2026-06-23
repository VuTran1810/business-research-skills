# Deal Benchmark Library — valuation / M&A / capital structure

> Real-world deal anchors extracted 2026-06-22 from `a corporate-finance & M&A KB` (Ross/Vernimmen/Pike corporate finance; DePamphilis/WSP M&A process; Baker McKenzie GPMA + WilmerHale deal-point studies; Feldman-Hernandez synergy; Wangerin DD-performance; Mercer/PwC/IJRPR PMI). Steps 16.5 (assumption-benchmarking), 16.6 (valuation-engine), 17.5 (capital-structure-design) MUST read this file and benchmark every load-bearing deal input against it. Tag each input `[benchmarked: <anchor>]` or `[assumed: basis]`. A multiple or premium with no anchor is a guess.
>
> Anchors, not laws — adjust for sector/market/cycle. But if a model's deal input is far from the anchor, the burden of proof is on the model.

---

## A. VALUATION MULTIPLES — what businesses trade/transact at

- **EV/EBITDA (mature, developed markets):** broad market ~8–12×; defensive/consumer-staples 10–14×; industrials/distribution 6–9×; commodity/cyclical 4–7×; high-growth software 15–25×+. Use a **named 5–7 peer set**, not a market average.
- **EV/Revenue:** only meaningful pre-profit or for revenue-multiple sectors; 0.5–2× for distribution/retail, 3–10× for SaaS by growth.
- **Size / illiquidity discount:** private + sub-scale (<~$50M revenue) trades at a **discount to listed peers**, commonly **20–35%** off the public multiple (lower liquidity, key-person, customer concentration). **Never apply a category-leader multiple to a sub-scale target.**
- **Emerging-market / VN discount:** layered on top of size discount via country-risk premium in WACC (see G), and often a lower multiple for governance/disclosure.
- **Modeling rule:** value = metric × peer multiple × (1 − size/illiquidity discount). Cross-check against DCF; explain divergence >30%.

## B. CONTROL PREMIUM — what acquirers pay over standalone

- **Control premium over unaffected price:** typically **20–40%** (median often ~25–30%); higher in competitive auctions, lower in distressed/negotiated.
- **Precedent-transaction multiples already embed this premium** — keep them separate from trading comps; do not double-count.
- **Anti-overpay ceiling:** max justified price = standalone value + **PV of buyer-controllable synergy only**. Premium paid for synergy a rival could also capture is value transferred to the seller.
- **Modeling rule:** if implied premium > 40% and not backed by quantified controllable synergy, flag overpay.

## C. SYNERGY — realization, ramp, dis-synergy

- **Synergy is over-promised:** a large share of announced synergies are never fully realized; cost synergies are more reliable than revenue synergies (revenue synergies frequently disappoint).
- **Ramp:** synergies take **2–3 years** to reach run-rate, not day 1; model a ramp curve, then decay as competitive advantage erodes.
- **Dis-synergy is real:** integration friction, customer churn, talent attrition — **subtract** it. Net synergy = Σ(source × realization% × ramp) − dis-synergy.
- **Decompose by source:** cost (procurement, overhead, footprint), revenue (cross-sell, pricing, reach), financial (lower cost of capital, tax), each with its own realization%. (kb `synergy-typology-lifecycle-feldman-hernandez`.)
- **Modeling rule:** PV net synergy at acquirer WACC; only the controllable portion lifts the price ceiling.

## D. DEAL TERMS — risk-allocation benchmarks (private M&A)

From WilmerHale + Baker McKenzie GPMA deal-point studies (US/global private):
- **Indemnity cap:** commonly **10–25%** of price (range 15–50%); RWI deals trend lower caps.
- **Survival of general reps:** **~18 months** typical (12–24m); fundamental reps longer/indefinite.
- **Escrow / holdback:** **~7–10%** of price historically; declining as **R&W (W&I) insurance** displaces it.
- **R&W / W&I insurance premium:** **~2–4%** of coverage limit; retention/deductible ~0.5–1% of EV.
- **Basket / deductible:** tipping-basket or true deductible ~0.5–1% of price before indemnity claims.
- **Break fee:** **~3–4%** of equity value (public deals).
- **MAC/MAE clause, earn-out incidence:** earn-outs common in private/distressed and where valuation gap persists; bridge buyer/seller price views but create post-close disputes.
- **Modeling rule:** these are the negotiation envelope; a deal modeled with zero escrow/indemnity/insurance cost or no break-fee where applicable understates risk-allocation cost.

## E. DUE DILIGENCE → POST-DEAL PERFORMANCE

- **DD quality predicts outcomes:** weaker due diligence is empirically associated with **lower post-acquisition profitability, higher goodwill impairment, and poorer fair-value reporting** (Wangerin, JIE 2018). DD is a forecast of results, not a checkbox.
- **DD coverage (5 lenses):** financial, legal, tax/structure, commercial/market, **people/culture** — gaps in any flow into price or walk-away.
- **Modeling rule:** if DD is thin or not yet run on a real target, **cap the verdict at DEFER** (desk-only) — mirror Stage-0 #8 field-test logic.

## F. POST-MERGER INTEGRATION (PMI) — cost and failure base rates

- **Most deals disappoint:** a large majority (commonly cited **~70–75%**) of M&A fail to create the expected value; **value is won or lost in integration**, not at signing.
- **Integration cost:** plan **~6–10% of deal value** for one-time integration spend (PwC); under-budgeting this is a common error.
- **Integration starts at DD**, not at close; stand up an **IMO** (Integration Management Office: steering 2–4 + IMO 3–5 full-time + workstream teams), Day-1 plan, 100-day plan, synergy-capture tracking. (kb `ijrpr-ma-strategic-management-case`, `pwc-integration-strategies`, `mercer-people-risks-ma`.)
- **People risk:** talent attrition and culture clash are the top destroyers; treat people-spend (retention, comms) as capital, not cost.
- **Modeling rule:** include integration cost as an explicit line; model synergy net of it; flag if no IMO owner exists.

## G. COST OF CAPITAL — WACC inputs

- **Risk-free:** local 10y government yield (VN notably higher than US/Canada).
- **Equity risk premium (ERP):** developed ~4.5–6%; add **country-risk premium** for VN/EM (commonly +3–6%).
- **Size premium:** small/sub-scale +2–5% on Re.
- **After-tax cost of debt:** pre-tax rate × (1−t); VN corporate tax **20%**, Canada ~26–27% combined.
- **Resulting WACC:** developed mature ~8–10%; VN private/sub-scale frequently **13–18%+** once country + size premia stack. A "10% because round number" with no build = reject.
- **Modeling rule:** WACC = E/V·Re + D/V·Rd·(1−t) at target structure; benchmark the build, don't assert the rate.

## H. M&A SUCCESS / DETERMINANTS — base rates for the prior

- **Acquirer returns are often flat-to-negative** around announcement; **targets capture most of the gain** (premium paid). Event-study CAR evidence: target positive, acquirer ~0/negative on average.
- **What correlates with success:** strategic fit + disciplined price (no overpay) + strong DD + fast, well-run integration + retained key people. Diversifying/empire-building deals underperform.
- **Use as prior:** start any acquisition thesis from "most deals don't create value for the buyer" and require the specific reasons THIS one beats the base rate.

## I. DISTRESSED / TURNAROUND SPECIFICS

- **Going-concern vs liquidation:** value a distressed target on both; the floor is liquidation, the case is the turnaround.
- **Negative book equity ≠ zero value:** going-concern EV can exceed book when the franchise/cash-generation survives a deleveraging (e.g. clearing a callable secured loan releases equity value).
- **Recap mechanics:** converting insider/shareholder loans to equity at par lifts paid-in but the **negotiated pre-money** (not paid-in) sets dilution; new money clears the dangerous (callable, personally-secured) debt first.
- **Alignment levers:** personally-guaranteed debt (founder's pledged house) released at closing is the strongest alignment/retention lever — price it as such.
- **Modeling rule:** for distressed deals, separate liquidation floor, standalone going-concern, and post-deleveraging value; DSCR ≈ 0 in Y1 → minimal acquisition leverage.

---

## Quick anchor table

| Input | Anchor | Source |
|---|---|---|
| EV/EBITDA (mature) | 6–12× by sector | A |
| Sub-scale/private discount | 20–35% off listed | A |
| Control premium | 20–40% (med ~25–30%) | B |
| Synergy ramp | 2–3 yrs to run-rate | C |
| Indemnity cap | 10–25% price | D |
| Reps survival | ~18 months | D |
| Escrow | ~7–10% price | D |
| R&W insurance | ~2–4% of limit | D |
| Break fee | ~3–4% equity value | D |
| Integration cost | ~6–10% deal value | F |
| Deals failing to create value | ~70–75% | F/H |
| VN private WACC | ~13–18%+ | G |
| Distressed Y1 DSCR | ≈ 0 | I |
