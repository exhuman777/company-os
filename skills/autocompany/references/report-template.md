# AutoCompany Final Report Template

Use this template when generating the final report after conversational exploration is complete.

---

## Report Header

```markdown
# Automation Assessment Report
**Company:** [Name]
**Industry:** [Industry]
**Date:** [Date]
**Scope:** [Explicitly stated areas only]
**Prepared by:** AutoCompany (Company-OS)
```

## 1. Executive Summary

3-5 sentences max. Cover:
- What was analyzed (scope)
- Number of opportunities identified
- Total estimated ROI range
- Top priority recommendation

```markdown
## Executive Summary

Analyzed [X] workflows in [department/area] for [Company Name]. Identified [N] automation 
opportunities with combined estimated annual savings of [range]. Top priority: [#1 opportunity] 
with FAIR score of [X/10], estimated [timeline] implementation, [ROI projection].
```

## 2. Company Profile

Based on discovery phase. Only include what was learned, never fabricate.

```markdown
## Company Profile

| Attribute | Detail |
|-----------|--------|
| Company | [Name] |
| Industry | [Specific vertical] |
| Size | [Employees / revenue if shared] |
| Scope analyzed | [Specific departments/processes] |
| Current tools | [List from screenshots + descriptions] |
| Key pain points | [From discovery] |
```

## 3. Current State Analysis

Map existing workflows as understood from screenshots, descriptions, and Q&A.

```markdown
## Current State Analysis

### Workflow: [Name]

**Current flow:**
1. [Step 1] — [Tool/Person] — [Time estimate]
2. [Step 2] — [Tool/Person] — [Time estimate]
3. [Step 3] — [Tool/Person] — [Time estimate]

**Bottlenecks identified:**
- [Bottleneck 1]
- [Bottleneck 2]

**Screenshots analyzed:**
- [Screenshot 1]: [What was identified — app name, UI state, data visible]
- [Screenshot 2]: [What was identified]
```

## 4. Automation Opportunities

Ranked by FAIR score. Each opportunity gets a full card.

```markdown
## Automation Opportunities

### Opportunity #1: [Name]
**FAIR Score: [X/10]**

| Factor | Score | Reasoning |
|--------|-------|-----------|
| Frequency | [X/10] | [How often this runs] |
| Automatability | [X/10] | [Technical feasibility] |
| Impact | [X/10] | [Time/money saved] |
| Risk | [X/10] | [What could go wrong, 10=safe] |

**What:** [Description of what gets automated]

**Why:** [Reasoning backed by research]
- [Source 1: research paper/case study with URL]
- [Source 2: industry benchmark with URL]

**How:** [Specific implementation approach]
- Tool: [Name] — [URL] — [Pricing]
- Integration: [How it connects to existing stack]
- Custom work: [If any needed]

**Timeline:** [Realistic estimate with phases]
- Phase 1: [X weeks] — [Setup/config]
- Phase 2: [X weeks] — [Testing/rollout]

**Cost:**
| Item | One-time | Monthly |
|------|----------|---------|
| Tool license | $X | $X/mo |
| Implementation | $X | — |
| Training | $X | — |
| **Total** | **$X** | **$X/mo** |

**ROI Projection:**
| Metric | Current | After Automation | Source |
|--------|---------|-----------------|--------|
| Time per cycle | Xh | Xm | [Source] |
| Error rate | X% | X% | [Source] |
| Monthly cost | $X | $X | [Calculated] |
| **Annual savings** | — | **$X** | [Based on above] |

**Real-World Example:**
> [Company name] implemented [similar automation] in [year]. Results: [specific metrics].
> Source: [URL] (accessed [date])

**Risks & Mitigation:**
| Risk | Probability | Impact | Mitigation |
|------|------------|--------|------------|
| [Risk 1] | Low/Med/High | [Impact] | [How to prevent] |

---
```

Repeat for each opportunity, ranked by FAIR score descending.

## 5. Implementation Roadmap

```markdown
## Implementation Roadmap

### Phase 1: Quick Wins (Week 1-2)
- [ ] [Opportunity with complexity = Quick Win]
- [ ] [Another quick win]

### Phase 2: Standard Implementations (Month 1-3)
- [ ] [Standard complexity opportunity]

### Phase 3: Complex Projects (Month 3-6)
- [ ] [Complex opportunity]

### Dependencies
- [Opportunity B] depends on [Opportunity A] completion
- [Tool X] needs [prerequisite] before deployment
```

## 6. Tool Recommendations

```markdown
## Tool Recommendations

| Tool | Purpose | Pricing | URL | Confidence |
|------|---------|---------|-----|------------|
| [Name] | [What it automates] | [$/mo] | [URL] | HIGH/MED |

### Tool Comparison (if alternatives exist)

| Feature | Tool A | Tool B | Tool C |
|---------|--------|--------|--------|
| [Feature 1] | Yes/No | Yes/No | Yes/No |
| Pricing | $X/mo | $X/mo | $X/mo |
| Integration with [existing tool] | Native/API/None | ... | ... |
```

## 7. Risk Assessment

```markdown
## Risk Assessment

### Implementation Risks
| Risk | Probability | Impact | Mitigation |
|------|------------|--------|------------|
| [Risk] | L/M/H | [Impact] | [Strategy] |

### Operational Risks (post-automation)
| Risk | Probability | Impact | Mitigation |
|------|------------|--------|------------|
| [Risk] | L/M/H | [Impact] | [Strategy] |
```

## 8. Sources & References

Full SVP compliance table.

```markdown
## Sources & References

| # | Source | Type | URL | Accessed | Confidence |
|---|--------|------|-----|----------|------------|
| 1 | [Paper/Article title] | Research/Case Study/Vendor | [URL] | [Date] | HIGH/MED/LOW |
| 2 | ... | ... | ... | ... | ... |

### Confidence Ratings
- **HIGH**: Official vendor docs, peer-reviewed papers, multiple corroborating sources
- **MEDIUM**: Single credible source, industry report, verified case study
- **LOW**: Blog post, social media, single unverified claim
- **UNVERIFIED**: Claimed but could not verify — marked as such in report
```

## Report Footer

```markdown
---
*Report generated by AutoCompany (Company-OS). All recommendations based on verified research 
and real-world case studies. No synthesized or fabricated data. Sources verified via Source 
Verification Protocol (SVP).*

*Scope limited to: [explicitly stated areas]. No recommendations made outside stated scope.*
```
