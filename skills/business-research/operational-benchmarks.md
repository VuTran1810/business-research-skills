# Operational Benchmark Library — retail / FMCG / perishable / logistics

> Real-world operating anchors extracted 2026-06-21 from the user's career archive (Saigon Co-op DC-to-store transport ops 2017-18 + ECR/Cranfield/KPMG/SAP supply-chain doctrine + VN cold-chain & coffee-yield studies). Steps 12.5 (demand-behavior), 16.7 (unit-operations), 16.8 (distribution-cost) MUST read this file and benchmark every load-bearing input against it. Tag each model input `[benchmarked: <anchor>]` or `[assumed: basis]`. A number with no anchor is a guess.
>
> These are anchors, not universal truths — adjust for the specific market, but if a model's input is far from the anchor, the burden of proof is on the model.

---

## A. RETAIL / FMCG — availability, cost-to-serve, loss (margin is made at the shelf, not in the buy/sell spread)

### On-Shelf Availability (OSA) / Out-of-Stock (OOS) — the revenue haircut
- **Baseline OOS in European FMCG ≈ 7.1%** (range 7–10%); individual SKUs peak **>30%**.
- **Promoted-item OOS = 9–11%**, up to **+75%** vs non-promoted; worst on **day 1 of a promo**; new products ≈ 2× the OOS of established ones.
- Service level **decays along the chain**: mfr→retailer DC 99% · DC→stockroom 98% · **stockroom→shelf collapses to 90–93%**. **>85% of all OOS root causes are inside the store** (ordering, shelf replenishment, inventory-record inaccuracy), NOT upstream logistics.
- **Consumer reaction to OOS:** 37% switch brand, 21% switch store, **9% buy nothing (pure lost sale)**, rest delay/substitute. **After the 3rd OOS disappointment, store-switch probability ≈ 70%** → loss of the entire future basket, not one unit.
- **Modeling rule:** realized revenue = intended demand × price × **availability**. Never model 100% availability. Apply a 7–10% baseline OOS haircut (9–11% on promoted lines), and treat repeat-OOS as basket-level churn, not unit loss.

### Direct Product Profitability (DPP) / cost-to-serve — the real per-SKU metric
- Gross margin ≠ profit. **DPP = gross margin − direct product costs (handling + space + inventory carrying, allocated per SKU from DC-receiving to checkout)** + account-level costs (promo funding, slotting, special deals, logistics).
- **SKU count drives operating cost across 8+ chain stages** (factory → supplier depot → ship → retailer receiving → DC → store ordering → shelving → checkout). Each incremental SKU adds cost AND raises OOS (more complexity), often only **duplicating** an existing shopper need rather than expanding demand.
- **The slow-mover long tail is frequently DPP-negative AND causes OOS on the fast-movers** by consuming shelf/stockroom/management bandwidth. OSA trials that **cut SKU count ~30% reduced OOS by up to 50%.**
- **Modeling rule:** never apply a flat gross margin across the SKU range. Rank by DPP. A "healthy gross margin" SKU can be net-loss after cost-to-serve.

### Inventory ownership / working-capital placement (who funds the stock)
- Spectrum, not binary: **BMI** (buyer-managed, buyer holds WC) → **CMI** (co-managed) → **VRI** (vendor-replenished, firm) → **VMI** (vendor-managed incl. assortment/facings). Most real "VMI" is actually CMI/VRI — terminology is loose.
- **VMI quantified gains: availability +2–5%, inventory −15–40%** — i.e. the ownership model directly moves working capital and service level.
- **Modeling rule:** working capital placement is an input, not a residual. State which party holds inventory per channel; VMI/VRI shifts the WC burden off the operator's balance sheet.

### Open-To-Buy (OTB) throttle
- Buying budget is throttled to hit **planned closing stock each period**. If sales beat plan → buy more; if sales miss → **block buying + liquidate via markdown**. Markdowns, shrink, transfers all consume OTB in-period.
- **Modeling rule:** there is no single fixed reorder rule. Overstock (deadstock + markdown) and OOS are the two failure tails OTB exists to prevent — model both.

### Promotion economics
- **40–50% of FMCG turnover** runs through promotion (dominant case, not edge).
- Promo simultaneously raises demand and **+75% OOS** → you pay for traffic you can't fulfil; slotting/funding routinely make promos margin-negative.

### Shrinkage (retail, all-cause)
- EU FMCG shrink ≈ **€18 bn/yr**; eliminating it would lift European retailer **profit ~29%**. 4 sources: internal theft, external theft, **process failure (biggest for fresh)**, inter-company fraud. External theft is ~⅓ of loss but eats ~95% of security budgets — the loss is mostly process/cash, not shoplifting.

### Retail gross-margin anchor
- Vietnamese grocery chain (Co-op) **gross margin ≈ 12.6–13.4%**. Cross-dock / no-warehouse goods carried a **higher** margin (≈13.95%) than warehoused — i.e. every handling/storage step erodes margin. Retail is a thin-margin, high-throughput game; freight and handling are material, not rounding.

---

## B. PERISHABLE / COLD-CHAIN / GRADED GOODS — grade mix, decay, cold cost

### Grading — a lot splits; it is not chosen
- **Mushroom (illustrative grade→channel→price map):** Grade A (uniform, rigid, no defect) → retail/restaurant/wholesale top price; Grade B (minor damage) → same channels lower; Grade C (past prime) → dried/value-added/steep-discount. Same headline price is **repackaged per channel**, price set by channel+demand not cost.
- **~20% of fruit & veg is cosmetically rejected at the farm gate** even in developed countries (shape/appearance) — before anything ships.
- **Coffee grading** = 100-bean weight + sieve retention (sàng 16 = 6.3mm, sàng 18 = 7.15mm) + CQI cup score (100-pt; specialty ≥80). Trap: **weight ≠ sieve grade** (round Catimor beans retain on sieve like heavier elongated hybrids). Fresh-cherry→green-bean conversion **5.4–6.4 kg : 1 kg**, and it **worsens in poorer growing conditions**.
- **Modeling rule:** never model "all output is Grade-1." Model realized grade-mix %, each grade with its own destination channel + price. Mix is set by sourcing-quality variability, not by choice.

### Shrinkage / spoilage — non-linear, front-loaded, path-dependent
- Developing-nation F&V loss **20–30%** (no cold logistics); developed **<5%**. **~25% of air-shipped fresh spoils before shelf** (supplier eats it). Fresh-dept retail shrink averages **3.5%** ("most grocers lose more in fresh shrink than they make in net profit"); good Fresh-Item-Management cuts it **15–40%** (one meat dept 3.5%→1.5%).
- **Decay is front-loaded and latent:** delaying precool **6h raises decay >25%**; **4h harvest-to-precool delay = +50% water loss** at DC; strawberry **1h at 12°C = ~4h shelf-life lost**; banana reefer **15→20°C = +75% daily ripening**; fresh fish **48h delay = 20–25% price cut**. Damage locks in upstream, surfaces downstream as rejected loads.
- Temperature is heterogeneous within one unit: reefer top-vs-bottom 3–4°C; retail display cases swing −1.2 to 19.2°C; **70% of retail display time was above 7°C**.
- **Modeling rule:** flat shrinkage % is wrong. Model a decay curve tied to handling speed + temperature integrity. Shrinkage is path-dependent on upstream cold-chain, not a constant.

### Cold-chain cost
- Reefer transport priced **~40% premium over ambient** (VN: ~14,000 đ/km reefer vs <10,000 đ/km ambient). High **fixed** cost (facilities, monitoring, mgmt) → only high-value product covers it; survivors run on already-depreciated assets.
- A truck often **can't mix temperature zones** (frozen + ambient) → 2nd truck → **doubled DC-to-DC transport cost**.
- **Cold chain is simultaneously a cost line AND a grade-protection mechanism** — a break converts Grade-A into markdown/dump.

### Flow speed = margin lever
- Integrating fresh DC↔store logistics cut PO-to-shelf **24–36h → +15–20% shelf life.** Every 24–36h of added transit burns 15–20% of remaining shelf life → turns a Grade-A sale into a markdown.
- **Cross-dock** (receive→ship, bypass storage) adoption jumped 16.5%→68.5% of retailers (2008→2011); conveyor cross-dock raises throughput **2.9×**, cuts labor up to 65%. **>30% of DC labor is in receiving** (the slow step).
- **Fresh-item PO costs $125–$200** (transport, receiving, QC, claims, invoicing) → wide fresh assortments are prohibitive without automated procurement.
- **Modeling rule:** throughput is a margin lever, not just a cost line. Model flow speed → grade retention → realized price.

---

## C. LOGISTICS / DISTRIBUTION (DC-to-store) — the cost engine most models omit

### Billing basis — the single biggest leak
- Freight is billed **per truck-trip supplied, NOT per ton shipped.** Carriers over-supply small trucks: a 10t order from a carrier lacking big trucks → **4× 2.5t trucks billed per trip** ≫ 1× 8t. Pay for trucks provided, not tons needed.
- **Modeling rule:** freight ≠ rate × tons. Model truck-trips × per-trip rate, conditioned on the carrier's actual truck mix.

### Rate geometry
- Rate card is **fixed VND/trip per (origin-destination × truck-size) cell**, NOT per-km or per-ton-km. Non-linear distance bands (HCMC intra-city, VND/ton): 1-10km 201k → 21-25km 309k → 36-40km 374k. Same route on a bigger truck ≈ +20-25%.
- **Fuel ≈ 30% of the rate; ~70% is tolls + driver + maintenance + insurance + route difficulty.** Fuel re-prices only on **≥±10% diesel trigger**, not 1:1 (11% diesel move → 3.3% rate change).

### Capacity / fill-rate
- **Usable payload ≈ 1.1× registered tonnage** (registered ≠ usable). Truck tiers: ≤2.5t / ≤5t / ≤10t / ≤16t / ≤22t / >22t.
- **Big trucks (≥10t) waste payload** — cases-per-ton drops (volume-out before weight-out) → cost/unit rises with the wrong truck mix.
- **Load time is non-linear in case count:** 0-199 cases ~0:38 → 800-999 ~2:50 → 1200-1399 ~5:30. Pallet loading fits **fewer** cases than loose (−160-200 cases on a 16t truck) but loads faster — explicit trade-off.
- **Day/night fleet reuse:** same trucks run fresh at night + dry by day → effectively doubles fleet — until **peak (Tết) breaks turnaround** ("nguồn xe quay đầu").

### Multi-drop fragmentation
- Small fragmented drops (Co.op Food) force park + hand-sort + count per drop, yet merged multi-drop rate was set **below** a single-store rate → structurally loss-making. Small-basket last-mile is where distribution bleeds.

### Vendor concentration (80/20 is real and worse)
- **1 carrier = 50% of spend**; top 3 (6% of vendors) = 59%; top 13 (27%) = 81%. A model assuming a competitive carrier market overstates negotiating leverage — single-vendor dependency + switching cost dominate price.
- Multi-carrier-per-lane is the core inefficiency (36 lanes had >3 carriers) → dispatcher books high-cost carrier → store overpays. Target ≤1 vendor/lane.

### Peak surge
- **Tết ≈ 16% of annual sales in one 30-day window**; truck demand **doubles**; carriers extract premiums/subsidies; backhaul/turnaround collapses. **Annualized-average freight understates true cost** — model the peak separately.

### Detention, backhaul, DC location
- Store wait-to-unload (detention), city truck-ban hours, dock congestion all shrink usable fleet and are usually uncosted. Empty backhaul + asset utilization (not lane rate) is the real cost driver. A **DC relocation raised distance → forced a ~260M VND/month/DC carrier subsidy** — last-mile cost is a function of DC placement.

---

## D. AGRI / PERENNIAL CROP — yield variance + multi-year capital carry

- **Site/ecology alone swings arabica yield ~23%** (Lâm Đồng 3.52 vs Đắk Lắk 2.87 t green-bean/ha, same varieties). **Weather-year swings another 15–30%** (2018 bad flowering hit every site); coffee **biennial-bears** (alternate-year).
- **Cost of cultivation (official VN Arabica, 5,000 trees/ha): ~302M VND/ha over 3 establishment years** before meaningful revenue, with **compounding loan interest** on cumulative invested capital (yr2 carried 15M accrued interest on 201M invested).
- **Cost rises with yield** (harvest + processing scale with volume) → a high-grade specialty variety only pays if its price premium beats BOTH higher input cost AND higher harvest cost.
- **Modeling rule:** one flat yield/ha is wrong (±23% site, ±15-30% weather, biennial). Perennial crops carry years of pre-revenue compounding capital — ignoring it overstates early returns.

---

## E. WAREHOUSE / DC OPERATIONS — receiving is a processing line, not a scan

> Source: Grove Distribution warehouse SOPs (dry: receive→putaway→pick→replenish→dispatch→returns→repack→claims; cold: booking D-7 → inbound temp QC → QA grading line). Real cold-chain fresh-fruit 3PL.

- **For fresh/graded goods, receiving IS a processing operation, not a scan step.** Every inbound container is sampled (**≥10 samples/container, every size, different boxes**), cut-tested (firmness for apple/pear/persimmon, **brix meter** for citrus/grape/cherry, size gauge for grapes), a **QA% per SKU** is computed and signed onto the goods-receipt note, then hand-sorted on a **grading line** into **Loại A / B / C / hàng hủy (destroy)** — 4 tiers, the operator adds a destroy bucket the supplier/customer grade vocabulary (1/2/3) doesn't have.
- **Grade-and-shrink waterfall:** inbound qty splits into A/B/C/destroy, each with a different realizable price/channel; destroy is logged on a **biên bản hủy at the moment of grading**; the loss/yield ratio is reconciled with the warehouse and worker productivity logged. Model this as a waterfall, not one-COGS-in-one-COGS-out.
- **Supplier claw-back is a recovery line:** inbound quality failure is claimed back to the **overseas supplier within 48h (cold) / 72h** with photo + biên bản (real claims: apple consignments 11–28% defect-by-size billed back). Operator-caused damage (handling, broken cold chain) is eaten by the operator. Model claims-IN (recovery) and claims-OUT (you to your customer) as separate volatile lines.
- **Picking productivity anchor:** ~**15 orders/hr** per picker (single-item B2C hub); inbound/outbound ~**60 orders/hr**. Orders clear within **24h pick SLA**; cold HCMC delivery within **8h**.
- **Labor needs a seasonal temp-buffer:** fresh grading swings **30→80 temporary sorters** at seasonal fruit peaks on top of permanent QA — a dry-goods model never sees this.
- **Write-off / spoilage is an explicit, volatile, geography-specific P&L line — NOT a 1–2% allowance.** Real data: **14.77 billion VND destroyed in 6 months** (~$640K), of which the **Hanoi hub (Yên Nghĩa) = ~70%** — loss concentrates where the cold chain breaks (long-haul + motorbike last mile), not uniformly.
- **Modeling rule:** for graded/perishable goods, model (1) receiving as a labor-heavy QA-grading line, (2) a grade→destroy waterfall, (3) claims-in/claims-out, (4) write-off as a first-class line, (5) a seasonal temp-labor buffer.

---

## F. COLD-CHAIN 3PL / FRESH-LOGISTICS ECONOMICS — network, capex, where the money is

> Source: Grove FS_Logistics, network design, CAPEX/OPEX, KPI files, real 3PL quotes (2020-21, ~23,000 VND/USD).

### Network topology — 3-tier hub-and-spoke, pick-unit changes per tier
- **Main DC** (near suppliers/highway, ~6,000m²): receives full pallets, holds ~**8 days**, ships full cases. **Sub DC** (inner-city, cross-dock/break-bulk for B2B): holds **7–15 days**, picks mixed cases, last-mile by **in-house motorbike fleet**. **Hub Retail** (B2C online): holds **5 days**, picks single items, gel-ice + insulated box.
- **Supplier→Main DC→Sub DC beats supplier→Sub DC direct** — lower cost AND lets the operator take freight off the supplier's hands (margin lever). A model assuming direct-to-store understates the consolidation tier.
- **Hub count ↔ radius tradeoff:** 6 hubs = 10km radius (cheapest opex) / 9 = 7km / 12 = 5km (best service, highest opex, "very hard" inventory). **More hubs barely change total transport** (shorter last-mile offsets more nodes) but raise labor + rent → fewer hubs is cheaper. Siting rule = **rent × coverage**, often set before any customer data exists.

### CAPEX — cold-room + backup power dominate
- **Cold-room ≈ 10M VND/m²; cold-room + mandatory genset = 40–62% of warehouse fit-out** (cold ≈ 4–5× dry cost density). Main DC cold block alone 19.4B of 31.4B total CAPEX. A **500m² cold hub ≈ 5.5B VND ($240K)**. Sub-DC ≈ 2.5B VND; Hub ≈ 4–4.7B VND each.
- **Modeling rule:** never use a flat warehouse $/m². Isolate cold-room (10M/m²) + genset (cold chain can't lose power) or you understate capex ~40%.

### OPEX stack — rent + labor + transport ≈ 80%
- Main DC opex (49 heads, 1 shift): **rent 30% + salaries/SI 29% + outbound transport 20% = ~80%**; electricity 6%, outsourced security 6%, MHE rental 4%. Holding cost of inventory ≈ **26%/yr of value** (capital 11%, housing 6%, handling 3%, labor 3%, pilferage/obsolescence 3%).

### Where a 3PL actually makes money
- **Storage arbitrage + handling markup = profit center; last-mile = cost center.** Sublease space at **110,000 VND/m²/mo** vs own-cost ~100k + 6–8% mgmt fee; handling **30,000 VND/pallet** in/out or **1,500 VND/case**; storage **3,000–3,500 VND/pallet/day**. A storage-heavy deal (Vinamilk, 5,000t/mo) ran **77% gross margin**. 3PL labor rebilled hourly ~3–4× internal cost (DC mgr 218,750 / forklift 56,250 / staff 50,000 VND/hr).
- **Freight is zoned**, not blended: ~**280,000 VND/ton zone-1, 350,000 zone-2, +60,000/extra drop** (1.8–2t trucks); motorbike last-mile ~10,000 VND/order.

### Unit economics + the hard breakeven volume gate
- **Sub-DC breakeven is a volume gate: ≥5 tỷ VND/mo revenue at 5% margin (≥3 tỷ at 5.5%).** Below it the unit loses money regardless of price. Log-cost/sale falls **6.21% → 4.03% as volume rises 3→10 tỷ**, almost entirely **labor dilution (3.43%→1.61%)** — storage + transport ratios are flat. Hub opex target ≈ **3.5% of GMV**; whole-network logistics cost ≈ **7% of GMV**.
- **KPI tree (cold-chain-specific):** In-full ≥95%, On-time ≥98%, Inventory accuracy ≥99.98%, **temperature-compliance and spoilage write-off (tỷ lệ hủy) as first-class KPIs**, operating cost governed as a **hard %-of-revenue cap (≤2.2%)** — not an absolute budget.
- **Modeling rule:** cost/order is NOT constant — there's a hard sub-scale volume gate; profit comes from storage not last-mile; temperature + write-off are core KPIs.

---

## G. DC AUTOMATION / WAREHOUSE BUILD CAPEX — the quote is not the cost

> Source: Saigon Co-op automated DC project (Hiệp Phước), Daifuku ASRS quotes + cycle-time + labor-calc + total-investment (2015-17, FX 22,500 VND/USD).

- **ASRS crane/throughput sizing is deterministic, not "pallets/hr ÷ rated speed":** crane count = **Σ(cycle-time × move-mix) ÷ (3600s × 80% utilization cap)**. Measured move cycle times 38–173s gave 62,221 crane-sec/hr → **18 cranes (2020) → 22–26 (2025)** at ~1,033 pallets/hr face, 16h-in/22.5h-out, **peak = 1.3× average**.
- **Demand driver was pure store-count growth (159→476 stores), ZERO same-store-sales**, × 1.3 peak × 70–90% DC-capture. Capacity = stores × cases/store × ABC-mix × DC-vs-DSD × peak — change one input, the whole crane count and mezzanine area move.
- **ABC tiering drives automation allocation:** fast SA/A/B SKUs → ASRS case-pick; slow C/D/E (21–25 inventory-days) → shelf/drive-in rack. Automating the slow tail (Xact 9,982 SKUs vs Daifuku 1,807) explodes the rack/crane count — automate the fast movers, not the tail.
- **The firm quote is NOT the capex.** Daifuku's firm ¥2.5–2.9B (~$24–28M) quote **ZEROED the racking + WMS software + WMS hardware** that the $21.78M–$30M planning version had included, and **explicitly excludes VAT, Foreign Contractor Tax, import tax, WMS, reach trucks, pallet movers, and consumables** — SMT trays alone 12,500 × 4.5M VND = ~56 billion VND; 50,000 pallets. Anchoring to a vendor MHE quote understates true capex **15–40%**.
- **High-bay ASRS construction carries a ~37% per-m² premium** (32T/m² @24m vs 5T/m² @12m zone); piling alone 350–420 tỷ. WMS is a **separate $2.5–4M procurement** (ERP↔WMS↔WCS↔PLC integration risk) the MHE quote pushes out of scope.
- **No clean automation payback existed:** the labor sheet only **sized the manual baseline (~210–280 operators/hr at 0.85 availability)** to be displaced — the build-vs-manual NPV bridge was **never actually computed**. If a model shows a tidy ASRS payback, it invented it.
- **Soft-cost layer adds 4–6%+ of works:** foreign program-mgmt (Xact ~$4.35M / 2.5yr, day rates $2,750–4,500), FIDIC design consultants (AECOM C&S $470K + Arch/M&E/QS), VN statutory soft-costs ~3.4% of construction, "facilitation" 15% of the technical-design fee, plus FCT/withholding on every foreign invoice. FS total **≈1,481 tỷ VND ($66M)** = works 970 + equipment/WMS 511.
- **Modeling rule:** for any automated-DC/fulfillment capex, (1) size throughput by cycle-time×mix÷util, (2) anchor demand to the real driver (store/order count, not SSS), (3) automate fast-movers only, (4) treat the vendor quote as a floor and add WMS + tax + consumables + civil premium + soft-costs, (5) if claiming automation payback, show the manual-baseline NPV bridge or don't claim it.

---

## H. S&OP / FORECAST / INVENTORY — demand is a distribution, not a number

> Source: Grove S&OP deck (SCM doctrine) + KPI files.

- **Two-thirds of sales forecasts miss by >25%.** Model demand as a distribution with a service-level decision, not a point estimate. Safety stock sized at **95% service level (z = 1.65)**.
- **Total supply-chain cost bands (% of sales):** good **<8.5%** · average **8.5–11.7%** · bad **>11.7%**. DIFOT good >94% (avg 88–94%); in-full >97%; on-time >97%; cash-to-cash <46 days good; finished-goods stockturns >24 good / <11 bad.
- **Perishable = newsvendor:** overstock → destroy, understock → lost sale. The availability-vs-wastage trade-off is the core tension; a fixed demand number hides both tails.

---

## REGULATORY GATE (licensed cold-chain / pharma)

- **GSP/GDP pharma cold-chain is gated by HIRING, not the building:** responsible person needs a drug-trade practice certificate + pharmacy bachelor's; QC = university pharmacist; warehouse keeper ≥ secondary pharmacist. Plus a temperature-mapped GSP chamber (≥30m²/100m³, <30°C never >32°C, RH <75%, logger ≥1 reading/30min, auto SMS alarm, segregated quarantine zones) + a full SOP/QMS. **Multi-month fixed-cost gate before the first licensed case ships** — never model licensed revenue on day 1.

---

## I. RETAIL SKU VELOCITY / ABC / CATEGORY MIX — the real shape of an assortment

> Source: Saigon Co-op DC Alignment data pack (~2014-15), a real ~60,000-active-SKU grocery distribution center: PO + transfer history (~15M rows / 18 months), slotting template (SAT, 39,811 DC SKUs), throughput, sales-by-chain, store-volume. The single best ground-truth on how a retail assortment actually behaves.

### Velocity Pareto is FAR more extreme than 80/20
- **~0.3% of SKUs (125 pallet-pick items) = 46.5% of cube volume.** The fastest **~5% of SKUs carry ~95% of pick volume.** Conversely the slowest **~50-54% of SKUs (piece/shelf-pick) carry only 2-5% of volume.**
- A handful concentrate everything: **50 SKUs ≈ 34% of total throughput**; the single biggest SKU alone ≈ 7-11% of its channel's volume.
- **Pick-tier cut-points (real):** Pallet-pick ≥10 pallets/day or ≥1 pallet/orderline (≈54 SKUs) · Carton-pick ≥2 cartons/orderline (≈2,342) · Piece-pick = everything else (≈32,426). Only ~3,000 of ~35,000 pick-SKUs move fast.
- **Modeling rule:** never assume a smooth velocity curve. A retail/distribution model lives or dies on the top few % of SKUs; the long tail is volume-trivial but cost-heavy. "Average SKU economics" is meaningless — model the head and the tail separately.

### The slow / dead tail is huge and inventory-expensive
- **2,634 SKUs were ordered on exactly ONE day in a whole year** (<0.5 units/day) — effectively dead stock still occupying slots. The shelving tier = **20,068 SKUs (50% of catalog) holding only 2.3% of volume.**
- **Velocity-based stock-on-hand days (real design):** slowest **20 days** · medium **15** · fast **7** · very-fast **2**. The slow tail carries the MOST inventory-days per unit of sales. The consultant explicitly rejected the retailer's flat days-of-inventory: *"otherwise the DC will be huge with tens of thousands of pallets more from just a couple of SKUs."*
- **Modeling rule:** slow-movers are doubly punitive — trivial sales AND the longest inventory carry. SKU rationalization frees disproportionate working capital + space (cutting ~30% of SKUs cut OOS ~50% in trials, §A).

### Category (ngành hàng) mix — SKU count ≠ volume
| Category | % of SKUs | % of volume |
|---|---|---|
| Thực phẩm công nghệ (processed food + bev) | 17% | **53%** |
| Hóa phẩm (HPC / home + personal care) | 13% | **31%** |
| Đồ dùng (housewares/durables) | 20% | 6% |
| May mặc (garment/apparel) | 7% | **0.3%** |
| New/uncategorized | 42% | 9% |
- **Food + HPC = ~30% of SKUs but ~84% of volume.** Garment = 7% of SKUs, near-zero throughput (slow, bulky-by-count, low-velocity). Velocity is a property of the **category**, not just the SKU.
- **COGS per pallet by category (VND m):** Dry food 6.08 · Haba/HPC 13.53 · Household 4.78 · Garment 6.29 — value density varies ~3×, so cube-based and value-based ABC give different answers.
- **Modeling rule:** assortment economics are category-shaped. A food/HPC-heavy catalog is a few fast SKUs carrying everything; a housewares/garment catalog is a vast slow tail. Tier ops effort + SOH-days + slotting by category, not uniformly.

### SKU master reality + data quality
- ~**60-66k active SKUs**; only ~39,811 worth centralizing in the DC. **Carton dimensions physically measured for only 8,770 of ~65,000 SKUs** — the rest imputed by department average. **305 high-volume SKUs had NO carton size at all** (top one: 10M units ordered, dimension `#N/A`). Dimensions stored as text, mixed units (mm/cm/dm), comma-decimals — real cleanup burden.
- Pack-qty clusters: 27/case → 13,741 SKUs; 10/case → 11,926. Throughput computed on **ordered qty ≈ 40% above received qty** — order data overstates true flow.
- **Modeling rule:** master-data quality is itself an operational cost + risk. A distribution/retail model that assumes clean SKU dimensions, pack sizes, and velocity is modeling a fiction the real data never provides — budget for data cleanup + imputation error.

### Flow shape confirms the logistics anchors (§C, §F)
- **Throughput (design yr):** ~75,756 orderlines/day · ~12,293 pallets/day · ~772k cartons/day · 81,431 pallet positions. Growth 2.21× over 5yr + 20% design buffer. Receiving ~1,857 pallets/day avg, 4,636 peak; ~208 inbound trucks/day.
- **Outbound truck mix by lane (confirms §C):** dense **metro = small 2T trucks (66%)**; long-haul **province = full 14T loads (42%)**. Small-truck fragmentation is structural to dense last-mile.
- **Channel (real ramp):** through-DC 55%→90% over a decade; cross-dock 15%→45%; of DC flow ~65% pick / 35% cross-dock. **Piece-pick SKUs must NOT be cross-docked** (forces costly piece-work at vendor sites) — only fast full-pallet/carton SKUs cross-dock.
- **Sales by format:** supermarket (Co.opmart) ≈ 89% of volume today vs hyper 4% / convenience 7%; a single super/hyper carries ~**100× the cube of a convenience store**. Format mix, not store count, drives where the volume is.
- *Caveat: sales + store-volume figures are the retailer's 10-yr forward plan, not actuals; the 55%→90% DC-penetration ramp is a consultant assumption. Velocity, slotting, inventory snapshots, and transport records ARE real operational data.*

---

## J. LABOR / HEADCOUNT / STAFFING COST — SOP drives FTE, FTE drives payroll (the line models invent or omit)

> Headcount is NOT a guess or a flat % of revenue. It is **derived bottom-up from the SOP**: each process step has a volume driver and a productivity rate → FTEs. Supervisors and support are layered on by span-of-control. Then each role is costed at a **fully-loaded** rate. This is the engine behind smell-test 5b ("payroll < 12-15% of revenue = understaffed"). Build it in step 15.5.

### Direct vs Indirect labor — the split that decides the cost structure
- **Direct (touch/variable) labor** scales with volume: store cashiers, pickers/packers, drivers/shippers, warehouse receivers + QA-graders, production-line operators, merchandisers. Model as `volume ÷ productivity-rate ÷ shift-hours × shifts × utilization-buffer`.
- **Indirect (overhead/fixed-ish) labor** scales with org size, not volume: supervisors, shift leads, QA/QC, planners (demand/S&OP), warehouse/store managers, admin/HR/finance/IT, sales-ops. Model by **span-of-control ratios** on top of the direct base + fixed management layer.
- **Rule of thumb split:** in a labor-heavy retail/3PL operation, direct ≈ 60-75% of headcount, indirect ≈ 25-40%. If a model shows indirect <15% it has hidden the supervision/QA/planning layer; if direct is absent it is modeling a ghost operation.

### Productivity rates (units per FTE — for SOP→FTE conversion; cross-ref §E)
- **Warehouse picking:** ~**15 orderlines/hr single-item**, ~**60 cartons/hr case-pick**, full-pallet much higher. Piece-pick is the labor sink.
- **Receiving / QA-grading line (perishable):** labor-heavy — ≥10 samples/container, brix/firmness cut-test, hand-sort A/B/C/destroy; **seasonal temp-sorter buffer 30→80 heads** at peak (§E). Receiving is a processing op, NOT a scan.
- **Store cashier:** throughput-driven (transactions/hr × peak-hour concentration); staff to the **peak hour**, not the average, then a coverage buffer for breaks/shifts (≈1.3-1.5× the bare FTE).
- **Last-mile shipper:** drops/day by zone density (dense metro motorbike vs province); multi-drop fragmentation (§C) lowers drops/hr.
- **Span-of-control:** ~**1 supervisor : 8-15 direct** (tighter for QA/cold/regulated, looser for routine). 1 site/store manager per location; planners ~1 per DC + 1 demand planner per ~major category cluster.

### Fully-loaded cost — the multiplier models forget (Vietnam)
- **Gross→loaded multiplier ≈ 1.22-1.35× base salary.** Employer statutory burden on gross (VN): **BHXH 17.5% + BHYT 3% + BHTN 1% = ~21.5%** (employer side; employee pays a further ~10.5% withheld, not an employer cost). Add **13th-month salary (+~8%)**, plus variable: bonus/KPI, lunch/shift/uniform allowances, recruiting + training + turnover replacement, PPE, parking/transport.
- **Shift coverage:** a 24/7 or 2-3 shift operation needs **~4.2-4.5 FTE per "seat"** (shift rotation + leave + absence), not 1. Cold/night work carries a premium.
- **Peak/seasonal:** Tết and promo peaks (§A, §C) need temp labor at premium rates — model a separate peak headcount line, not an annualized average.
- **Turnover:** front-line retail/warehouse turnover is high (often 30-60%/yr); rehire+retrain is a real recurring cost line, not one-time.

### Modeling rules
- **SOP first, headcount second, cost third.** Never input "payroll = X% of revenue" as a primary. Derive FTE from process volumes, then cost it, then check the resulting % against the 12-15% smell-test (5b) — if far off, the SOP or the rates are wrong.
- **Direct labor is variable** → it belongs in COGS/contribution and flexes in the bear case (lower volume = fewer pickers, but step-fixed: you can't shed a half-shift). **Indirect labor is fixed** → it must be carried at low volume and is what kills sub-scale operations (the breakeven volume gate, §F, is largely an indirect-labor-absorption problem).
- **Sub-scale trap:** below the breakeven volume gate, indirect labor (managers, planners, QA) cannot be amortized → cost/unit explodes. A sub-DC at <5 tỷ/mo (§F) loses money largely because the fixed supervision/admin layer can't be spread.
- Tag every salary `[benchmarked: market comp source]` or `[assumed: basis]` (rule from 16.5). Invented salaries are the #1 payroll-understatement cause (real run: payroll modeled 6× too low → fake 168% IRR).

---

## CROSS-CUTTING META-PRINCIPLE

> In retail / FMCG / distribution / perishable, **margin is made or lost in EXECUTION — availability (OSA), cost-to-serve (DPP), loss (shrink/decay/write-off), fill-rate, flow-speed, warehouse-grading yield, and breakeven volume density — and in cross-party process integration, NOT in the buy-price/sell-price spread.** A model that reasons only about the buy/sell margin and ignores the execution layer is fiction. The unit economics live in the operational layer, which is largely invisible on a standard P&L. Three recurring traps from real ventures: (1) **grade-and-shrink waterfall** collapsed into one margin; (2) **capex anchored to a vendor quote** that excludes WMS/tax/consumables/soft-costs; (3) **automation payback asserted** without the manual-baseline NPV bridge.
