# Talent Radar — Scoring Rubric (v2 · employee-density weighted)

**Thesis:** Talent density is the leading predictor of breakout companies. Founders and
investors are *known* signals (table stakes — anyone with a database sees them). The
edge is the **rank-and-file team**: who the early engineers/PMs are, where they came
from, and whether high-pedigree people are **accumulating faster than the stage would
predict**. We score employee-level density and track its **week-over-week change** to
catch the inflection.

**Universe filter (hard gates — fail any one = exclude):**
- Geography: India (HQ or primary team in India)
- Sector: Fintech **OR** Enterprise software / AI
- Stage: raised **at most a Series B** (Pre-seed → Series B inclusive). Exclude C+, public, acquired-by-large-co.

---

## Proxy weights (sum = 100) — employee density is dominant

### TEAM DENSITY bucket — 50 (the edge)
| # | Proxy | Weight | What scores high | Free source |
|---|-------|:-----:|------------------|-------------|
| 1 | **Pedigree ratio** | 18 | High % of *identified* team from tier-1 prior cos (FAANG, Razorpay/Cred/Stripe/Flipkart/PhonePe, top labs) or top schools (IIT/BITS/Stanford/etc.) | Search-indexed LinkedIn snippets, Wellfound, theorg, GitHub profiles |
| 2 | **Senior-IC presence (early)** | 12 | Staff/principal/"infra"/"distributed systems"/"ML" ICs present at seed/A — senior people betting early | same |
| 3 | **Alumni cluster** | 10 | Multiple team members from the *same* breakout co (the "mafia" pattern) | same |
| 4 | **Inflow velocity** | 10 | *New* joiners this period are higher-pedigree than the existing team average — density accelerating | state-file diff of `team` list across runs |

### Supporting signals — 50
| # | Proxy | Weight | What scores high | Free source |
|---|-------|:-----:|------------------|-------------|
| 5 | **Technical output** | 15 | GitHub org velocity, rising stars/forks, credible contributors; substantive eng blog | GitHub API (free) |
| 6 | **Hiring intensity × seniority** | 12 | Many open roles weighted by seniority; founding-eng / staff+ / leadership roles | Careers pages, Wellfound |
| 7 | **Founder pedigree** | 10 | Repeat founder; ex-breakout-co operator (demoted: known signal) | Funding news, MCA |
| 8 | **Investor quality** | 8 | Tier-1 early funds / operator-angels (demoted: known signal) | Funding announcements |
| 9 | **Narrative clarity** | 5 | A specific hard problem they've visibly cracked | Founder essays, launch posts |

> GitHub contributors feed BOTH #5 (org's output) and #1 (engineers' pedigree).

Each proxy scored 0–10, multiplied by weight/10, summed → **0–100**.

---

## How to build the team sample (hands-off, $0)

For each tracked company, the routine assembles a **team sample** — NOT a census:
1. **Search snippets:** query `"<Company>" site:linkedin.com/in` (+ city / sector terms).
   Each result snippet usually shows a current role + prior employer. Capture name,
   role, prior co, inferred tier.
2. **Wellfound / theorg / company "Team" page:** pull any listed members + backgrounds.
3. **GitHub:** if an org exists, list contributors → their other orgs / notable repos.

Record every identified person in the company's `team` list with `first_seen`. The
**pedigree ratio** is computed over *identified* members only — always reported as
"of N identified" so it's never mistaken for a headcount.

**Tiers for pedigree scoring:**
- **T1:** FAANG/MAANG, top global startups (Stripe/OpenAI/Databricks…), Indian breakouts
  (Razorpay/Cred/PhonePe/Flipkart/Zerodha/Meesho…), top research labs.
- **T2:** Strong scaleups, well-funded startups, tier-1 schools (IIT/BITS/IIIT/NIT/Ivy).
- **T3:** Everything else / unknown.
Pedigree ratio ≈ (T1 + 0.5·T2) / identified count.

---

## Inflection logic (what triggers the weekly digest)

A company is an **inflection mover** this week if ANY of:
- **New high-conviction entrant:** first seen AND score ≥ 55 AND confidence ≥ medium.
- **Acceleration:** total score delta ≥ **+8** vs prior run.
- **Density inflow event:** ≥1 newly-identified **T1** team member since last run, OR
  team pedigree ratio up ≥ 0.15 — even if the total-score delta is small. ← prime signal.
- **High-signal event:** verified new round, notable senior hire, or GitHub breakout.

Digest surfaces ONLY inflection movers + new high-conviction entrants.

---

## Scoring discipline (anti-hallucination)
- Every proxy score ≥ 6 needs a cited URL in `evidence`.
- The team sample is a SAMPLE. Never state or imply a total headcount from it. Report
  ratios as "of N identified."
- Never invent a person, role, prior employer, hire, round, or GitHub stat. If unsure of
  a person's prior employer, tier them T3 (unknown), don't guess T1.
- Seed/Series-A Indian companies have thin footprints — under-scoring is the safe failure.
