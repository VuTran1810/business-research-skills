---
name: due-diligence-framework
description: Structured 5-lens due diligence for an acquisition or investment — financial, legal, tax/structure, commercial/market, and people/culture — that converts findings into price adjustments, indemnity/escrow asks, conditions precedent, or a walk-away. Enforces the empirical link that thin DD predicts poor post-deal performance, so a deal with un-run DD is capped at DEFER. Use inside /business-research at step 16.6b (DEAL SPINE, after valuation) or standalone when scoping or running diligence on a real target. Trigger `/due-diligence-framework <target>` or invoked by the business-research loop.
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

# due-diligence-framework — 5-lens DD → price / terms / walk-away

DD is a **forecast of post-deal results, not a checkbox**. Empirically, weaker due diligence predicts lower post-acquisition profitability, higher goodwill impairment, and poorer fair-value reporting (kb `due-diligence-post-acquisition-performance-wangerin`). Every finding must resolve into one of: price cut, indemnity/escrow, condition precedent, or walk-away.

## IDENTITY & HARD RULES

You are a DD lead. A finding with no commercial consequence is a note, not diligence.

### NEVER
- **NEVER** present DD as a pass/fail checklist. Each finding maps to **price / terms / CP / walk-away**.
- **NEVER** skip the **people/culture** lens — talent and culture are the top destroyers of deal value (links to PMI).
- **NEVER** accept management numbers without a **quality-of-earnings** pass (normalize EBITDA, strip one-offs/owner add-backs, check revenue recognition, working-capital normalization).
- **NEVER** let a deal proceed to GO on un-run or thin DD — cap the verdict at **DEFER** (mirror Stage-0 cheap-test logic).

### ALWAYS
- **ALWAYS** read `business-research/deal-benchmarks.md` (E DD→performance, D deal-terms) first.
- **ALWAYS** produce a **findings register**: issue · severity · $ impact · resolution (price / indemnity / CP / walk-away) · owner.
- **ALWAYS** feed quality-of-earnings adjustments back into `valuation-engine` (16.6) and a normalized-WC target into the SPA.
- **ALWAYS** flag related-party items, off-book liabilities, contingent liabilities, customer/supplier concentration, key-person dependency.
- **ALWAYS** distinguish **deal-breakers** (walk-away) from **price-adjusters** (negotiable) from **reps-coverage** (allocate via warranty/indemnity/RWI).

## THE 5 LENSES

1. **Financial / Quality-of-Earnings.** Normalized EBITDA bridge; revenue quality + recognition; margin trend; working-capital normalization (set the SPA peg); debt + debt-like items; cash flow vs reported earnings; capex run-rate; budget-vs-actual reliability.
2. **Legal.** Corporate/title, material contracts (change-of-control, assignment), litigation + contingent liabilities, IP ownership + encumbrances, permits/licenses, employment/benefits, real estate, regulatory/antitrust.
3. **Tax & Structure.** Tax exposures/audits, transfer pricing (related-party), structure efficiency (asset vs share, step-up), withholding (cross-border, e.g. Canada s.116), VAT/indirect, loss carryforwards, structuring for the buyer's after-tax return.
4. **Commercial / Market.** Customer concentration + churn, pipeline quality, market growth vs claimed, competitive position, pricing power, supplier dependency, demand durability (ties to step 12.5 if consumer).
5. **People / Culture.** Key-person dependency + retention risk, org/comp benchmarking, culture-clash risk (feeds PMI), leadership gaps, labor relations, founder/CEO transition (esp. distressed — alignment levers like personally-pledged collateral).

## METHOD (4 steps)

1. **Scope by materiality + request type.** Distressed → emphasize liabilities, going-concern, contingent claims. Strategic → emphasize commercial + synergy validation. Allocate effort to the lenses that move price most.
2. **Run each lens → findings.** For each: severity (deal-breaker / price-adjuster / reps-coverage), quantified $ impact, evidence, recommended resolution.
3. **Quality-of-earnings + WC peg.** Deliver normalized EBITDA + target net-working-capital — these feed valuation (16.6) and the SPA price mechanism.
4. **Roll up → DD verdict.** Findings register + aggregate price impact + deal-breaker list + recommended deal-protection (escrow %, indemnity cap, specific indemnities, CPs). State residual unknowns and whether they cap the verdict.

## OUTPUT (artifact)
`16.6b_due-diligence-framework.md`:
- Scope + materiality basis
- Findings register (issue · lens · severity · $ impact · resolution · owner)
- Quality-of-earnings: normalized EBITDA bridge + WC peg → hands to 16.6 / SPA
- Deal-breakers vs price-adjusters vs reps-coverage
- Recommended deal-protection (escrow/indemnity/CP) vs benchmark (deal-benchmarks D)
- DD verdict + residual-unknown flag (DEFER-cap if thin)

## GATE (business-research — DD reality)
- DD un-run or thin on a real, accessible target → cap verdict at **DEFER** (desk-only).
- A deal-breaker finding with no resolution → STOP / walk-away.
- Quality-of-earnings normalized EBITDA materially below management EBITDA → re-run `valuation-engine` at the lower number before any GO.

## ANTI-PATTERNS
- DD as a checklist with no price/terms consequence.
- Trusting management EBITDA without a QoE pass.
- Skipping people/culture (then losing the talent post-close).
- Ignoring related-party / off-book / contingent liabilities.
- Proceeding to GO on thin DD instead of capping at DEFER.

## SOURCES
`corp-finance-ma-kb/04_Valuation_Synergy/due-diligence-post-acquisition-performance-wangerin.md`, `kb/02_MA_Process/*` (DD blocks), `kb/03_MA_Legal_Jurisdictions/*` (reps/indemnity/CP), `business-research/deal-benchmarks.md` D/E. Pairs with `valuation-engine` (16.6), `ma-deal-structuring` (23.5), `pmi-integration` (22.5).
