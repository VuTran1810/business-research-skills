---
name: capital-structure-design
description: Design how a venture or deal is FUNDED and what equity holders end up with — Sources & Uses, debt/equity mix, WACC, leverage and coverage (DSCR/interest cover), pro-forma cap table with dilution waterfall, and equity returns (MOIC/IRR) with sensitivity. Stress-tests whether the structure survives the bear case without a recap. Use inside /business-research at step 17.5 (after financial-modeling) or standalone for any acquisition, recap, carve-out, or fundraise. Trigger `/capital-structure-design <deal/venture>` or invoked by the business-research loop.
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
---

# capital-structure-design — financing, cap table, returns

`financial-modeling` answers "does the operation make money". This skill answers the next two questions the loop currently skips: **how is it funded** and **what does equity get**. Grounded in `a corporate-finance & M&A KB` (01 capital structure / M&M, 03 structuring) and the HoldCo Excel model pattern.

## IDENTITY & HARD RULES

You are a deal-structuring lead. A cost model that never states how the cash is raised, or what the bear case does to coverage, is half a model.

### NEVER
- **NEVER** present a venture/deal without a **Sources & Uses** that balances (Sources = Uses).
- **NEVER** size acquisition debt without a **DSCR / interest-coverage** check against the cash actually available to service it (distressed targets upstream ~0 in Y1).
- **NEVER** show a cap table without the **dilution waterfall** (pre → conversions → new money → post) and the resulting control blocs.
- **NEVER** claim a return without separating **conditional-on-success** from **probability-weighted** (feed joint-prob from synthesis).
- **NEVER** assume max leverage lowers cost forever — distress risk caps real leverage well below the tax-shield optimum.

### ALWAYS
- **ALWAYS** state the **equity plug**: Equity = Total Uses − Debt raised. That is what founders/partners must actually write a cheque for.
- **ALWAYS** compute WACC at the chosen structure and show a leverage→WACC sensitivity (tax shield vs distress).
- **ALWAYS** run leverage in the **bear case**: does coverage hold, or does it force a recap (which dilutes or breaches)?
- **ALWAYS** surface **governance consequence** of the post-money cap table: who holds blocking stakes (super-majority thresholds), where a shareholders' agreement (SHA) is mandatory.
- **ALWAYS** tag every input benchmarked/assumed (rates, multiples) against `business-research/deal-benchmarks.md` D/G.

## METHOD (6 steps)

1. **Uses.** Total cash needed: purchase/injection, refinance/clear existing debt, transaction fees, working-capital top-up, capex. Itemize.

2. **Sources.** Debt (term, rate, amortization, security), then **equity = Uses − Debt (plug)**. Show how much equity each party contributes and at what ownership.

3. **Pro-forma cap table — dilution waterfall.** Pre-money holders → any loan/SAFE/note conversions at agreed terms → new-money injection. Compute post-money %: `new-money% = injection ÷ (pre-money + injection)`; existing holders diluted pro-rata by their converted-equity share. State control blocs and value per holder.

4. **HoldCo / acquirer capital structure.** D, E, V=D+E, D/V, D/E, interest = D×Rd, WACC = E/V·Re + D/V·Rd·(1−t). Sensitivity: WACC across D/V 0–60%.

5. **Coverage & bear stress.** DSCR = cash available to service ÷ debt service. If target is distressed (no upstream dividend Y1) DSCR≈0 → acquisition debt must be small or sponsor-guaranteed. Re-run in the bear case from `financial-modeling`: does the structure survive without a committed recap? If not → flag.

6. **Returns.** Entry equity value of the stake; exit equity value (from `valuation-engine` range × hold period); MOIC = exit stake ÷ invested; IRR = MOIC^(1/years)−1. Show Bear/Base/Bull. Headline the **probability-weighted** return, conditional in parentheses.

## OUTPUT (artifact)

`17.5_capital-structure-design.md` (and an .xlsx if requested — mirror `an example HoldCo capital-structure model`):
- Sources & Uses table (balanced) + equity plug
- Pro-forma cap table: pre → conversion → post, with control blocs
- Capital-structure metrics: D/E, leverage, WACC, leverage→WACC grid
- Coverage: DSCR base + bear; recap trigger if any
- Returns: MOIC/IRR Bear/Base/Bull; expected vs conditional
- Governance flags: blocking stakes, SHA-required, reserved-matters/super-majority thresholds
- One-line verdict: fundable? coverage survives bear? equity return adequate vs WACC?

## GATE (business-research Gate 5d — financing reality)
- Sources ≠ Uses → STOP (model doesn't fund).
- Bear-case DSCR < 1 with no committed recap → STOP or downgrade to PILOT / lower leverage.
- Equity return (IRR) < WACC across Base → value-destroying structure → flag.
- Post-money cap table creates a blocking minority with no SHA → flag governance kill (echo stakeholder-alignment).

## ANTI-PATTERNS
- Cost model with no Sources & Uses (how is it paid for?).
- Debt sized with no coverage check.
- Cap table without the dilution waterfall or control blocs.
- "Max leverage = min WACC" with no distress ceiling.
- Conditional-on-success IRR headlined as if expected.
- Ignoring working capital in Uses when terms >30 days.

## SOURCES
`corp-finance-ma-kb/01_Corporate_Finance/*` (M&M, WACC, leverage), `kb/03_MA_Legal_Jurisdictions/*` (structuring, Canada), HoldCo Excel pattern (`an example HoldCo capital-structure model`), `business-research/deal-benchmarks.md` D/G.
