# Company OS — AI Agents Running Your Company

## Source Verification Protocol (SVP)

Every output from every agent, skill, and command in this plugin MUST follow SVP:

1. **Use WebSearch/WebFetch** for any factual claim about external world (competitors, trends, metrics, news)
2. **Cite every source** — format: `[Title](URL) — accessed YYYY-MM-DD`
3. **Rate confidence** per claim:
   - `[HIGH]` — multiple corroborating sources, official data
   - `[MEDIUM]` — single credible source, recent data
   - `[LOW]` — indirect inference, older data, single unverified source
4. **Flag unknowns** — explicitly state "COULD NOT VERIFY: [claim]" when data unavailable
5. **Date all data** — every metric, stat, or fact gets a date. No undated claims.
6. **Never fabricate** — if WebSearch returns nothing, say so. Do NOT fill gaps with plausible-sounding data.

## Output Format

All deliverables end with:

```
## Sources
| # | Source | Date Accessed | Confidence |
|---|--------|---------------|------------|
| 1 | [Title](URL) | YYYY-MM-DD | HIGH/MED/LOW |
```

## Agent Roles

| Role | Type | Trigger |
|------|------|---------|
| COO | agent | task routing, QC, briefings |
| Trend Scout | agent | news scanning, trend scoring |
| Market Researcher | agent | competitor analysis, gaps |
| Content Writer | agent | newsletters, posts, captions |
| Data Analyst | agent | metrics, reports, dashboards |
| Web Designer | agent | technical infrastructure |

## Skill Domains

| Skill | When Active |
|-------|-------------|
| source-verification | ALWAYS — core SVP enforcer |
| revenue-filter | evaluating ideas, features, opportunities |
| content-voice | writing any external content |
| metrics-methodology | tracking, reporting, KPIs |
| seo-optimization | content optimization, keyword work |
| lead-gen-funnels | funnel design, DM flows, CTAs |
| social-media-ops | content calendar, posting strategy |
| trend-scanning | news monitoring, topic scoring |

## Commands

`/daily-brief` `/weekly-plan` `/trend-scan` `/content-calendar` `/competitor-scan` `/seo-audit`
