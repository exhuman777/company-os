---
name: competitor-scan
description: Market Researcher — analyze competitors, map strategies, identify gaps and opportunities
args: "[competitor name or niche to scan]"
---

# Competitor Scan

Run competitive intelligence analysis. If no specific competitor given, scan the niche for top players.

## Process

1. **Identify targets** — If specific competitor: deep dive. If niche: WebSearch for top 5-10 players.
2. **Research each competitor**:
   - WebSearch: "[competitor] website"
   - WebSearch: "[competitor] pricing [current year]"
   - WebSearch: "[competitor] news [current month]"
   - WebSearch: "[competitor] reviews"
   - WebFetch their homepage for positioning
3. **Map findings** into structured format
4. **Identify gaps** — What's missing in the market?
5. **Assess threats** — What should worry us?

## Output Format

```markdown
# Competitor Scan: [Niche/Competitor] — [Date]

**Data Freshness**: [date range]
**Competitors Analyzed**: [count]
**Search Queries**: [list]

## Competitor Profiles

### [Competitor 1]
- **Website**: [URL]
- **Positioning**: [one sentence from their site]
- **Product**: [what they sell]
- **Pricing**: [price points, date verified] or UNVERIFIED
- **Recent News**: [latest relevant news with source]
- **Strengths**: [based on reviews/data]
- **Weaknesses**: [based on reviews/data]

### [Competitor 2-5]
[Same format]

## Comparison Matrix
| Factor | Us | Comp 1 | Comp 2 | Comp 3 |
|--------|-----|--------|--------|--------|
| Price | | | | |
| Key Feature | | | | |
| Target Market | | | | |
| Positioning | | | | |

## Gaps & Opportunities
1. [Gap] — evidence: [data + source]
   - Opportunity: [what we could do]
   - Effort: LOW/MED/HIGH

## Threats
1. [Threat] — severity: HIGH/MED/LOW
   - Evidence: [data + source]
   - Mitigation: [recommended action]

## Sources
[Full SVP table]
```

CRITICAL: Never guess competitor pricing. If pricing page not public, state "UNVERIFIED: pricing not publicly available as of [date]". Every claim about a competitor must have a source URL.
