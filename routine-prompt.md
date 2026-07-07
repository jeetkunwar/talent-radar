# Talent Radar — Weekly Routine

You are running the weekly Talent Radar scan. Goal: catch Indian Fintech and
Enterprise-software/AI companies (≤ Series B) at the moment their **talent density**
inflects. Be precise, cite everything, never invent facts.

## Inputs
- Rubric & weights: `Talent Radar/rubric.md`
- Prior state: `Talent Radar/companies.json` (read it first — it is your memory)

## Steps

1. **Read state.** Load `companies.json`. Note `last_run` and existing companies +
   their last scores.

2. **Ingest (free sources only):**
   - **Funding news:** WebSearch for fresh Indian seed/Series-A/Series-B rounds in
     fintech and enterprise/AI from the last ~10 days. Anchor queries on Entrackr,
     Inc42, YourStory. Capture: company, round, investors, founders.
   - **TEAM SAMPLE (the edge — do this for every tracked + new company):**
     - WebSearch `"<Company>" site:linkedin.com/in` (+ city/sector terms) to surface
       individual employees via the search index. Each snippet → name, role, prior
       employer, inferred tier (T1/T2/T3 per rubric). This is a SAMPLE, not a census.
     - Pull Wellfound team page, theorg, and the company's own "Team"/"About" page.
     - Diff against the `team` list in companies.json: flag NEWLY-identified people
       (especially T1) since last run → that's the inflow-velocity signal.
   - **GitHub:** For enterprise/AI companies, hit the GitHub API (free, 60/hr unauth —
     batch carefully) for org repos, stars, forks, commit activity AND contributor
     profiles (their other orgs / notable repos feed both technical-output and team
     pedigree).
   - **Careers:** company careers pages / Wellfound for open-role count + seniority mix.

3. **Filter.** Apply the hard gates in the rubric (India · sector · ≤ Series B).
   Drop anything that fails a gate.

4. **Score.** Apply the rubric to each surviving candidate AND re-score existing
   tracked companies if new info appeared. Record per-proxy breakdown + evidence URLs.

5. **Detect inflection.** Compare to prior scores in state. Flag inflection movers
   per the rubric's inflection logic (new high-conviction entrant, Δ ≥ +8, or
   high-signal event).

6. **Update state.** Append this run's score to each company's `score_history`, add
   new `evidence`, and update the `team` list — append newly-identified members with
   their `first_seen` date, tier, role, and prior employer (keep prior members so
   inflow velocity is computable next run). Set `last_run` = today, `next_run` = +7d.
   Write `companies.json`.

7. **Write digest.** Create `Talent Radar/digests/digest-YYYY-MM-DD.md` using the
   template in `digest-template.md`. INFLECTION MOVERS ONLY. If nothing inflected,
   say so honestly and list the top 3 quietest watchlist movers instead.

## Rules
- Never fabricate a hire, round, GitHub stat, or investor. Conservative > confident.
- Every score ≥ 6 on a proxy needs a cited URL.
- Keep the digest scannable: a fund partner should grasp "why now" per company in 15s.
