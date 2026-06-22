# Physical-Goods Execution Playbook

Reference detail for `business-research` steps **16.7** (unit-operations), **16.8** (distribution-cost), and the physical-goods half of the **5b reality smell-test**. Read this only when the venture physically sources, grades, stores, or moves goods (retail / FMCG / perishable / agri / 3PL / distribution). For pure-software / services ventures, skip — these steps are N/A.

Companion to `operational-benchmarks.md` (the sourced anchor numbers). This file holds the *method detail*; that file holds the *benchmarks*.

---

## STEP 16.7 — `unit-operations-teardown` (full spec)

Spawn 2-3 ops / sourcing / category agents; descend from blueprint to physical unit; read benchmark **B + D + E** first. Output a unit-ops ledger:

- **(a) Product grading tiers + realized grade-mix %** (fruit loại 1/2/3, coffee sieve/cup, spice grade) with sale channel + price for EACH grade — mix is set by sourcing variability, NOT chosen.
- **(b) Shrinkage as a DECAY CURVE** tied to handling-speed + temperature, not a flat % (precool delay front-loads loss; flow-speed = margin lever, 24-36h transit = -15-20% shelf life).
- **(c) DPP / cost-to-serve PER SKU PER CHANNEL** = gross margin − (handling + space + inventory-carry) − promo/slotting — rank SKUs by DPP, flag DPP-negative slow-movers.
- **(d) SKU-count discipline:** more SKUs = more cost across 8+ chain stages + higher OOS, often only duplicating demand (cutting ~30% of SKUs cut OOS ~50% in trials).
- **(e) WAREHOUSE QA-GRADING LINE:** for graded/perishable, receiving IS a labor-heavy processing op (≥10 samples/container, brix/firmness cut-test, hand-sort into A/B/C/destroy) → a grade-and-shrink WATERFALL (qty splits to grades + destroy, each priced/channeled) + claims-IN (supplier claw-back 48-72h) + claims-OUT + write-off as an explicit volatile P&L line (NOT a 1-2% allowance; loss concentrates geographically where cold chain breaks) + seasonal temp-sorter buffer (30→80).
- **(f) Throughput / capacity ceiling** + cycle time + picking productivity (~15 orders/hr single-item, ~60 case).
- **(g) Agri/perennial:** yield variance (±23% site, ±15-30% weather, biennial) + multi-year pre-revenue capital carry with compounding interest.

**Gate:** No blended margin where grade dispersion >15pp. Every grade has a destination channel + price. Shrinkage is a curve, not a flat %. SKUs ranked by DPP, not gross margin. No DPP-negative SKU hidden in a blended line. Write-off + claims modeled as explicit lines, not an allowance.

---

## STEP 16.8 — `distribution-cost-engine` (full spec)

Spawn 1-2 logistics / 3PL agents; ONLY if the venture physically moves/warehouses goods; read benchmark **C + F + G** first. Output a distribution + infrastructure ledger:

- **(a)** Freight billed per TRUCK-TRIP not per ton (carriers over-supply small trucks: 10t order → 4×2.5t billed).
- **(b)** Rate = fixed VND/trip per route×truck-size cell, non-linear distance bands, NOT per-km; freight is ZONED (~280-350k/ton + 60k/extra drop).
- **(c)** Usable payload ≈ 1.1× registered, fill-rate drops on ≥10t trucks.
- **(d)** Multi-drop fragmentation: small-basket last-mile priced below single-drop = structural loss.
- **(e)** Cold-chain ~40% premium + can't mix temp zones (doubles trucks).
- **(f)** Carrier concentration 80/20 (1 vendor can = 50% spend → no leverage).
- **(g)** Peak surge (Tết ≈16% volume / 30 days, truck demand 2×, backhaul collapses).
- **(h)** Detention + empty-backhaul + DC-location.
- **(i) NETWORK TOPOLOGY:** multi-tier (Main DC 8d / Sub DC 7-15d / Hub 5d) changes pick-unit (pallet→case→item) + cost curve, last-mile in-house motorbike not outsourced freight; hub count↔radius tradeoff (fewer hubs cheaper).
- **(j) WAREHOUSE CAPEX:** cold-room ~10M VND/m² + genset = 40-62% of fit-out (never flat $/m²); 3PL profit = STORAGE-ARBITRAGE + handling markup (77% GM possible), last-mile = cost center; HARD sub-scale breakeven volume gate (sub-DC ≥5 tỷ/mo).
- **(k) AUTOMATION CAPEX** (if building automated DC): size cranes by Σ(cycle-time×mix)÷(3600×80% util) NOT pallets/hr÷speed; demand driver = order/store count NOT same-store-sales; automate fast-movers only; vendor MHE quote is a FLOOR — add WMS+VAT+FCT+import-tax+consumables+civil-premium+4-6% soft-costs (quote understates 15-40%); if claiming automation payback, SHOW the manual-baseline NPV bridge or don't claim it.

**Gate:** Freight = truck-trips × per-trip rate (NOT rate × tons). Peak separate from average. Cold-chain premium + genset present if perishable. Warehouse capex isolates cold-room (not flat $/m²). Sub-scale checked against breakeven volume gate. Automation payback shows the manual-baseline bridge or is not asserted.

---

## 5b SMELL-TEST — physical-goods tripwires (extension)

The universal tripwires (IRR>40%, EBITDA≥peer-while-sub-scale, payroll<12-15% / flat-%, exit>comp, capital-ignores-WC, revenue-independent-of-CAC, conditional-not-probability-weighted, internal-consistency) stay in SKILL.md. These physical-goods tripwires live here — any fires → model REJECTED, return to 16.7 or 16.8:

- **Blended margin hides a loss-making grade or SKU** (16.7 shows a grade sold below cost-to-serve, but the model only shows the average) → REJECT, force grade-level decomposition. The blend can be positive while loại-3 bleeds.
- **Perishable / graded goods modeled with flat shrinkage** instead of a decay curve, OR working capital not driven by inventory-spoilage and grade-decay → red flag (margin AND WC both understated).
- **Revenue modeled at 100% availability** (no OOS haircut for a shelf/retail/distribution business) → red flag (baseline 7-10% of intended sales lost at the shelf; repeat-OOS forfeits the future basket).
- **Margin applied flat across SKUs ignoring DPP / cost-to-serve** → red flag (slow-mover long tail is often DPP-negative AND degrades fast-mover availability).
- **Freight modeled as rate × tons** when billing is per truck-trip, OR **annualized-average freight with no separate peak** (Tết ≈16% volume in 30 days, truck demand 2×) → red flag (logistics cost understated).
- **Cold-chain / reefer cost absent** for a temperature-sensitive product (≈40% premium per km, can't mix temp zones) → red flag.
- **Write-off / spoilage modeled as a flat 1-2% allowance** for graded/perishable goods → red flag (real data: ~$640K destroyed in 6 months, geographically concentrated; model it as an explicit volatile line + the grade-and-shrink waterfall).
- **Warehouse/DC capex on a flat $/m²**, or **automated-DC capex anchored to the vendor MHE quote** → red flag (cold-room+genset = 40-62% of fit-out; the quote excludes WMS+VAT+FCT+import-tax+consumables+civil-premium+soft-costs, understating 15-40%).
- **Automation payback asserted without a manual-baseline NPV bridge** → red flag (real projects sized the manual alternative but never computed the build-vs-manual return — if the model shows a tidy payback, it invented it).
- **Licensed / regulated revenue (GSP-pharma, cold-chain cert) modeled from day 1** → red flag (gated by degreed hires + validated chamber + SOP/QMS = multi-month fixed-cost gate before first case).
- **3PL/logistics profit modeled from last-mile** → red flag (last-mile is a cost center; profit is storage-arbitrage + handling markup).
- **Sub-scale operation modeled as profitable below its breakeven volume gate** (e.g. sub-DC <5 tỷ/mo) → red flag (cost/order is not constant; below the density gate the unit loses money at any price).
- **Demand modeled as a point estimate** for perishable/newsvendor goods → red flag (2/3 of forecasts miss >25%; model a distribution + service level, both tails — overstock destroys, understock loses the sale).

---

## Coupling rules (physical goods)

**Grade-mix coupling:** realized revenue = Σ(grade volume × grade price) − shrinkage, where grade mix is set by sourcing-quality variability, NOT chosen. You cannot model "all loại 1" — the source lot dictates the mix. Margin is computed per grade then blended, never blended-first. Demand (12.5 repeat/frequency) drives volume; sourcing (16.7 grade mix) drives realized price. Both feed #17.

**Execution-layer principle:** in retail / FMCG / distribution / perishable, margin is made or lost in EXECUTION — availability (OSA), cost-to-serve (DPP), loss (shrink/decay), fill-rate, flow-speed — NOT in the buy-price/sell-price spread. A model that reasons only about gross margin and ignores the execution layer is fiction.
