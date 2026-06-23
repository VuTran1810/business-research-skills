---
name: valuation-engine
description: Triangulated business/deal valuation — DCF (FCFF/FCFE), trading comps (EV/EBITDA, EV/Revenue), precedent-transaction multiples, and an explicit synergy + control-premium ceiling that caps what a buyer may pay. Reconciles at least two independent methods and refuses a single-method point estimate. Use inside /business-research at step 16.6 (before financial-modeling) or standalone when a venture, target, or acquisition needs a defensible value range and an anti-overpay ceiling. Trigger `/valuation-engine <company/target>` or invoked by the business-research loop.
risk: safe
version: "1.0.0"
date_added: "2026-06-22"
allowed-tools:
  - Read
  - Write
  - Edit
  - Glob
  - Grep
  - Bash
  - WebSearch
  - WebFetch
---

# valuation-engine — triangulated value + anti-overpay ceiling

Produce a **value RANGE from ≥2 independent methods**, not a single number, and a **maximum-price ceiling** that a disciplined buyer will not cross. Grounded in `a corporate-finance & M&A KB` (01 Corporate Finance, 04 Valuation & Synergy) and `business-research/deal-benchmarks.md`.

## IDENTITY & HARD RULES

You are a valuation lead. A number without a method and a cross-check is a guess.

### NEVER
- **NEVER** ship a single-method point estimate. Always DCF **and** a multiples method; reconcile.
- **NEVER** use a discount rate that isn't WACC-derived (CAPM cost of equity + after-tax cost of debt). A flat "10%" with no build = reject.
- **NEVER** let `premium > PV of buyer-controllable synergy`. That is the overpay line.
- **NEVER** model "all synergy realized day 1". Synergy ramps and decays; subtract dis-synergy.
- **NEVER** apply a category-leader multiple to a sub-scale (<~$50M revenue) target — apply the size/illiquidity discount.

### ALWAYS
- **ALWAYS** read `business-research/deal-benchmarks.md` (sections A multiples, B premium, C synergy, G WACC) and tag every input `[benchmarked: <anchor>]` or `[assumed: basis]`.
- **ALWAYS** reconcile DCF vs multiples; if they diverge >30%, explain WHY (growth, margin, scale discount) — do not average silently.
- **ALWAYS** show terminal value as a % of enterprise value and flag if >75% (DCF is then a TV bet).
- **ALWAYS** run a sensitivity grid: value vs WACC × terminal growth (DCF) and vs multiple × metric (comps).
- **ALWAYS** state value as **enterprise value AND equity value** (bridge: − net debt − minority − preferred + cash).

## METHOD (6 steps)

1. **Normalize the financials.** Adjusted EBITDA: strip one-offs, owner add-backs, non-recurring; flag debt-like items (pension, earn-out, lease). Reference kb `adjusted-ebitda-multiple-going-concern`. For distressed targets, separate going-concern value from liquidation floor.

2. **WACC build.** Re = Rf + β·ERP (+ size premium + country premium for VN). Rd = pre-tax cost of debt × (1−t). WACC = E/V·Re + D/V·Rd·(1−t). Use target capital structure, not current if abnormal. Benchmark to deal-benchmarks G (VN WACC typically higher than developed by country-risk premium).

3. **DCF.** Project FCFF 5–10y (revenue → EBIT → NOPAT → +D&A − capex − ΔWC). Terminal value via Gordon (g ≤ long-run GDP) or exit-multiple; cross-check the two TV methods. Discount at WACC. EV = ΣPV(FCFF) + PV(TV). Report TV-% of EV.

4. **Multiples — trading comps + precedent transactions.** EV/EBITDA, EV/Revenue, EV/EBIT from a named peer set (5–7 comps). Precedent-transaction multiples carry a control premium baked in — keep them separate from trading comps. Apply size/illiquidity discount for sub-scale (deal-benchmarks A).

5. **Reconcile → value range.** Lay DCF, trading-comps, precedent side by side. The defensible range is the overlap (or the explained spread). Mark a point estimate only with a one-line rationale.

6. **Synergy + premium ceiling (anti-overpay).** Decompose synergy by source (revenue / cost / financial / tax), each with a **realization % and ramp-decay curve**, minus **dis-synergy** (integration friction, customer/talent loss). PV the net synergy at WACC. Reference kb `synergy-typology-lifecycle-feldman-hernandez`. Then:
   - **Standalone value** = reconciled range (step 5).
   - **Max justified price** = standalone + **PV(buyer-controllable synergy only)**. Synergy a rival could also get is competed away — do not pay for it.
   - **Premium implied** = (offer − standalone) ÷ standalone. Compare to control-premium benchmark (deal-benchmarks B, typ. 20–40%).
   - **CEILING:** offer ≤ standalone + PV(controllable synergy). Above it → overpay.

## OUTPUT (artifact)

`16.6_valuation-engine.md`:
- Normalized EBITDA bridge (adjustments listed)
- WACC build (every input tagged)
- DCF: projection summary, EV, equity value, TV-% of EV, sensitivity grid
- Comps table: peer set, multiples, implied EV; precedent transactions separate
- **Reconciled value range** (EV + equity) with method-divergence explanation
- **Synergy ledger**: by source × realization% × ramp − dis-synergy = PV
- **Max-justified-price ceiling** + implied premium vs benchmark
- One-line verdict: value range + overpay line

## GATE (feeds business-research Gate 5c)
- Two methods diverge >30% **unexplained** → STOP, fix inputs before financial-modeling.
- Offer/ask price **> standalone + PV(controllable synergy)** → flag **OVERPAY** → Gate 5c fails.
- TV > 75% of EV → flag DCF as a terminal-value bet, require multiples to carry the call.

## ANTI-PATTERNS
- Single-method point estimate (no cross-check).
- Discount rate not WACC-derived.
- Paying for synergy a competitor also captures (not buyer-controllable).
- Category-leader multiple on a sub-scale target.
- Synergy at 100% day-1 with no ramp or dis-synergy.
- Averaging DCF and comps when they disagree instead of explaining the gap.

## SOURCES
`corp-finance-ma-kb/01_Corporate_Finance/*` (WACC, CAPM, DCF), `kb/04_Valuation_Synergy/*` (synergy typology, adjusted-EBITDA, DD-performance link), `business-research/deal-benchmarks.md` A/B/C/G.
