# Company OS — Claude Code Plugin

AI agents running your company. Zero hallucination by design.

## What

6 agents, 8 skills, 6 slash commands, 2 hooks. Every output is source-verified with URLs, dates, and confidence ratings via the **Source Verification Protocol (SVP)**.

## Install

```bash
# Register marketplace
# Add to ~/.claude/plugins/known_marketplaces.json:
# "company-os": { "source": { "source": "directory", "path": "/path/to/company-os" }, ... }

# Then install
claude plugin install company-os@company-os --scope user
```

Or clone + manual install:
```bash
git clone git@github.com:exhuman777/company-os.git ~/company-os
# Copy to cache + register in installed_plugins.json
```

## Commands

| Command | What |
|---------|------|
| `/daily-brief` | Morning briefing: priorities, deadlines, news pulse, decisions needed |
| `/weekly-plan` | Week plan: content calendar, metrics review, strategic focus |
| `/trend-scan [niche]` | Scan news, score topics (TRS), deliver top 5 verified trends |
| `/content-calendar [week]` | Plan weekly content across platforms with repurposing chain |
| `/competitor-scan [target]` | Competitive intelligence: profiles, gaps, threats, all sourced |
| `/seo-audit [url/content]` | On-page SEO + GEO readiness audit with competitor comparison |

## Agents

| Agent | Color | Role |
|-------|-------|------|
| `coo` | Green | Routes tasks, QC, pipeline management |
| `trend-scout` | Cyan | News scanning, topic scoring |
| `market-researcher` | Yellow | Competitor intelligence, market gaps |
| `content-writer` | Magenta | Voice-matched writing, anti-AI-slop |
| `data-analyst` | Blue | Metrics tracking, anomaly detection, reports |
| `web-designer` | Red | Dashboards, automation, infrastructure |

## Skills (auto-triggered)

| Skill | Triggers On |
|-------|-------------|
| `source-verification` | ANY output with external claims (always active) |
| `revenue-filter` | Evaluating ideas, features, opportunities |
| `content-voice` | Writing any external content |
| `metrics-methodology` | Tracking, reporting, KPIs |
| `seo-optimization` | Content optimization, keyword work |
| `lead-gen-funnels` | Funnel design, DM flows, CTAs |
| `social-media-ops` | Content calendar, posting strategy |
| `trend-scanning` | News monitoring, topic scoring |

## Source Verification Protocol (SVP)

Core differentiator. Every output must:

1. **WebSearch** before any external claim
2. **Cite** every source: `[Title](URL) — YYYY-MM-DD`
3. **Rate** confidence: `HIGH` (multiple sources) / `MEDIUM` (single credible) / `LOW` (blog/social)
4. **Flag** unknowns: `UNVERIFIED: [claim]`
5. **Date** everything: no undated metrics or facts

Hooks enforce SVP on `Stop` (output check) and `UserPromptSubmit` (input reminder).

## File Map

```
company-os/
├── .claude-plugin/plugin.json      # Manifest
├── CLAUDE.md                       # Plugin brain (SVP rules, role map)
├── agents/                         # 6 specialist subagents
│   ├── coo.md
│   ├── trend-scout.md
│   ├── market-researcher.md
│   ├── content-writer.md
│   ├── data-analyst.md
│   └── web-designer.md
├── commands/                       # 6 slash commands
│   ├── daily-brief.md
│   ├── weekly-plan.md
│   ├── trend-scan.md
│   ├── content-calendar.md
│   ├── competitor-scan.md
│   └── seo-audit.md
├── skills/                         # 8 auto-triggered skills
│   ├── source-verification/        # CORE: no-hallucination enforcer
│   │   ├── SKILL.md
│   │   └── references/verification-protocol.md
│   ├── revenue-filter/             # Business Strategist lens
│   │   ├── SKILL.md
│   │   └── references/frameworks.md
│   ├── content-voice/              # Content Writer voice rules
│   │   ├── SKILL.md
│   │   └── references/voice-guide.md
│   ├── metrics-methodology/        # Data Analyst methods
│   │   ├── SKILL.md
│   │   └── references/kpi-frameworks.md
│   ├── seo-optimization/           # SEO methodology
│   │   ├── SKILL.md
│   │   └── references/seo-checklist.md
│   ├── lead-gen-funnels/           # Lead Gen patterns
│   │   ├── SKILL.md
│   │   └── references/funnel-patterns.md
│   ├── social-media-ops/           # Social Media operations
│   │   ├── SKILL.md
│   │   └── references/platform-guide.md
│   └── trend-scanning/             # Trend monitoring
│       ├── SKILL.md
│       └── references/trend-sources.md
├── hooks/hooks.json                # SVP enforcement hooks
└── scripts/verify-sources.sh       # CLI source verification tool
```

## Testing

```bash
# Start Claude Code with plugin
claude --plugin-dir ~/company-os

# Test commands
/trend-scan "AI agents"
/daily-brief
/competitor-scan "notion"
/seo-audit https://example.com "target keyword"

# Test source verification script
bash ~/company-os/scripts/verify-sources.sh output.md
```

## Customization

### Voice Profile
Create `~/.claude/company-os-voice.local.md` with your voice profile (tone spectrum, vocabulary, examples). Content Writer agent reads this before writing.

### Niche Config
Commands like `/trend-scan` accept niche as argument. For persistent niche config, set in your project CLAUDE.md.

## Architecture

Built following Anthropic's plugin best practices:
- **Progressive disclosure**: SKILL.md lean (~1500-2000 words), details in references/
- **Third-person triggers**: "This skill should be used when..."
- **Imperative writing**: verb-first instructions
- **Color-coded agents**: visual distinction in terminal
- **Prompt hooks**: SVP enforcement without blocking
