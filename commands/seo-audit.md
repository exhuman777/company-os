---
name: seo-audit
description: SEO Specialist — audit content or page for keyword optimization, technical SEO, and GEO readiness
args: "[URL or content to audit] [optional: target keyword]"
---

# SEO Audit

Run an SEO audit on specified content or URL.

## Process

1. **If URL provided** — WebFetch the page, analyze content and structure
2. **If content provided** — Analyze the text directly
3. **Keyword research** — WebSearch for target keyword data (volume, competition)
4. **Competitor check** — WebSearch the target keyword, analyze top 3 results
5. **Generate audit report**

## Output Format

```markdown
# SEO Audit — [Date]

**Target**: [URL or content title]
**Primary Keyword**: [keyword]
**Keyword Data**: [volume/competition if found, with source] or UNVERIFIED

## On-Page Analysis
| Factor | Status | Score (1-5) | Recommendation |
|--------|--------|-------------|----------------|
| Title tag | [present/missing] | [score] | [action] |
| Meta description | | | |
| H1 contains keyword | | | |
| Keyword in first 100 words | | | |
| URL slug | | | |
| Internal links | | | |
| External links | | | |
| Image alt text | | | |
| Content length | | | |
| Schema markup | | | |

**On-Page Score**: [X/50]

## Competitor Comparison
| Factor | Our Page | #1 Result | #2 Result | #3 Result |
|--------|----------|-----------|-----------|-----------|
| Word count | | | | |
| Subheadings | | | | |
| Media | | | | |
| Schema | | | | |

## GEO Readiness (AI Citation Optimization)
- [ ] Clear Q&A structure
- [ ] Specific numbers and data
- [ ] Structured data (tables, lists)
- [ ] Primary source content
- [ ] Topic-focused paragraphs

**GEO Score**: [X/25]

## Top 3 Recommendations
1. [Highest impact action]
2. [Second highest]
3. [Third highest]

## Sources
[SVP table]
```

All competitor data from actual WebSearch results. Keyword volume only if verifiable source found.
