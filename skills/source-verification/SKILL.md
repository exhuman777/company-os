---
name: Source Verification Protocol
description: This skill should be used on EVERY output that contains factual claims, research findings, competitor data, market trends, metrics, or any external-world assertions. Activates when generating "reports", "briefs", "analysis", "research", "content calendars", "trend scans", "competitor scans", "SEO audits", or any deliverable that references real-world data. Core anti-hallucination enforcer for Company OS.
version: 1.0.0
---

# Source Verification Protocol (SVP)

The foundational skill for Company OS. Enforce on every output containing external-world claims.

## Core Rules

1. **Search before claiming** — Run WebSearch for any factual assertion about companies, markets, trends, metrics, competitors, or current events. Never rely on training data for time-sensitive facts.

2. **Cite inline** — Every claim gets an inline citation: `[1]`, `[2]`, etc. mapped to the Sources table at the bottom.

3. **Rate confidence** per source:
   - `HIGH` — Official source (company blog, SEC filing, press release), multiple corroborating sources
   - `MEDIUM` — Single credible source (major publication, industry report), data < 30 days old
   - `LOW` — Blog post, social media, forum, or data > 90 days old

4. **Date everything** — Every metric gets a date: "Revenue $4.2M (Q3 2025)" not "Revenue $4.2M"

5. **Flag gaps** — When data unavailable, explicitly state: `UNVERIFIED: [what was searched] — no credible source found`

6. **Separate fact from inference** — Label derived conclusions as `INFERENCE:` and state the reasoning chain

## Verification Workflow

For each deliverable:

1. Identify all factual claims in the draft
2. Run WebSearch for each claim (batch related claims)
3. Cross-reference: does the search result actually support the claim?
4. If no result: mark UNVERIFIED, do NOT fabricate
5. Build Sources table with URL, access date, confidence rating
6. Add Data Freshness header showing oldest/newest source dates

## Output Template

```markdown
## [Deliverable Title]

**Data Freshness**: Sources from [oldest date] to [newest date]
**Verification Rate**: X/Y claims verified (Z%)

[Content with inline citations [1], [2], etc.]

UNVERIFIED: [any claims that could not be verified]

INFERENCE: [any derived conclusions with reasoning]

## Sources
| # | Source | URL | Date Accessed | Confidence |
|---|--------|-----|---------------|------------|
| 1 | [Source Title] | [URL] | YYYY-MM-DD | HIGH |
| 2 | [Source Title] | [URL] | YYYY-MM-DD | MEDIUM |
```

## When to Apply

- ALWAYS on: trend scans, competitor analysis, market research, daily/weekly briefs
- ALWAYS on: any output referencing companies, products, pricing, market size
- ALWAYS on: SEO audits, content performance claims
- LIGHTER touch: internal content (voice guidelines, calendar structure) — only verify external references

## Red Flags to Catch

- Metrics without dates
- Company details without source URLs
- "Industry standard" claims without citation
- Competitor pricing without verification date
- Trend claims based solely on training data

## Additional Resources

For detailed verification patterns and edge cases:
- **`references/verification-protocol.md`** — Full protocol with examples, edge cases, multi-source verification patterns
