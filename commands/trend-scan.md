---
name: trend-scan
description: Trend Scout scan — search news, score topics by relevance, deliver top 5 with sources
args: "[niche/topic to scan, e.g., 'AI tools', 'web3', 'SaaS marketing']"
---

# Trend Scan

Run a trend scan for the specified niche/topic. If no argument provided, ask for the niche.

## Process

1. Run at least 5 WebSearch queries:
   - "[niche] news today"
   - "[niche] latest [current month] [current year]"
   - "[niche] trending"
   - "[niche] announcement this week"
   - "[niche] launch [current year]"

2. For each result, apply Topic Relevance Score (TRS):
   - Audience Match (1-5)
   - Timeliness (1-5)
   - Content Potential (1-5)
   - Engagement Potential (1-5)
   - Business Relevance (1-5)

3. Rank by TRS, present top 5

## Output Format

```markdown
# Trend Scan: [Niche] — [Date]

**Queries Used**: [list]
**Results Scanned**: [count]
**Data Freshness**: [oldest] to [newest]

## Top 5 Trends

### 1. [Title] — TRS: XX/25
[2-3 sentence summary with inline citations]
**Content Angle**: [specific idea for content]
**Action**: CREATE NOW / PLAN / BOOKMARK

### 2-5. [Same format]

## Also Noted
- [Lower-scoring but interesting items, 1 line each with source]

## Sources
| # | Source | URL | Date | Confidence |
|---|--------|-----|------|------------|
```

Every trend must have at least one verified URL. No trends from training data. If WebSearch returns nothing relevant, say so.
