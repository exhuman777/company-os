# Source Verification Protocol — Full Reference

## Multi-Source Verification Patterns

### Pattern 1: Claim Triangulation
For high-stakes claims (revenue, funding, market size):
1. Search for the primary source (company announcement, SEC filing)
2. Search for corroborating source (major publication coverage)
3. Search for contradicting evidence (critiques, alternative data)
4. Rate: HIGH only if 2+ independent sources agree

### Pattern 2: Temporal Verification
For time-sensitive claims (pricing, team size, product features):
1. Search with current year in query
2. Check if result is from last 90 days
3. If older: mark with date and add `[DATA MAY BE STALE]`
4. For pricing: always note "as of [date]" — pricing changes frequently

### Pattern 3: Competitive Intelligence
For competitor claims:
1. Check competitor's own website/blog first (primary source)
2. Cross-reference with Crunchbase, LinkedIn, G2 for factual data
3. Check news for recent pivots, layoffs, launches
4. Never cite a competitor's marketing copy as factual performance data

### Pattern 4: Trend Verification
For "X is trending" or "Y is growing" claims:
1. Search for quantitative data (growth %, adoption numbers)
2. Check multiple time periods (not just one data point)
3. Distinguish between hype (lots of articles) and substance (actual metrics)
4. Mark trend age: EMERGING (<6mo), ESTABLISHED (6mo-2yr), MATURE (>2yr)

## Edge Cases

### When WebSearch Returns Nothing
- State: "No credible sources found for [claim] as of [date]"
- Do NOT rephrase and try again to manufacture a source
- Consider: maybe the claim is wrong, update the output

### When Sources Conflict
- Present both sides with confidence ratings
- Note the conflict: "Source A states X [1], while Source B states Y [2]"
- Rate the more authoritative source higher

### When Source is Behind Paywall
- Cite the URL with note: `[PAYWALL — headline verified, full content not accessible]`
- Search for free coverage of the same data point
- Lower confidence by one level

### When Only Social Media Source Exists
- Always rate LOW
- Note: "Social media source only — treat as unverified signal"
- Search for corroborating official sources

## Confidence Calibration Examples

### HIGH Confidence
- "Stripe raised $6.5B at $50B valuation [1]" — from Stripe's blog + TechCrunch + SEC
- "React 19 released June 2024 [1]" — from React official blog
- "US inflation 3.2% December 2024 [1]" — from BLS.gov

### MEDIUM Confidence
- "Company X has ~200 employees [1]" — from LinkedIn company page only
- "Product Y costs $99/mo [1]" — from single pricing page, no corroboration
- "Framework Z adoption grew 40% [1]" — from single industry report

### LOW Confidence
- "Startup A might be pivoting to B [1]" — from a tweet by an employee
- "Market size estimated at $X [1]" — from a blog post citing no primary data
- "Competitor pricing around $X [1]" — from a forum post

## Data Freshness Rules

| Data Type | Max Age Before Stale Warning |
|-----------|------------------------------|
| Pricing | 30 days |
| Team size / headcount | 90 days |
| Revenue / funding | 180 days |
| Market size | 365 days |
| Technology trends | 90 days |
| Competitor features | 60 days |
| SEO rankings | 14 days |
| Social media metrics | 7 days |

## Quality Checklist

Before finalizing any output:
- [ ] Every external claim has at least one source
- [ ] Every source has a URL and access date
- [ ] Every source has a confidence rating
- [ ] Unverified claims are explicitly flagged
- [ ] Inferences are labeled and reasoning shown
- [ ] Data freshness header present
- [ ] Verification rate calculated
- [ ] No "industry standard" or "typically" without citation
