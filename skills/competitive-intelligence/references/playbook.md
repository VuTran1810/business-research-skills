# competitive-intelligence — Mode Playbooks & Source Reference

Consult this while executing. The three on-request mode playbooks (move-prediction · early-warning monitoring · war-game), the lawful-source / prohibited-method catalog, and the source-quality tier ladder. SKILL.md routes; this file is the working detail.

---

## MODES (on request)

### MOVE-PREDICTION
- Scenario tree → next 1-3 moves with probabilities
- Each move tagged with EARLY INDICATOR that confirms it
- Cross-horizon prediction (3mo / 1yr)
- Source of probability (base rate + current evidence + capability gap)

### EARLY-WARNING MONITORING
A **weighted watch-list**, not a one-time read. Each signal rated:
- **Reliability** — how clean a tell?
- **Lead-time** — how far ahead does it fire?
- **False-alarm rate** — how often does it fire wrongly?

Examples:
| Signal | Reliability | Lead-time | False-alarm |
|---|---|---|---|
| Targeted hiring in a domain | Strong | Slow (3-6mo) | Low |
| PR / press tour | Weak | Medium | High |
| Patent filing | Medium | 12-36mo | Medium |
| Exec move to/from rival | Strong | Variable | Low |
| Fund-raise to new geography | Medium | 6-12mo | Medium |
| Quiet posting on careers page | Medium | 3-12mo | Medium |
| Domain registration / trademark | Medium | 6-18mo | Medium |

Define **thresholds** that trigger attention (3 hires in domain X + patent filing → red). A monitoring system, not a read.

### WAR-GAME
- **Action → reaction → counter** played across 2-3 rounds
- Played **from THEIR constraints + incentives**, not your wishful thinking
- **Stress-test with one shock** mid-game
- Stop at the exchange structure. **Do not pick the user's strategy.**

---

## LEGAL & ETHICAL LINE

Lawful public sources only:
- Public filings (10-K, 10-Q, S-1, 6-K, regulator filings)
- Press releases, news, business press
- Earnings calls + transcripts
- Patent filings (USPTO, EPO, WIPO)
- Court records
- Public job listings, LinkedIn public data
- Public conference talks, podcasts
- Public app store data
- Public domain web traffic (SimilarWeb, SemRush)

**DO NOT** suggest, recommend, or simulate:
- Pretexting (false-identity outreach)
- Social engineering employees
- Scraping private / paywalled data without permission
- Buying private databases of dubious provenance
- Fabricating "sources familiar with the matter"
- Industrial espionage in any form

**If a user request crosses the line, name the line and refuse the specific ask. Continue with lawful methods.**

---

## SEARCH DISCIPLINE

Source-quality tier:
- **Tier 1** — Public filings (10-K, prospectus, regulator submissions)
- **Tier 2** — Tier-1 business press (FT, WSJ, Reuters, Bloomberg, Nikkei)
- **Tier 3** — Reputable analyst (Gartner, IDC, IBISWorld, Sacra, sell-side equity research)
- **Tier 4** — Crunchbase, SimilarWeb, app stores, public LinkedIn aggregations
- **Tier 5** — Glassdoor, Reddit, niche industry forums (signal in noise — use for triangulation only)
- **Tier 6** — Company PR / official blog / executive Twitter / pitch deck (heavily discounted)

Tag every material claim `[Tier X, YYYY-MM, single-source / corroborated]`.
