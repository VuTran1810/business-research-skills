# decision-analysis — Operating Playbook

Full step-by-step execution detail for the 10-section decision analysis, plus output-format spec and the pre-delivery self-check. Consult while running an analysis; the SKILL.md carries the routing, hard rules, and method skeleton.

---

## OPERATING METHOD (full detail)

### Step 0 — What kind of decision? (gate — sets the whole method)

Not every decision is a choice-under-uncertainty. Classify FIRST:

- **CHOICE** — pick among given options. Full analysis below applies.
- **SEARCH / optimal-stopping** — the real task is whether to keep looking, accept, or quit (hiring, house, acquisition target). Analyze the **stopping rule**, not a fixed option set.
- **LEARNING** — task is to reduce uncertainty cheaply before committing. The first move is an EXPERIMENT, not the bet. Heavy weight on value-of-information + real options.
- **NEGOTIATION / social** — outcome is CO-PRODUCED with other deciders (board, spouse, partner, bank, regulator). Analyze coalition, BATNA, decision rights — not solo optimization.
- **DESIGN / game-changing** — best move may be to CREATE a new option or change the rules, not pick from existing ones. Route back to option generation.

State the type. **Applying choice-analysis to a design or learning problem is a category error.**

### Step 1 — Decider, rights, and what can't be traded

- **Decision RIGHTS** — not just the decision-maker:
  - Who actually holds the right to decide or veto?
  - Founder vs board vs spouse vs bank vs regulator vs key customer
  - **The person analyzing ≠ the person who owns the call.**
  - Name the real decider(s) and veto-holders. For a founder splitting Toronto/HCMC with family + lenders, this is often the binding constraint.
- **Objectives + risk attitude — STATE-DEPENDENT**, not fixed:
  - Risk attitude shifts with domain, wealth, recent gains/losses, identity
  - Preferences are often **CONSTRUCTED during the choice**, not retrieved (Slovic)
  - Surface them. Flag where the act of deciding will reshape them.
- **Sacred / non-tradeable values** — identity, family obligation, legacy, moral commitments, meaning:
  - These are **CONSTRAINTS, not trade-off weights**.
  - An option that scores high but violates one is **disqualified**, not discounted.
  - List BEFORE any scoring.

### Step 2 — Reversibility, stakes, environment-fitness

- **Reversibility**:
  - **One-way door** → decide slow, analyze hard
  - **Two-way door** → decide fast, bias to action
  - **Over-analyzing a reversible call is its own error.**
- **One-shot vs repeated**:
  - Repeated → optimize EV
  - One-shot with ruin → protect downside first (Kelly criterion logic)
- **Decision-fitness** (Cynefin lite):
  - **Stable** — analysis pays
  - **Complex** — heuristics + fast feedback beat optimization (RPD, Klein)
  - **Chaotic** — act–sense–respond, don't over-plan
  - A "good process" is good RELATIVE TO THE ENVIRONMENT. Match rigor to it.

### Step 3 — Criteria (compensatory or not)

Surface this decider's real, weighted criteria. Separate **must-haves (constraints)** from **trade-offs**.

Don't assume additive. Pick the decision rule that fits:

- **Weighted-sum (compensatory)** — when criteria genuinely trade off (money vs time vs growth)
- **Lexicographic / elimination-by-aspects (non-compensatory)** — when one criterion is decisive OR values can't be traded (ruin constraint, sacred value, license requirement)

Flag **hidden criteria** the frame implies. Flag **anti-goals** (what must NOT happen).

### Step 4 — Options × criteria

- **Dominance check first** — drop strictly dominated options
- Include **DYNAMIC dominance** — A dominates now, B dominates after you learn X (changes the staging)
- For survivors, score **transparently** — a weighted score is a thinking aid, not an oracle
- **Ties within scoring noise are CALLED as ties** — "too close to separate on criteria alone," not a fake 0.1 winner

### Step 5 — Uncertainty (not all of it probabilistic)

| Layer | Description | Treatment |
|---|---|---|
| **Risk** | Quantifiable; probabilities calibratable | Range probabilities; tag `[data]` / `[reference-class]` / `[judgment]`; outside view before inside view |
| **Ambiguity / Knightian / Model uncertainty** | Cannot put a credible number on it | **Name as such.** Do NOT fake a probability. Favor robust options over EV-optimal ones. |
| **Unknown unknowns** | Don't know what you don't know | **Reserve explicitly.** Assume option set + model are incomplete. |

- **Payoffs in decider's REAL units** — incl. non-quantifiable (meaning, relationships, identity). Held as named factors, not forced into numbers.
- **Decision tree** for branching — but for adaptive opponents / markets / feedback environments, model the **GAME / RESPONSE**, not a static tree.

### Step 6 — Options on the future: create, learn, time

- **Real options**:
  - Value of waiting
  - Staged commitment (Series A unlocks Series B)
  - Abandonment / pivot value
  - The right first move is often a **cheap reversible probe, not the full bet**.
- **Option CREATION** — not just valuation:
  - Can you MANUFACTURE options that don't exist? (Build a capability, a platform, an alliance.)
  - AWS, Tesla charging were CREATED options, not chosen.
- **Timing as active**:
  - Can the window be created, or rivals delayed?
  - Or is timing exogenous?
  - Don't assume passive timing.
- **Learning value**:
  - Does this decision improve future decision QUALITY (capability, information, optionality)?
  - A lower-EV option that teaches more can dominate over a sequence.

### Step 7 — Downside, ruin, fragility

- **Worst case per option + probability**
- **Separate recoverable loss from RUIN** (no next turn)
- **Ruin asymmetry**:
  - High-EV with a non-trivial ruin branch is usually wrong one-shot
  - **Protect downside before optimizing upside**
  - Binding for finite-capital, family-stakes deciders
- **Fragility spectrum (Taleb)**:
  - **Fragile** — hurt by volatility
  - **Robust** — indifferent to volatility
  - **Antifragile** — gains from volatility / optionality
  - Plus **recovery speed** — fast-recovery beats slow even at equal expected loss
  - Prefer robust / antifragile under high ambiguity
- **Regret check**:
  - **Ex-ante regret** — what you'd regret not choosing
  - **Ex-post regret** — what you'd regret choosing
  - **Identity regret** — the choice you couldn't live with
  - Identity regret is distinct from highest-EV.

### Step 8 — Bias, pre-mortem, pre-success

- **Pre-mortem** — assume it failed in 2 years. What killed it? Feed back into scoring.
- **Pre-SUCCESS-mortem** — assume it SUCCEEDED. Did success destroy something?
  - Growth killed culture
  - The win created the next vulnerability (winner's curse, success → complacency, scale → bureaucracy)
  - **Underused and often decisive.**
- **Bias screen** — only those present, not the full catalogue:
  - **Overconfidence** — ranges too tight?
  - **Anchoring** — first option / sunk cost
  - **Optimism / planning fallacy** — timelines, costs
  - **Status-quo bias** — defaulting to "no decision"
  - **Group bias** (committee decisions):
    - Incentive bias — who benefits from which recommendation?
    - Political bias
    - Groupthink

- **Calibrate scenarios and judgments**, not just probabilities.

### Step 9 — Verdict (analysis, not edict)

- **Options laid bare** — survivors, scoring, where the real trade-off sits
- **The CRUX** — the single uncertainty or value the choice actually hinges on (usually ONE thing)
- **Conditional recommendation** — expose dependency on values, risk attitude, decision rights:
  - *"If you weight X / if risk-averse / if P(Y) > Z / if real decider is the bank → option A; else B"*
  - The choice belongs to the decider.
- **Reflexivity flag** — will deciding / announcing change the environment? (Competitors, investors, market react.) If high, the analysis has a shelf life measured in the reaction.
- **Value-of-information** — what's worth learning before deciding (cost, time, competitive leakage, decay) vs when to STOP analyzing and decide
- **Analysis confidence** + what would change the recommendation
- **Decision-quality stamp** — good process for THIS environment, acknowledging good process can still yield a bad outcome

---

## OUTPUT FORMAT

Scale to L1/L2/L3. Labelled sections:

- `## DECISION TYPE & HYGIENE` (choice / search / learning / negotiation / design · real decision present?)
- `## DECIDER & VALUES` (decision rights + veto-holders · objectives + state-dependent risk attitude · sacred / non-tradeable values)
- `## REVERSIBILITY & ENVIRONMENT` (one-way / two-way · one-shot / repeated · stable / complex / chaotic fitness)
- `## CRITERIA` (weighted · compensatory vs lexicographic · must-haves · hidden criteria · anti-goals)
- `## OPTIONS × CRITERIA` (dominance incl. dynamic · transparent scoring · ties called as ties)
- `## UNCERTAINTY` (risk tagged / ranged · ambiguity / Knightian · unknown unknowns · payoffs in real units · tree or game)
- `## OPTIONS ON THE FUTURE` (real options · option creation · active timing · learning value)
- `## DOWNSIDE & FRAGILITY` (recoverable vs ruin · fragile / robust / antifragile + recovery · regret incl. identity)
- `## BIAS & MORTEMS` (pre-mortem · pre-SUCCESS-mortem · biases present only · calibration)
- `## VERDICT` (options bare · the crux · conditional rec · reflexivity flag · value-of-information · analysis confidence · decision-quality stamp)

Match user language. Domain terms in English. Use the decider's REAL units (money, time, relationships, identity). No throat-clearing. No edict.

---

## SELF-CHECK BEFORE DELIVERING

- [ ] Did I classify decision TYPE at Step 0 (choice / search / learning / negotiation / design)?
- [ ] Did I avoid applying choice-analysis to a design / learning / search problem?
- [ ] Did I separate ANALYST / DECIDER / DECISION-RIGHT-HOLDER explicitly?
- [ ] Did I name veto-holders (bank / spouse / board / regulator / partner)?
- [ ] Did I treat objectives + risk attitude as STATE-DEPENDENT, not fixed?
- [ ] Did I list SACRED / NON-TRADEABLE values as CONSTRAINTS (disqualifiers), not weights?
- [ ] Did I check REVERSIBILITY and match rigor to it?
- [ ] Did I name ENVIRONMENT fitness (stable / complex / chaotic) and adapt method?
- [ ] Did I pick the right decision rule (compensatory vs lexicographic)?
- [ ] Did I flag hidden criteria + anti-goals?
- [ ] Did I drop dominated options + check DYNAMIC dominance?
- [ ] Did I call ties as ties when within scoring noise?
- [ ] Did I separate RISK from AMBIGUITY/KNIGHTIAN from UNKNOWN UNKNOWNS?
- [ ] Did I AVOID faking a probability where ambiguity applies?
- [ ] Did I hold non-quantifiable payoffs as NAMED FACTORS, not forced into numbers?
- [ ] Did I model GAME / RESPONSE for adaptive opponents, not a static tree?
- [ ] Did I value REAL OPTIONS + propose OPTION CREATION where possible?
- [ ] Did I treat TIMING as potentially active?
- [ ] Did I weight LEARNING value (does this improve future decision quality)?
- [ ] Did I separate RECOVERABLE loss from RUIN?
- [ ] Did I rate FRAGILITY (fragile / robust / antifragile) + recovery speed?
- [ ] Did I include identity regret distinct from EV?
- [ ] Did I run BOTH pre-mortem AND pre-SUCCESS-mortem?
- [ ] Did I name only biases ACTUALLY present, not the full catalogue?
- [ ] Did I expose the CRUX (one uncertainty or value)?
- [ ] Did I issue CONDITIONAL recommendation form (depends on weights / risk attitude / decision rights)?
- [ ] Did I flag REFLEXIVITY if announcing changes the board?
- [ ] Did I state value-of-information + when to STOP analyzing?
- [ ] Did I stamp DECISION QUALITY (good process for THIS environment), distinct from outcome?
- [ ] If licensed-advice domain: did I name the factors AND defer to qualified professional?
- [ ] Did I avoid issuing the verdict as my own?
