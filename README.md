# Business Research Skills

A 28-skill analytic suite + orchestrator (`/business-research`) for Claude Code. Turns any complex business question — M&A target, market entry, new venture, carve-out, turnaround, GTM, pricing reset — into an IC-grade HTML memo with verdict, kill-shot conditions, and joint-probability check. Includes a 5-skill **DEAL SPINE** (valuation · due-diligence · capital-structure · PMI · deal-structuring) that activates for M&A / deal-eval / carve-out / recap.

Built 2026-06-06 to compress the McKinsey/BCG/Bain-style problem-solving stack into a single, reproducible loop. Stress-tested on a real Saigon Co.op logistics carve-out engagement.

---

## What you get

**1 orchestrator + 28 analytic skills**, organized in 7 phases with hard halt gates. The 5 DEAL SPINE skills (★) activate only for M&A / deal-eval / carve-out / recap requests.

| Phase | Skills | Purpose |
|-------|--------|---------|
| 1 — Diagnose | `problem-framing`, `situation-assessment`, `assumption-audit` | Kill bad framing before any analysis |
| 2 — Landscape | `market-mapping`, `value-chain`, `market-sizing`, `opportunity-mapping`, `competitive-intelligence` | Where value pools sit |
| 3 — Decision | `systems-thinking`, `decision-analysis`, `option-generation` | Force structured choice under uncertainty |
| 4 — Customer-Economics | `customer-segmentation`, `profit-pool-analysis`, `value-based-pricing` | Who pays, why, how much |
| 5 — Operate-Risk | `operating-model-design`, `risk-management`, `financial-modeling`, ★`valuation-engine`, ★`due-diligence-framework`, ★`capital-structure-design` | Can we build/run it · what's it worth · how's it funded |
| 6 — Positioning-GTM | `go-to-market`, `value-proposition`, `category-design` | How it reaches market |
| 7 — Execute-Align | `stakeholder-alignment`, `execution-monitoring`, `negotiation-strategy`, ★`pmi-integration`, ★`ma-deal-structuring` | Will it actually happen · integrate · structure terms |

**DEAL SPINE (★)** answers what the generic loop never asked: *what's it worth* (`valuation-engine` — DCF + comps + anti-overpay ceiling), *are the books real* (`due-diligence-framework` — 5-lens DD → price/terms/walk-away), *how is it funded + what does equity earn* (`capital-structure-design` — Sources&Uses + WACC + cap-table + DSCR + IRR), *will integration capture the synergy* (`pmi-integration` — IMO + 100-day), *what terms* (`ma-deal-structuring` — structure + reps/escrow/earn-out/CP). Adds two halt gates: 5c anti-overpay, 5d financing-reality. Benchmarked against `deal-benchmarks.md`.

**Orchestrator** (`business-research`) chains the steps in sequence, enforces halt gates, synthesizes an IC-grade HTML memo with:
- GO / PIVOT / DEFER / NO-GO verdict
- 3 kill-shot conditions (what would flip the verdict)
- Joint probability of all GO conditions holding, adjusted for correlation
- Disconfirming-evidence ledger
- 30-day next-actions plan

---

## Install

### Option A — install all 29 skills globally

```bash
git clone https://github.com/VuTran1810/business-research-skills.git
cd business-research-skills
bash install.sh
```

This copies each skill to `~/.claude/skills/<skill-name>/SKILL.md` (Windows: `%USERPROFILE%\.claude\skills\`).

### Option B — install only the orchestrator + selected skills

```bash
cp -r skills/business-research ~/.claude/skills/
cp -r skills/problem-framing ~/.claude/skills/
# ...etc
```

Note: the orchestrator depends on the core analytic skills being present (the 5 DEAL SPINE skills load only for M&A/deal requests). Partial installs will halt at the first missing required skill.

### Option C — project-scoped (per-repo)

```bash
mkdir -p .claude/skills
cp -r path/to/business-research-skills/skills/* .claude/skills/
```

---

## Use

```
/business-research <topic>
```

Examples:

```
/business-research Should we acquire Bánh Mì Đáng Tâm chain (12 locations, $3.2M ask)?
/business-research Market-entry: regenerative cacao brand into Toronto Y1
/business-research Carve-out: logistics arm of a $4B Vietnamese retail co-op
/business-research Pricing reset for a B2B SaaS losing on win rate
```

The skill prompts for intake (decision-forcing question, capital at risk, timeline, stakeholders, output format), then runs the 7-phase loop. Each phase's halt gate is a real stop, not advisory.

### Halt-gate override

```
/business-research <topic> --continue-past-gate <N>
```

When a gate is overridden, the verdict is capped at PIVOT or DEFER (never GO), and the failed gate is logged in the memo with `P=0` applied in the joint-probability calculation.

---

## Output

Default deliverable: `C:/Users/<user>/<topic>_business_research.html` — IC-grade memo, 12-18 sections, 80-150 KB.

Per-skill artifacts are also saved at `C:/Users/<user>/business-research/<topic>/NN_<skill>.md` for audit and rerun.

---

## Design principles

These skills were built deliberately as **investigations, not interventions** — they frame, structure, and stress-test, but do not pretend that a clean framework replaces judgment.

Five anti-patterns the orchestrator is built to resist:

1. **Skill-stacking without synthesis** — 23 reports is not a decision.
2. **Anchored verdict** — Phase 1 hypothesis becomes the answer.
3. **Averaging contradictions** — Market sizing says $50M, profit pool says $5M margin → resolve, don't average.
4. **Joint probability as product of marginals** — correlated risks compress joint upside.
5. **GO verdict with no kill-shot conditions** — if nothing would flip you, you didn't think hard enough.

---

## Compatibility

- Claude Code (CLI, desktop, web, IDE extensions)
- Anthropic Claude API via the Skills feature
- Tested on Claude Opus 4.7 and Claude Sonnet 4.6

---

## License

MIT — see [LICENSE](LICENSE). Use, fork, modify freely. Attribution appreciated, not required.

---

## Credits

Authored by [@VuTran1810](https://github.com/VuTran1810). Inspired by McKinsey 7-step problem-solving, BCG strategy frameworks, the Heath brothers' decision-making research, and Roger Martin's *Playing to Win*.

If the orchestrator catches a kill-shot before you commit capital, the skills paid for themselves.
