# SEO Optimization — Full Checklist Reference

## Technical SEO Audit Template

### Crawlability
- [ ] robots.txt allows search engine access to important pages
- [ ] XML sitemap exists and is submitted
- [ ] No orphan pages (every page has at least one internal link)
- [ ] Crawl depth: important pages within 3 clicks of homepage
- [ ] No infinite redirect chains

### Performance (verify with WebSearch for PageSpeed Insights)
- [ ] LCP (Largest Contentful Paint) < 2.5s
- [ ] FID (First Input Delay) < 100ms
- [ ] CLS (Cumulative Layout Shift) < 0.1
- [ ] Mobile page speed score > 80
- [ ] Desktop page speed score > 90

### Indexation
- [ ] Important pages return 200 status
- [ ] Canonical tags set correctly
- [ ] No duplicate content issues
- [ ] Hreflang tags for multilingual content
- [ ] Noindex on thin/utility pages

### Mobile
- [ ] Responsive design (not separate mobile site)
- [ ] Touch targets > 48px
- [ ] No horizontal scroll
- [ ] Text readable without zoom
- [ ] Mobile-first content structure

## Content SEO Audit Template

### Per-Page Analysis
```markdown
## Page: [URL]

**Target Keyword**: [keyword]
**Search Volume**: [volume] (source: [tool], date: [date])
**Current Rank**: [position] (if known)

### On-Page Factors
| Factor | Status | Fix Needed |
|--------|--------|------------|
| Title tag | [present/missing/suboptimal] | [action] |
| Meta description | [present/missing/suboptimal] | [action] |
| H1 | [contains keyword Y/N] | [action] |
| URL slug | [optimized Y/N] | [action] |
| First 100 words | [keyword present Y/N] | [action] |
| Internal links | [count] | [target: 2-3] |
| External links | [count] | [target: 1-2] |
| Word count | [count] | [compare to top results] |
| Image alt text | [optimized Y/N] | [action] |

### Competitor Comparison
| Factor | Our Page | Rank #1 | Rank #2 | Rank #3 |
|--------|----------|---------|---------|---------|
| Word count | | | | |
| Subheadings | | | | |
| Images/media | | | | |
| External links | | | | |
| Schema markup | | | | |
```

## Schema Markup Patterns

### Article Schema
```json
{
  "@context": "https://schema.org",
  "@type": "Article",
  "headline": "[Title]",
  "datePublished": "[ISO date]",
  "dateModified": "[ISO date]",
  "author": { "@type": "Person", "name": "[Author]" },
  "publisher": { "@type": "Organization", "name": "[Company]" }
}
```

### FAQ Schema
```json
{
  "@context": "https://schema.org",
  "@type": "FAQPage",
  "mainEntity": [{
    "@type": "Question",
    "name": "[Question]",
    "acceptedAnswer": {
      "@type": "Answer",
      "text": "[Answer]"
    }
  }]
}
```

### Product Schema
```json
{
  "@context": "https://schema.org",
  "@type": "Product",
  "name": "[Product]",
  "offers": {
    "@type": "Offer",
    "price": "[price]",
    "priceCurrency": "[currency]"
  }
}
```

## YouTube SEO Detailed

### Title Formula
`[Primary Keyword] — [Benefit/Curiosity Gap] ([Qualifier])`
Examples:
- "Python API Tutorial — Build a REST API in 20 Minutes (2026)"
- "SEO for Beginners — 7 Steps to Page 1 (No Paid Tools)"

### Description Template
```
[First 100 chars: primary keyword + value proposition]

[2-3 sentences expanding on video content]

TIMESTAMPS:
00:00 — Intro
01:30 — [Section 1]
...

RESOURCES:
- [Link 1]
- [Link 2]

CONNECT:
- [Social links]

#keyword1 #keyword2 #keyword3
```

### Tags Strategy
1. Exact match primary keyword
2. Broad match primary keyword
3. 3-5 related long-tail keywords
4. 2-3 competitor channel names (if relevant)
5. Verify tag relevance via WebSearch
