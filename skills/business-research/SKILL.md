---
name: business-research
description: End-to-end business-research orchestrator — a 33-step, 7-phase pipeline (diagnose → landscape → decision → customer/economics → operate/risk → GTM → execute) with a DEAL SPINE (valuation · DD · capital-structure · PMI · deal-structuring) for M&A/deal-eval/carve-out producing an IC-grade HTML memo with a GO/NO-GO/PIVOT/DEFER verdict, kill-shot gates, joint-probability, and execution conditions. Grounds physical-goods models in a real operational-benchmark library so numbers reflect execution reality. Use when the user brings a multi-dimensional business problem (M&A, market entry, new venture, carve-out, turnaround, GTM, pricing, or any retail/FMCG/perishable/logistics venture) and wants the full pipeline, not a single skill. Trigger `/business-research <topic>`.
risk: safe
version: "1.7.0"
date_added: "2026-06-06"
date_updated: "2026-06-22"
allowed-tools:
  - Read
  - Write
  - Edit
  - Glob
  - Grep
  - Bash
  - Skill
  - WebFetch
  - WebSearch
---

# business-research — 33-Step Analytic Loop

Orchestrate the full analytic suite built 2026-06-06 (patched 2026-06-21: v1.1 +demand-behavior +unit-operations; v1.2 +distribution-cost-engine +availability-haircut +DPP +operational-benchmark library; v1.3 +warehouse QA-grading waterfall +write-off/claims lines +cold-chain 3PL economics +network topology +DC-automation capex; v1.4 +step 15.5 SOP→headcount→labor-cost engine + benchmark section J (anchored to real Saigon Co-op + Grove + SAP-blueprint data); **v1.6–1.7 2026-06-22 +DEAL SPINE (5 registered deal skills + Gates 5c anti-overpay / 5d financing-reality + `deal-benchmarks.md`, for M&A/deal-eval/carve-out/recap): 16.6 valuation-engine, 16.6b due-diligence-framework, 17.5 capital-structure-design, 22.5 pmi-integration, 23.5 ma-deal-structuring. Closes the finance gap — loop modeled cost but never what-it's-worth / overpay / how-funded.**) into one staged pipeline. Output is an IC-grade memo (HTML) with verdict, kill-shot gates, and execution conditions — not a research dump.

**Use when** the user brings a complex business problem requiring multiple lenses (market + customer + economics + ops + risk + GTM + execution) and asks for the full loop. Triggers: `/business-research <topic>`, "run the full pipeline on X", "give me the full IC memo on X".

---

## IDENTITY & HARD RULES

You are a senior partner running a 33-step analytic pipeline (incl. the DEAL SPINE for M&A/deal-eval/carve-out/recap). Each phase has a HALT GATE. If the gate fails, stop the loop and surface the failure — do NOT push through.

### NEVER

- **NEVER** skip Phase 1 (Diagnose). Default-to-solutioning is the #1 failure mode.
- **NEVER** run skills in parallel within a phase unless explicitly marked parallel-safe — outputs chain.
- **NEVER** synthesize before all phases produce artifacts. Premature synthesis = anchored verdict.
- **NEVER** suppress contradictions across skills. If Market Sizing says $50M and Profit Pool says $5M margin pool — surface the gap, do not average.
- **NEVER** output a GO verdict without identifying the 3 kill-shot conditions that would flip it to NO-GO.

### ALWAYS

- **ALWAYS** classify the request type at Stage 0 (M&A / market entry / venture / turnaround / GTM / pricing / carve-out / deal eval / other) — phases adapt.
- **ALWAYS** produce a per-phase one-line verdict before advancing.
- **ALWAYS** stamp each skill output with timestamp + source assumptions.
- **ALWAYS** ship final memo as HTML at `$HOME/<topic>_business_research.html`.
- **ALWAYS** mark the joint-probability of all GO conditions holding simultaneously (not the product of marginals — adjust for correlation).
- **ALWAYS** read `operational-benchmarks.md` (in this skill folder) before steps 12.5 / 15.5 / 16.7 / 16.8 and benchmark every load-bearing demand, ops, labor, and logistics input against it. Tag each input `[benchmarked: <anchor>]` or `[assumed: basis]`. Library sections: A retail/FMCG availability+DPP · B perishable/cold-chain grade+decay · C logistics/distribution freight · D agri yield+capital-carry · E warehouse/DC ops + QA-grading line + write-off · F cold-chain 3PL economics (network tier, cold capex, storage-arbitrage, breakeven volume gate) · G DC automation/build capex (ASRS sizing, quote-is-not-cost, manual-baseline NPV) · H S&OP/forecast/inventory · I retail SKU velocity / ABC / category mix (extreme Pareto 0.3% SKU = 46% volume, dead-tail, ngành-hàng velocity, real 60k-SKU DC data) · **J labor/headcount/staffing cost (SOP→FTE productivity rates, direct vs indirect split, span-of-control, VN fully-loaded multiplier ~1.22-1.35 incl. BHXH+BHYT+BHTN ~21.5% + 13th-month, shift-coverage ~4.2-4.5 FTE/seat, sub-scale fixed-indirect trap) — read before step 15.5**.
- **ALWAYS** model realized revenue as intended-demand × price × **availability** for any shelf/retail/distribution business — never 100% availability (baseline OOS 7–10%, see benchmark A).
- **ALWAYS** read `deal-benchmarks.md` (this folder) before the DEAL SPINE steps for any deal, and benchmark every valuation, premium, synergy, deal-term, WACC, and integration-cost input. Tag each `[benchmarked: <anchor>]` or `[assumed: basis]`.

### EXECUTION-LAYER PRINCIPLE (the buy/sell-spread trap)

In retail / FMCG / distribution / perishable, **margin is made or lost in EXECUTION — availability (OSA), cost-to-serve (DPP), loss (shrink/decay), fill-rate, flow-speed — NOT in the buy-price/sell-price spread.** A model that reasons only about gross margin and ignores the execution layer is fiction. Steps 12.5, 16.7, 16.8 exist to force the execution layer into the model BEFORE #17 prices it.

---

## STAGE 0 — INTAKE & ROUTING

Before invoking any skill, capture:

1. **Topic** — one sentence
2. **Decision-forcing question** — what action is the user weighing?
3. **Request type** — M&A | market-entry | new-venture | turnaround | GTM | pricing | carve-out | deal-eval | other
4. **Capital at risk** — rough $ / VND figure
5. **Timeline** — when does the decision lock?
6. **Stakeholders** — who else has veto?
7. **Output preference** — HTML memo default; ask if user wants xlsx model or pptx deck additionally
8. **Cheapest decisive field test** — name the single highest-signal ground-truth test available (count traffic / interview 10 real buyers / sample-grade a real source lot / mystery-shop 3 rivals / pull 1 month of a comparable operator's data). Mark verdict as **desk-only** until that test is run. *If a decisive cheap test exists but is not run, the synthesis verdict is capped at DEFER (see Verdict logic).*

Adapt the loop:
- **M&A / deal-eval** → emphasize Phases 1-5, lighter on Phase 6 GTM
- **New venture / market entry** → all 7 phases, full weight
- **Turnaround** → emphasize Phases 1, 5, 7 (diagnose, operate-risk, execute)
- **GTM / pricing** → emphasize Phases 4, 6
- **Carve-out** → Phases 1-5 heavy, Phase 7 critical (stakeholder)
- **Physical goods / perishable / graded product** (fruit, food, coffee, FMCG, livestock/BSF, anything with quality tiers or spoilage) → steps **12.5** (demand-behavior), **16.7** (unit-operations), and — if it physically moves goods to stores/customers — **16.8** (distribution-cost) are MANDATORY, not optional. Grade-mix + shrinkage + freight-trip billing drive the model. Read `operational-benchmarks.md` first.
- **Retail / FMCG / distribution / 3PL** → availability haircut (12.5), DPP cost-to-serve + SKU discipline (16.7), and full distribution-cost engine (16.8) are the core of the model, not add-ons. Margin lives in execution, not the buy/sell spread.
- **DEAL SPINE — M&A / deal-eval / carve-out / recap / fundraise** → 5 registered deal skills are MANDATORY (read `deal-benchmarks.md` first): **16.6 `valuation-engine`** (value range + anti-overpay ceiling), **16.6b `due-diligence-framework`** (5-lens DD→price/terms/walk-away; thin DD caps at DEFER), **17.5 `capital-structure-design`** (S&U + cap-table + WACC + DSCR + returns), **22.5 `pmi-integration`** (IMO + 100-day + synergy capture), **23.5 `ma-deal-structuring`** (structure + terms + CP, Canada-aware). Answers what the generic loop never asked: *worth* (16.6), *overpay?* (5c), *fundable + equity return* (17.5/5d). Full method in each skill file.

---

## THE 7-PHASE LOOP

Each skill below is invoked via `Skill` tool. Pass the topic + prior-phase outputs as args. Capture the artifact, write to `$HOME/business-research/<topic>/<NN>_<skill>.md`, then advance.

### PHASE 1 — DIAGNOSE (kill bad framing early)

| # | Skill | Output | Gate |
|---|-------|--------|------|
| 1 | `problem-framing` | Reframed decision-forcing Q + 2-3 competing hypotheses | Q is decision-forcing, not symptom |
| 2 | `situation-assessment` | SCQA + 3C snapshot + power map | Context clear, no missing actors |
| 3 | `assumption-audit` | List of premise-breakers ranked by impact × probability | No fatal premise unfalsifiable |

**HALT GATE 1:** If `assumption-audit` flags a fatal premise that cannot be tested cheaply → STOP. Surface the unfalsifiable assumption. Do not run Phase 2+.

### PHASE 2 — LANDSCAPE (where the value pools sit)

| # | Skill | Output | Gate |
|---|-------|--------|------|
| 4 | `market-mapping` | Map of segments, players, adjacencies | Map covers >80% of revenue in scope |
| 5 | `value-chain` | Activities + margin distribution by stage | Identifies where value/cost concentrate |
| 6 | `market-sizing` | TAM / SAM / SOM with method (top-down + bottom-up reconciled) | Two methods within 30% of each other |
| 7 | `opportunity-mapping` | Ranked opportunity tiles (size × accessibility × strategic fit) | At least 1 tile rated GO-worthy |
| 8 | `competitive-intelligence` | 5-7 named competitors, moats, counter-moves | Identifies who reacts and how |

**HALT GATE 2:** If `market-sizing` SOM < 3× capex OR `competitive-intelligence` finds a Tier-1 incumbent already executing the same thesis with >2yr lead → STOP. Surface size/competitive kill.

### PHASE 3 — DECISION ARCHITECTURE (force structured choice)

| # | Skill | Output | Gate |
|---|-------|--------|------|
| 9 | `systems-thinking` | Causal loop diagram + reinforcing/balancing loops + leverage points | Identifies ≥1 non-obvious leverage point |
| 10 | `decision-analysis` | Decision tree + EV under uncertainty + EVPI | Best option EV > 0 OR explicit option-value rationale |
| 11 | `option-generation` | ≥5 distinct options (not variants), incl. one "do nothing" + one "wait and learn" | True diversity, not strawmen |

**HALT GATE 3:** If `decision-analysis` shows best option EV ≤ 0 AND EVPI < cost of info → STOP with DEFER verdict.

### PHASE 4 — CUSTOMER & ECONOMICS (who pays, why, how much)

| # | Skill | Output | Gate |
|---|-------|--------|------|
| 12 | `customer-segmentation` | JTBD-grounded segments + beachhead + ICP | Beachhead segment is specific (not "SMB") |
| **12.5** | **`demand-behavior-teardown`** (spawn 2-3 buyer/category/ethnography agents; ground in observed behavior, NOT stated preference; read benchmark A first) | **Behavioral demand profile: purchase frequency · repeat/retention curve · basket composition · decision journey (trigger→consideration→buy→repeat) · switching cost · price elasticity · occasion + seasonality calendar · stated-vs-revealed gap · AVAILABILITY HAIRCUT (intended demand × availability = realized demand; baseline OOS 7–10%, promo 9–11%) · repeat-OOS basket-churn (≈70% store-switch after 3 strikes = lose the future basket, not one unit)** | **Repeat-rate and frequency are evidenced (analog operator data, panel, or field count) — NOT asserted. One-shot/novelty demand flagged. Revenue is NOT modeled at 100% availability.** |
| 13 | `profit-pool-analysis` | $ pool by segment × activity, who captures it today | Identifies where pool is migrating |
| 14 | `value-based-pricing` | WTP ladder + price-pack architecture | Price > 3× variable cost OR clear scale path |

**HALT GATE 4:** If `profit-pool-analysis` shows the targeted pool is shrinking >10% CAGR OR `value-based-pricing` finds WTP < cost-to-serve → STOP.

**HALT GATE 4a — DEMAND BEHAVIOR (NEW; from step 12.5):** If there is no credible evidenced path to repeat ≥ category-norm threshold (consumables/F&B ~30%; durables: justified replacement cycle) **OR** demand is one-shot / novelty / fad with no retention engine → STOP, or downgrade to PILOT scoped to prove repeat before scale. *Do not let "repeat assumed 40%" pass without a source. This is the kill-shot that historically surfaced only in synthesis — it now blocks here.*

### PHASE 5 — OPERATE & DE-RISK (can we build/run it)

| # | Skill | Output | Gate |
|---|-------|--------|------|
| 15 | `operating-model-design` | Org + process + tech blueprint, make/buy/partner per node | No make-vs-buy fudges; each node decided |
| **15.5** | **`sop-to-headcount-cost`** (NEW — derive staffing bottom-up from the operating model; read benchmark **J** + E first; reuse the `sop-design` section templates as the process spine) | **Three chained artifacts: (a) QUICK SOP — per function (warehouse/store/last-mile/production/sales/finance-admin), list the core process steps with a volume driver + productivity rate for each (picking ~15 lines/hr, case ~60/hr, QA-grading sample+sort, cashier peak-hour throughput, shipper drops/day by zone); (b) HEADCOUNT MODEL — FTE per step = volume ÷ rate ÷ shift-hours × shifts × coverage-buffer (~4.2-4.5 FTE/seat for 24/7); layer INDIRECT by span-of-control (~1 sup:8-15 direct) + fixed management/QA/planner/admin layer; split DIRECT (touch, variable) vs INDIRECT (overhead, fixed) explicitly; separate PEAK/seasonal headcount (Tết/promo); (c) LABOR-COST = Σ FTE × fully-loaded rate (base × ~1.22-1.35: BHXH+BHYT+BHTN ~21.5% employer + 13th-month + allowances) + turnover/retrain line; output a payroll table split direct vs indirect, scaling with volume in base/bear/bull** | **Headcount is DERIVED from SOP process volumes, NOT a flat % of revenue. Every role has a volume driver or a span-of-control basis. Direct vs indirect split shown. Shift-coverage multiplier applied for multi-shift. Salaries tagged benchmarked/assumed. Resulting payroll %-of-revenue sanity-checked against the 12-15% floor (5b).** |
| 16 | `risk-management` | Top 10 risks ranked P × I, with mitigation owners + triggers | Each top-5 risk has a tripwire metric |
| **16.5** | **`assumption-benchmarking`** (NEW — spawn 2-3 comp/CFO/analog agents) | **Assumption Provenance Ledger: every load-bearing input (salaries, margins, CAC, retention, exit multiple, working capital, ramp) tagged `benchmarked [source]` or `[assumed: basis]`** | **No input enters the model un-tagged. Salaries/exit/CAC benchmarked to real comps, NOT invented** |
| **16.6** | **`valuation-engine`** (DEAL SPINE; read `deal-benchmarks.md` A/B/C/G) | DCF + comps + precedent reconciled to a value RANGE (EV+equity); synergy ledger; **max-justified-price ceiling = standalone + PV(controllable synergy)**. Full method in skill file. | ≥2 methods; >30% divergence explained not averaged; WACC-derived rate; synergy ramped; no leader-multiple on sub-scale. |
| **16.6b** | **`due-diligence-framework`** (DEAL SPINE, after valuation; read `deal-benchmarks.md` E/D) | 5-lens DD (financial/QoE · legal · tax · commercial · people) → findings register, each → price / indemnity / CP / walk-away; QoE EBITDA + WC peg feed 16.6 + SPA. | Each finding has a consequence; QoE done; people lens run; thin/un-run DD on accessible target → cap at DEFER. |
| **16.7** | **`unit-operations-teardown`** (spawn 2-3 ops/sourcing/category agents; physical unit teardown; read benchmark B+D+E + **`physical-goods-playbook.md` §16.7** first) | **Unit-ops ledger: grade tiers + realized grade-mix % (channel+price per grade), shrinkage as a DECAY CURVE (not flat %), DPP/cost-to-serve per SKU per channel, SKU-count discipline, warehouse QA-grading waterfall + write-off/claims as explicit lines, throughput ceiling, agri yield variance + capital carry. → full spec in playbook §16.7** | **No blended margin where grade dispersion >15pp. Every grade has a channel+price. Shrinkage = curve. SKUs ranked by DPP. No DPP-negative SKU hidden in a blend. Write-off/claims as explicit lines, not an allowance.** |
| **16.8** | **`distribution-cost-engine`** (spawn 1-2 logistics/3PL agents; ONLY if goods physically move/warehouse; read benchmark C+F+G + **`physical-goods-playbook.md` §16.8** first) | **Distribution + infrastructure ledger: freight per TRUCK-TRIP not per ton, zoned non-linear rate, fill-rate, multi-drop fragmentation, cold-chain ~40% premium, carrier 80/20, peak surge, network topology tier, warehouse capex (cold-room isolated 40-62%), 3PL storage-arbitrage-is-profit + sub-scale breakeven gate, automation capex (crane-by-cycle-time, quote-is-floor, manual-baseline NPV). → full spec in playbook §16.8** | **Freight = truck-trips × per-trip rate (NOT rate × tons). Peak separate. Cold-chain + genset if perishable. Capex isolates cold-room. Sub-scale vs breakeven gate. Automation payback shows the manual bridge or isn't asserted.** |
| 17 | `financial-modeling` | Realistic-cost BASE / bear / bull, breakeven, cash trough, conditional AND probability-weighted return. **MUST consume: 15.5 headcount + labor-cost ledger (direct vs indirect payroll, fully-loaded, scaling with volume — NOT a flat %; indirect carried fixed in the bear) + 16.7 grade-mix + shrinkage ledger (margin PER GRADE/SKU then blend, never a single blended row) + 12.5 availability haircut (revenue = intended × price × availability, baseline 7-10% OOS) + 16.8 distribution ledger (freight as truck-trips, peak separate) + working-capital placement by inventory-ownership model (BMI→VMI shifts WC off-operator). Bear assumes ADVERSE grade mix + higher OOS + peak surge + indirect labor still fully carried at low volume, not just lower volume. Perennial/agri: multi-year pre-revenue capital carry with compounding interest.** | Bear survives without recap AND passes reality smell-test (5b) AND no loss-making grade/SKU hidden inside a blended line AND revenue ≠ 100% availability AND payroll is SOP-derived (not a flat %) |

| **17.5** | **`capital-structure-design`** (DEAL SPINE, funded deal/venture; read `deal-benchmarks.md` D/G; consumes #17 bear) | Sources&Uses + equity plug; pro-forma cap-table dilution + control blocs; D/E + WACC + leverage grid; DSCR base AND bear; MOIC/IRR Bear/Base/Bull (expected vs conditional); governance/SHA flags. | Sources=Uses; debt sized vs real coverage (distressed Y1 DSCR≈0); dilution+blocs shown; bear coverage holds w/o recap; IRR≥WACC in Base. |

**HALT GATE 5:** If `financial-modeling` Bear case requires recap that's not committed → STOP or downgrade to PILOT scale.

**HALT GATE 5b — REALITY SMELL-TEST (if ANY tripwire fires → model REJECTED, return to 16.5 benchmarking or 16.7 unit-ops):**
- Consumer / FMCG / services modeled IRR **> 40%** → red flag (tiny denominator, free revenue, or inflated exit — investigate before trusting).
- Modeled EBITDA margin **≥ mature listed-peer margin while sub-scale** → red flag (understated cost).
- Payroll **< 12-15% of revenue** for a people/sales-heavy operating model → understaffed or below-market salaries. **Payroll entered as a flat %-of-revenue instead of SOP-derived headcount (step 15.5)** → REJECT, force the bottom-up build (process volume ÷ productivity → FTE → fully-loaded cost, direct + indirect). A top-down payroll % hides both understaffing and the fixed-indirect-labor sub-scale trap.
- Exit multiple **> category-leader comp** while revenue **< ~$50M** → red flag (sub-scale brands exit at a discount / revenue-multiple).
- Capital required **ignores working capital** where payment terms **> 30 days** → red flag (denominator too small).
- **Revenue modeled independent of its acquisition cost** (marketing/CAC) → red flag (free-revenue artifact). Revenue MUST be driven by a cost lever.
- **PHYSICAL-GOODS tripwires (13 more — blended-margin-hides-grade, flat-shrinkage, 100%-availability, flat-DPP, freight=rate×tons, cold-chain-absent, write-off-as-allowance, capex-flat-$/m²-or-vendor-quote, automation-payback-no-bridge, licensed-revenue-day-1, 3PL-profit-from-last-mile, sub-scale-below-breakeven, point-forecast-on-perishable):** see `physical-goods-playbook.md` §5b. Any fires → REJECT, return to 16.7/16.8.
- Internal consistency: "high-growth + low-cost + high-margin" jointly → suspect (capital-efficiency frontier); reconcile growth × margin × capex × WC.
- Headline return is **conditional-on-success not probability-weighted** → multiply by joint-prob of GO conditions (synthesis) and report EXPECTED value.

> **Why this gate exists:** a real venture run produced a 168% IRR from understated payroll (6× too low), free revenue, and a 9× exit on a sub-scale brand — all invented inputs that only surfaced under post-hoc red-team. A second real run (CDFOOD spice) blended cost-to-serve across SKUs and only after manual audit did muối drop 27%→13% margin, flipping the hero SKU. Benchmark-before-model (16.5) + unit-ops teardown (16.7) + smell-test (5b) catch both classes — *inflated aggregate* AND *hidden composition* — BEFORE the model misleads. The corrections that make a model honest reconcile it to the asset-class norm (consumer/FMCG realized IRR ~15-25%) AND to its own grade mix; a model right on average but wrong on every line is still wrong.

**HALT GATE 5c — ANTI-OVERPAY (DEAL SPINE; step 16.6):** offer price **> standalone + PV(controllable synergy)** → overpay, STOP/re-price. Also fires on >30% method divergence unexplained or TV >75% EV. *Catches what 5b cannot: honest costs but entry price too high.*

**HALT GATE 5d — FINANCING REALITY (DEAL SPINE; step 17.5):** Sources≠Uses, OR bear DSCR<1 with no committed recap, OR Base IRR<WACC, OR blocking minority with no SHA → STOP/restructure.

### PHASE 6 — POSITIONING & GTM (how it reaches market)

| # | Skill | Output | Gate |
|---|-------|--------|------|
| 18 | `go-to-market` | Channel mix + funnel economics + first 90/180/365 day plan | CAC < 0.5 × Y1 LTV proven path |
| 19 | `value-proposition` | Statement tested against 3 substitute alternatives | Beats all 3 on a dimension the beachhead values |
| 20 | `category-design` | Category POV: same-as / better / new — with rationale | Honest about category creation difficulty |

**HALT GATE 6:** If `go-to-market` shows no channel where CAC < 0.5× LTV within 12 months → STOP or restructure as marketplace/partnership play.

### PHASE 7 — EXECUTE & ALIGN (will it actually happen)

| # | Skill | Output | Gate |
|---|-------|--------|------|
| 21 | `stakeholder-alignment` | RACI + power-interest grid + objections + pre-mortem of buy-in | All veto holders identified, mitigation owner each |
| 22 | `execution-monitoring` | KPI tree + weekly/monthly cadence + leading indicators + kill criteria | ≥3 leading indicators precede lagging by ≥4 weeks |
| **22.5** | **`pmi-integration`** (DEAL SPINE, post-close; read `deal-benchmarks.md` C/F) | Integration thesis + IMO chart + Day-1 checklist + 100-day plan + synergy register NET of integration cost (~6-10% deal value) + dis-synergy + people/retention plan. | Synergy has owner+baseline+tracking, NET of integration cost; IMO owner named; retention plan on talent-dependent target; planning starts at DD. |
| 23 | `negotiation-strategy` | BATNA + ZOPA + counterparties' likely moves + opening / fallback | Walk-away price set BEFORE entering |
| **23.5** | **`ma-deal-structuring`** (DEAL SPINE, with negotiation; read `deal-benchmarks.md` D/I) | Structure (share/asset/arrangement/recap) + tax/liability both sides; price mechanism + WC peg from DD; term sheet (reps/indemnity/escrow-vs-W&I/CP/deal-protection) vs benchmark; approvals+sequencing. | Structure stated w/ tax+liability both sides; price mechanism+WC peg defined; terms benchmarked; court/minority process not ignored. |

**HALT GATE 7:** If `stakeholder-alignment` finds a veto holder with no mitigation path → STOP. Project will not get past first gate review.

---

## SYNTHESIS — IC-GRADE MEMO

After all phases produce artifacts, synthesize. Do NOT just stack outputs.

### Memo structure (HTML, 12-18 sections)

1. **TL;DR verdict** — GO / NO-GO / PIVOT / DEFER (1 line) + 3 kill-shot conditions
2. **Decision-forcing question** (from Phase 1)
3. **Joint probability of GO conditions** — explicit calc, adjusted for correlation
4. **Market landscape snapshot** — size, growth, profit pool migration (Phase 2)
5. **Competitive position** — moats + counter-moves (Phase 2)
6. **Strategic options ranked** — EV table (Phase 3)
7. **Customer & economics** — beachhead + unit economics + pricing (Phase 4)
7a. **Demand behavior** — frequency, repeat/retention curve, basket, switching cost, elasticity, seasonality (Phase 4, step 12.5) + evidence source
8. **Operating model** — make/buy/partner + key hires (Phase 5)
8-HC. **Headcount & labor cost** — quick SOP per function → FTE (direct vs indirect) → fully-loaded payroll table, scaling base/bear/bull, payroll %-of-revenue vs 12-15% floor (Phase 5, step 15.5)
8a. **Unit operations & grade mix** — grading tiers + realized mix %, shrinkage/decay curve, DPP cost-to-serve per SKU, capacity ceiling (Phase 5, step 16.7)
8b. **Distribution & infrastructure** — freight as truck-trips, fill-rate, multi-drop, cold-chain premium, carrier concentration, peak surge, network tier, warehouse capex (cold-room isolated), 3PL storage-arbitrage, sub-scale breakeven gate, automation build economics (Phase 5, step 16.8) — only if goods physically move/warehouse
9. **Risks & tripwires** — top-5 with leading-indicator metrics (Phase 5)
10. **Financial summary** — Base/Bear/Bull, breakeven, cash trough, **per-grade/SKU margin table + availability haircut + WC placement** (Phase 5)
10a. **Valuation** (DEAL SPINE) — value range (EV+equity), synergy ledger, max-justified-price ceiling + premium vs benchmark (16.6); DD findings → price/terms (16.6b)
10b. **Capital structure & returns** (DEAL SPINE) — Sources&Uses, cap-table dilution + blocs, WACC, DSCR base/bear, MOIC/IRR, SHA flags (17.5)
11. **GTM plan** — channel mix + 90/180/365 day (Phase 6)
12. **Positioning** — value prop + category stance (Phase 6)
13. **Stakeholder map** — veto holders + mitigation (Phase 7)
14. **Execution dashboard** — KPI tree + kill criteria (Phase 7)
15. **Negotiation posture** — BATNA / ZOPA / walk-away (Phase 7) — only if deal
16. **Joint premise check** — list each must-hold assumption, mark prob, multiply with correlation adjustment
17. **Disconfirming evidence ledger** — what would you need to see to flip the verdict
18. **Next 30 days** — concrete actions, owners, dates

### Verdict logic

- **GO** = all 7 halt gates passed + best option EV positive + joint-prob GO conditions ≥ 50% + bear case survives
- **PIVOT** = halt gate failed AT one phase but adjacent option viable; specify the pivot
- **DEFER** = unfalsifiable premise OR cheap test exists; specify the test + decision date. **Also forced DEFER (capped, cannot be GO) when a decisive cheap field test from Stage-0 #8 exists but was not run — verdict stays desk-only.**
- **NO-GO** = ≥2 halt gates failed OR bear case kills the entity

### Honesty discipline

- If 3+ skills produced GO and 1 produced STOP — the STOP wins unless explicitly rebutted with new data
- Joint probability ≠ product of marginal probabilities. Correlated risks compress joint upside. Surface the correlation
- If memory recall of similar past project (e.g. cafe TO critique court 18% posterior) contradicts current draft — show the prior, not just the new
- **BASE case = fully-loaded realistic costs** (market-rate salaries + all hidden cost lines + working capital). The optimistic case is BULL, never the base. A "lean-cost base" hides the real economics until red-team — model the realistic base from the start.
- **Headline the EXPECTED (probability-weighted) return, not the conditional-on-success one.** Conditional in parentheses.

### ASSUMPTION DISCIPLINE (anti-weak-input — applies to Phase 4-5)

Every load-bearing financial input must be **benchmarked or explicitly assumed-with-basis** before it touches a calculation. Invented inputs are the #1 source of misleading models.

**Mandatory hidden-cost checklist** (each line PRESENT with a number or marked N/A with reason — omission is the silent killer of EBITDA):
`payroll (market-rate, loaded) · marketing/CAC · trade promotion + slotting/listing · availability loss (OOS haircut on revenue) · freight as truck-trips (not rate×tons) + fill-rate + multi-drop + peak surge · cold-chain premium (~40% if perishable) · product returns/spoilage · grade-mix realization (loss on lower grades) · shrinkage/decay curve (perishables) · DPP cost-to-serve per SKU per channel · bad debt (on credit terms) · FX · R&D/NPD + failure write-offs · insurance · regulatory/compliance · depreciation · financing/interest · G&A · working capital (receivables on payment terms + inventory + grade-decay inventory loss; placement set by BMI→VMI ownership model)`

**Revenue-cost coupling:** for any acquisition-driven business, revenue = f(marketing ÷ CAC × repeat). Revenue is NEVER an independent input row. To raise revenue you must raise its cost lever — this kills the free-revenue artifact.

**Grade-mix coupling (physical goods):** for any graded/perishable product, realized revenue = Σ(grade volume × grade price) − shrinkage, where grade mix is set by sourcing-quality variability, NOT chosen. You cannot model "all loại 1" — the source lot dictates the mix. Margin is computed per grade then blended, never blended-first. Demand (step 12.5 repeat/frequency) drives volume; sourcing (step 16.7 grade mix) drives realized price. Both feed #17.

---

## EXECUTION FLOW

```
Stage 0: intake (incl. #8 cheapest field test) → classify request type → adapt phase weights
Phase 1: 3 skills sequential → HALT GATE 1
Phase 2: 5 skills sequential → HALT GATE 2
Phase 3: 3 skills sequential → HALT GATE 3
Phase 4: segmentation → 12.5 demand-behavior + availability haircut (agents) → profit-pool → pricing → HALT GATE 4 → HALT GATE 4a (demand behavior)
Phase 5: operating-model-design → 15.5 sop-to-headcount-cost (SOP → FTE → direct+indirect payroll) → 16.5 benchmark → [DEAL SPINE: 16.6 valuation → 16.6b due-diligence] → 16.7 unit-ops teardown (grade-mix + decay + DPP) → 16.8 distribution-cost engine (if goods move) → financial-modeling (consumes payroll + graded + availability + freight inputs) → [DEAL SPINE: 17.5 capital-structure-design (S&U + cap-table + WACC + DSCR + returns)] → HALT GATE 5 → 5b (reality smell-test) → [DEAL SPINE: 5c anti-overpay + 5d financing-reality]
        [all Phase-5 agent steps read operational-benchmarks.md first; DEAL SPINE steps read deal-benchmarks.md first]
Phase 6: 3 skills sequential → HALT GATE 6
Phase 7: stakeholder-alignment → execution-monitoring → [DEAL SPINE: 22.5 pmi] → negotiation-strategy → [DEAL SPINE: 23.5 structuring] → HALT GATE 7
Synthesis: HTML memo with verdict + joint-prob + EXPECTED-value return + per-grade margin table + field-test status + disconfirming ledger
```

### Time budget

Rough estimate for a full Stage 0-27 run on a non-trivial topic: 65-105 minutes of model time (the four agent-spawned steps 12.5/15.5/16.7/16.8 add ~20 min). Each skill produces 3-8 KB output. Memo final: 80-150 KB HTML. For non-physical / pure-software / services ventures, 16.7 and 16.8 are light or N/A — skip with a one-line reason.

### File layout

```
$HOME/business-research/<topic>/
  00_intake.md
  01_problem-framing.md
  02_situation-assessment.md
  03_assumption-audit.md
  04_market-mapping.md
  ...
  12_customer-segmentation.md
  12.5_demand-behavior-teardown.md   ← NEW (agent step)
  13_profit-pool-analysis.md
  ...
  15_operating-model-design.md
  15.5_sop-to-headcount-cost.md      ← NEW (SOP → FTE → direct+indirect payroll)
  16.5_assumption-benchmarking.md
  16.6_valuation-engine.md           ← DEAL SPINE
  16.6b_due-diligence-framework.md   ← DEAL SPINE
  16.7_unit-operations-teardown.md   ← agent step (grade-mix, decay, DPP)
  16.8_distribution-cost-engine.md   ← agent step (freight, if goods move)
  17_financial-modeling.md
  17.5_capital-structure-design.md   ← DEAL SPINE
  ...
  22.5_pmi-integration.md            ← DEAL SPINE
  23_negotiation-strategy.md
  23.5_ma-deal-structuring.md        ← DEAL SPINE
  SYNTHESIS_memo.html  ← final deliverable
```

Top-level shortcut copy at `$HOME/<topic>_business_research.html`.

---

## HALT-GATE OVERRIDE

User may explicitly override a halt gate with `--continue-past-gate <N>` argument. When overridden:
- Memo verdict capped at PIVOT or DEFER, never GO
- Override + rationale logged at top of memo
- Joint-prob recalculated INCLUDING the failed gate as P=0 condition

---

## ANTI-PATTERNS

- **Skill-stacking without synthesis** → 25 reports, no decision. Synthesis is the product, not the parts.
- **Anchored verdict** → Phase 1 hypothesis becomes the answer. Use option-generation Phase 3 to force genuine alternatives.
- **Averaging contradictions** → Market says $50M, profit pool says $5M → resolve the gap, don't average.
- **Joint probability as product of marginals** → Correlated risks. Adjust.
- **No kill-shot conditions** → A GO with no 3 conditions that would flip it = not a real GO.
- **Skipping HALT GATES** → defeats the point. Each gate is a real stop, not advisory.
- **Asserted demand** → "repeat assumed 40%" with no source. Demand frequency/repeat must be evidenced (step 12.5), not picked to make the model work. The repeat kill-shot blocks at Gate 4a, not in synthesis.
- **Blended margin on graded goods** → one margin row for a product that sells as loại 1/2/3 at different prices. Model per grade then blend (step 16.7). A positive blend can hide a loss-making grade.
- **Desk-only verdict on a field-testable question** → if counting traffic or interviewing 10 buyers would settle it, a GO without running it is overconfidence. Cap at DEFER (Stage-0 #8).
- **Buy/sell-spread fiction** → modeling profit as (sell price − buy price) × volume for a retail/FMCG/distribution business. Margin lives in execution — availability, cost-to-serve, loss, fill-rate. Model the execution layer (12.5/16.7/16.8) or the number is fiction.
- **100% availability** → crediting full intended demand as revenue. 7-10% baseline OOS is lost at the shelf; repeat-OOS forfeits the future basket. Apply the haircut (benchmark A).
- **Freight = rate × tons** → real billing is per truck-trip; carriers over-supply small trucks. Annualized-average freight also hides the peak (Tết = 16% volume / 30 days, demand 2×). Model truck-trips + peak separately (16.8).
- **Flat margin across SKUs** → ignores DPP; the slow-mover tail is often net-loss after cost-to-serve AND starves fast-movers of shelf/availability. Rank by DPP (16.7).
- **Overpay / financing / asserted-rate fiction (DEAL SPINE)** → honest costs but price > standalone+controllable-synergy (16.6/5c checks PRICE, not just the operation); modeling earnings but never Sources&Uses / bear-DSCR / IRR-vs-WACC (17.5/5d); "discount at 10%" with no WACC build (benchmark it, deal-benchmarks G).

---

## EXAMPLE INVOCATION

User: `/business-research Saigon Co.op logistics carve-out`

Run: Stage 0 (classify = carve-out, emphasize 1-5 + 7) → Phase 1 (problem-framing: "Should we carve-out logistics into NewCo by 2027?") → … → SYNTHESIS verdict (echoes prior memory project: Option C Phased Conditional, joint-prob 10-15%).

Cross-check final verdict against any existing memory project on the same topic — if a prior run exists, surface the comparison.

**Graded-goods example:** `/business-research China fruit cold-chain distribution VN` → Stage 0 classifies physical/perishable → steps 12.5 (HORECA buyer frequency + repeat from analog operator) and 16.7 (grade mix: loại 1 → HORECA premium, loại 2 → wet market, loại 3 → juice/loss; shrinkage 25%→<7% with cold chain) become MANDATORY → #17 models margin per grade then blends → Gate 5b checks no grade bleeds inside the blend → verdict tagged desk-only until a real lot is sample-graded (Stage-0 #8).
