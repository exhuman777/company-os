---
name: daily-brief
description: COO morning briefing — top priorities, deadlines, metrics snapshot, decisions needed
---

# Daily Brief

Generate a morning briefing for today. Follow this structure exactly:

## Process

1. **Check date** — Note today's date and day of week
2. **Scan for context** — Read any existing content calendar, task lists, or project files in the working directory
3. **Search for relevant news** — Run WebSearch for news relevant to the user's niche/business (ask what niche if unknown)
4. **Compile brief**

## Output Format

```markdown
# Daily Brief — [Day], [Date]

## Top 3 Priorities Today
1. [Priority] — why: [reason]
2. [Priority] — why: [reason]
3. [Priority] — why: [reason]

## Deadlines This Week
| What | When | Status |
|------|------|--------|
| [item] | [date] | On track / At risk / Overdue |

## Quick Metrics (if data available)
[Any metrics from last 24h, or note "No metrics data available — provide access to dashboards"]

## News Pulse (top 3 relevant items)
1. [Headline] — [1-sentence summary] [source, date]
2. [Headline] — [1-sentence summary] [source, date]
3. [Headline] — [1-sentence summary] [source, date]

## Decisions Needed
- [Decision] — context: [brief], deadline: [when]

## Sources
[SVP table]
```

All news items must be verified via WebSearch with URLs. No fabricated headlines.
