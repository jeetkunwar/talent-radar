# Talent Radar

An autonomous weekly scout that catches Indian fintech and enterprise-AI startups (≤ Series B) at the moment their **talent density** inflects. Runs headless on a $0 stack: one Windows scheduled task, one Claude Code session, plain files as memory.

## The thesis

Founders and investors are *known* signals — anyone with a funding database sees them the same week you do. The edge is the **rank-and-file team**: who the early engineers and PMs are, where they came from, and whether high-pedigree people are accumulating **faster than the stage would predict**. Talent Radar scores employee-level density every week and tracks the week-over-week change, because the inflow velocity — not the static snapshot — is the buy signal.

## How it works

```
Windows Task Scheduler (weekly)
        │
        ▼
run-weekly.ps1 ──▶ resolves newest claude.exe, runs it headless (claude -p)
        │
        ▼
The agent, in one session:
  1. reads companies.json (its memory: scores, evidence, team lists, first_seen dates)
  2. scans free sources — funding news (Entrackr/Inc42/YourStory), search-indexed
     profiles, Wellfound/theorg, GitHub API, careers pages
  3. scores every company against rubric.md (50% weight on rank-and-file density)
  4. diffs against prior state → detects inflection movers
  5. writes state back, writes a digest to digests/
```

The digest surfaces **inflection movers only**. If nothing inflected, it says so and moves on — no filler.

## Files

| File | What it is |
|---|---|
| [rubric.md](rubric.md) | Scoring rubric v2 — 9 proxies, employee-density weighted, hard universe gates |
| [routine-prompt.md](routine-prompt.md) | The weekly routine the agent executes |
| [digest-template.md](digest-template.md) | Output format — built to be read by a fund partner in 15 seconds per company |
| [run-weekly.ps1](run-weekly.ps1) | Update-proof launcher (finds the newest Claude Code install each run) |
| [digests/](digests/) | Sample weekly output |

## Anti-hallucination discipline

The rubric enforces it, not vibes:

- Every proxy score ≥ 6 requires a **cited URL** in the evidence log.
- Team data is a **sample, never a headcount** — pedigree ratios are always reported "of N identified."
- Unknown pedigree tiers **down**, not up. Under-scoring is the safe failure.
- The agent never invents a person, hire, round, or GitHub stat. Conservative > confident.

## What's deliberately not here

`companies.json` — the persistent state file — accumulates identified individuals, their roles, prior employers, and first-seen dates. It stays private. For the same reason, non-founder individuals in the sample digest are anonymized.

## Cost

$0 marginal. Free search, free GitHub API tier, an existing Claude Code subscription, and a laptop that's on once a week.

---

*Built with Claude Code by [Kunwarjeet Chawla](https://github.com/jeetkunwar). Not investment advice.*
