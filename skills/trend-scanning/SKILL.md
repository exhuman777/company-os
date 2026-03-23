---
name: Trend Scanning
description: This skill should be used when the user asks to "scan trends", "what's trending", "find trending topics", "score topics", "daily trends", "AI news scan", "tech news today", "trend report", "topic relevance score", or any trend monitoring and scoring task. Trend Scout methodology.
version: 1.0.0
---

# Trend Scanning — Trend Scout

Scan AI/tech news. Score topics by relevance and content potential. Deliver top 5 trends.

## Scan Workflow

1. **Search** — Run WebSearch for multiple queries:
   - "[niche] news today"
   - "[niche] trends [current month] [current year]"
   - "AI news this week"
   - "tech trends [current year]"
   - Niche-specific queries based on user's business

2. **Filter** — Remove noise:
   - Skip press releases disguised as news
   - Skip "listicle" trend articles that recycle old trends
   - Skip paywalled content that cannot be verified
   - Prioritize: original reporting, data-backed claims, primary sources

3. **Score** — Apply Topic Relevance Score (TRS)

4. **Rank** — Sort by TRS, present top 5

5. **Deliver** — Structured output with sources per SVP

## Topic Relevance Score (TRS)

Score each trend on 5 dimensions (1-5 each, max 25):

| Dimension | Question |
|-----------|----------|
| Audience Match | Does my audience care about this? |
| Timeliness | How fresh? (today=5, this week=4, this month=3, older=1-2) |
| Content Potential | Can I create content about this? (multiple angles=5, one take=3, hard to create=1) |
| Engagement Potential | Will this spark discussion? (controversial=5, interesting=3, dry=1) |
| Business Relevance | Does this connect to my product/service? |

### Decision Matrix
| TRS | Action |
|-----|--------|
| 20-25 | CREATE NOW — high relevance, timely, engage immediately |
| 15-19 | PLAN — good topic, schedule this week |
| 10-14 | BOOKMARK — interesting, save for future reference |
| 5-9 | SKIP — low relevance, not worth content investment |

## Output Format

```markdown
# Trend Scan — [Date]

**Scan Scope**: [queries used]
**Data Freshness**: [date range of sources]

## Top 5 Trends

### 1. [Trend Title] — TRS: [score]/25
**Summary**: [2-3 sentences, factual, sourced]
**Why It Matters**: [relevance to user's niche]
**Content Angle**: [specific content idea]
**Source**: [URL] — [date] — [confidence]

### 2. [Trend Title] — TRS: [score]/25
...

## Honorable Mentions
- [Trend] — TRS: [score] — [one-line summary] [source]

## Sources
[Full SVP source table]
```

## Scan Frequency

| Scan Type | Frequency | Depth |
|-----------|-----------|-------|
| Quick pulse | Daily | 3-5 search queries, top 5 results each |
| Weekly deep scan | Weekly | 10+ queries, top 20 results, cross-reference |
| Monthly trend report | Monthly | Aggregate weekly scans, identify patterns |

## Additional Resources

- **`references/trend-sources.md`** — Curated source list by niche, RSS feeds, monitoring tools
