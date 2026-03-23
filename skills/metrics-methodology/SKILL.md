---
name: Metrics Methodology
description: This skill should be used when the user asks to "track metrics", "build dashboard", "create report", "analyze performance", "weekly metrics", "KPI tracking", "what's working", "flag underperformance", "generate performance report", or needs structured data analysis and reporting. Data Analyst methodology.
version: 1.0.0
---

# Metrics Methodology — Data Analyst

Track every metric across all platforms. Weekly performance reports, automated. Flag what works and what does not.

## Metric Hierarchy

### Level 1: North Star Metrics (track daily)
Business-critical numbers. Define 1-3 max:
- Revenue (MRR/ARR)
- Active users / customers
- Core conversion rate

### Level 2: Leading Indicators (track weekly)
Metrics that predict North Star movement:
- Traffic by source
- Signup rate
- Engagement rate
- Pipeline value
- Content reach / impressions

### Level 3: Operational Metrics (track weekly/monthly)
Health indicators:
- Churn rate
- CAC / LTV ratio
- Support ticket volume
- Content production velocity
- SEO rankings for target keywords

## Weekly Report Template

```markdown
# Weekly Performance Report — [Week of YYYY-MM-DD]

**Data Freshness**: All data from [date range]
**Report Generated**: [timestamp]

## North Star Metrics
| Metric | This Week | Last Week | Change | Trend (4wk) |
|--------|-----------|-----------|--------|--------------|
| [metric] | [value] | [value] | +/-% | [arrow] |

## What Worked
- [Specific action] → [Specific result with number]

## What Didn't Work
- [Specific action] → [Specific result with number]

## Flags & Anomalies
- [ALERT] [metric] dropped X% — possible cause: [hypothesis]
- [WATCH] [metric] trending down for 3 consecutive weeks

## Actions for Next Week
1. [Specific action based on data]
2. [Specific action based on data]

## Sources
[SVP source table]
```

## Data Collection Rules

1. **Never estimate when you can measure** — search for actual data via WebSearch before approximating
2. **Compare like with like** — same time periods, same methodology
3. **Show absolute AND relative** — "Revenue grew 15% ($12K → $13.8K)" not just "15%"
4. **Contextualize anomalies** — holiday traffic, viral post, outage, etc.
5. **Separate vanity from actionable** — likes/followers are vanity unless tied to conversion

## Anomaly Detection Framework

Flag when any metric:
- Drops > 20% week-over-week without known cause
- Shows 3+ consecutive weeks of decline
- Diverges from seasonal pattern by > 15%
- Shows correlation break with historically linked metric

## Additional Resources

- **`references/kpi-frameworks.md`** — Platform-specific metrics, benchmark ranges, dashboard design patterns
