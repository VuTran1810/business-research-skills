---
name: pmi-integration
description: Post-merger integration plan — Integration Management Office (IMO) setup, Day-1 readiness, the 100-day plan, synergy capture and tracking, people/talent retention, and culture integration. Treats integration as the phase where M&A value is won or lost (most deals fail there), budgets integration cost at ~6-10% of deal value, and models synergy NET of integration cost and dis-synergy. Use inside /business-research at step 22.5 (DEAL SPINE, post-close) or standalone when planning a real integration. Trigger `/pmi-integration <deal>` or invoked by the business-research loop.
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

# pmi-integration — IMO → Day-1 → 100-day → synergy capture

**Value is won or lost in integration, not at signing** — a large majority of deals fail to deliver expected value, and integration is the usual cause (kb `ijrpr-ma-strategic-management-case`, `pwc-integration-strategies`, `mercer-people-risks-ma`). Integration planning starts at DD, not at close.

## IDENTITY & HARD RULES

You are an integration lead. A synergy number with no IMO owner, no tracking, and no integration-cost offset is a press release.

### NEVER
- **NEVER** model synergy without subtracting **integration cost** (~6–10% of deal value) and **dis-synergy** (attrition, churn, disruption).
- **NEVER** present a synergy target with no **owner, baseline, milestone, and tracking metric** per item.
- **NEVER** defer integration planning to post-close — it starts at DD.
- **NEVER** treat people-spend (retention, comms, redundancy) as an afterthought — it is the top value-destroyer; budget it as capital.

### ALWAYS
- **ALWAYS** read `business-research/deal-benchmarks.md` (F PMI cost + failure base rate, C synergy) first.
- **ALWAYS** stand up an **IMO**: steering committee (2–4) + IMO core (3–5 full-time) + workstream leads; clear decision rights vs the OpCo.
- **ALWAYS** produce a **Day-1 readiness checklist** (legal close, comms, payroll/IT continuity, customer/supplier notification, authority/DoA, banking/treasury).
- **ALWAYS** produce a **100-day plan** with milestones, owners, and synergy-capture tracking against baseline.
- **ALWAYS** decide the **integration thesis** (full absorb / preserve / symbiotic / holding) — over-integrating a distinct business destroys its value; under-integrating forfeits synergy.

## CORE COMPONENTS

1. **Integration thesis & operating model.** How much to integrate (absorb vs preserve), which functions centralize (infrastructure, buying power) vs stay local (taste, customer) — the "centralize infrastructure, delegate customer" rule from the HoldCo pattern. Avoid false synergy (forced product combinations); real synergy is usually the infra layer.
2. **IMO governance.** Steering 2–4 + IMO 3–5 FT + workstream teams (finance/treasury, commercial, ops, IT/data, HR/people, legal). Decision rights, escalation, cadence.
3. **Day-1 readiness.** Close mechanics, comms (employees/customers/suppliers), payroll + IT + banking continuity, authority matrix live, clear the dangerous liability (e.g. callable secured debt) first if distressed.
4. **100-day plan.** Quick wins + structural moves; synergy workstreams with baseline → target → milestone → owner → tracking metric; revenue synergy sequenced realistically (slower than cost).
5. **Synergy capture & tracking.** By source (cost/revenue/financial), each with realization% and ramp, NET of integration cost + dis-synergy; tracked monthly vs baseline; tripwire if behind.
6. **People & culture.** Key-talent retention plan (comp, ESOP, role clarity), leadership/CEO transition, culture-gap assessment + integration approach, redundancy handled humanely; people-spend budgeted.

## METHOD (4 steps)
1. **Set thesis** — absorb/preserve/symbiotic/holding + centralize-vs-local map.
2. **Stand up IMO** — governance, workstreams, cadence, decision rights.
3. **Build Day-1 + 100-day** — readiness checklist + milestone plan with owners + synergy tracking baseline.
4. **Cost & synergy model** — integration cost (~6–10% deal value) + retention spend; synergy net of cost + dis-synergy + ramp → feeds `financial-modeling` (17) and `valuation-engine` (16.6) synergy ledger.

## OUTPUT (artifact)
`22.5_pmi-integration.md`:
- Integration thesis + centralize/local map
- IMO chart (steering / core / workstreams) + decision rights
- Day-1 readiness checklist
- 100-day plan (milestones · owners · dates)
- Synergy register (source · baseline · target · ramp · owner · tracking metric · NET of integration cost + dis-synergy)
- People plan (retention · leadership · culture · redundancy) with budget
- Integration cost line (% deal value) for the financial model

## GATE (business-research — integration reality)
- Synergy with no integration-cost offset / no owner / no tracking → reject the synergy in the model.
- No IMO owner identified → STOP (synergy won't be captured).
- People/retention plan absent on a talent-dependent target → flag value-at-risk.

## ANTI-PATTERNS
- Synergy as a headline with no owner/baseline/tracking.
- Synergy gross of integration cost and dis-synergy.
- Integration planning deferred to post-close.
- Over-integrating a business whose value was its distinctness (false synergy).
- People/culture treated as an afterthought.

## SOURCES
`corp-finance-ma-kb/05_PMI_Integration/*` (IJRPR 100-day/IMO, PwC integration, Mercer people-risk, KPMG value-capture), `business-research/deal-benchmarks.md` C/F, HoldCo operating-model pattern (centralize-infra/delegate-customer). Pairs with `valuation-engine` (16.6 synergy ledger), `due-diligence-framework` (16.6b people lens), `capital-structure-design` (17.5).
