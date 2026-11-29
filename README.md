```text
  ___ ___  _ __ ___  _ __   __ _ _ __  _   _        ___  ___
 / __/ _ \| '_ ` _ \| '_ \ / _` | '_ \| | | |_____ / _ \/ __|
| (_| (_) | | | | | | |_) | (_| | | | | |_| |_____| (_) \__ \
 \___\___/|_| |_| |_| .__/ \__,_|_| |_|\__, |      \___/|___/
                    |_|                |___/
```

<p align="center"><b>AI agents that run your company, with sources for every claim.</b></p>

## What it is

A Claude Code plugin with 6 specialist agents, 6 slash commands and 9 skills. Every output follows the Source Verification Protocol (SVP): search first, cite with URL and date, rate confidence, flag what you could not verify.

## Why

Agents invent plausible numbers about competitors, trends and markets. Company OS makes that visible. Each deliverable ends with a Sources table. Unsourced claims get marked `UNVERIFIED`.

## Install

Load it for one session:

```bash
git clone https://github.com/exhuman777/company-os.git
claude --plugin-dir ./company-os
```

## Usage

```text
> /trend-scan "AI agents"
> /competitor-scan "notion"
> /seo-audit https://example.com "target keyword"
```

| Command | What it does |
|---------|--------------|
| `/daily-brief` | Priorities, deadlines, news pulse, decisions needed |
| `/weekly-plan` | Content calendar, metrics review, strategic focus |
| `/trend-scan [niche]` | Scores news topics, returns the top 5 with sources |
| `/content-calendar [week]` | Weekly plan across platforms |
| `/competitor-scan [target]` | Profiles, gaps, threats |
| `/seo-audit [url]` | On-page SEO and GEO readiness |

Check any markdown output against SVP:

```bash
bash company-os/scripts/verify-sources.sh output.md
```

Voice: put your profile in `~/.claude/company-os-voice.local.md`. The content writer reads it before writing.

## How it works

The `coo` agent routes tasks to specialists. Skills trigger by context. Two prompt hooks enforce SVP without blocking:

```text
request --> coo --> specialist agent --> WebSearch --> Sources table
              ^                                            |
              +---- hooks: UserPromptSubmit, Stop ---------+
```

SVP rules:

1. Search before any external claim.
2. Cite every source with title, URL and date.
3. Rate confidence: `HIGH`, `MEDIUM` or `LOW`.
4. Flag unknowns. Never fill gaps.
5. Date every metric.

The `Stop` hook adds a warning when sources are missing. The `UserPromptSubmit` hook reminds the agent to verify.

## What is inside

```text
agents/     coo, trend-scout, market-researcher, content-writer,
            data-analyst, web-designer
commands/   daily-brief, weekly-plan, trend-scan,
            content-calendar, competitor-scan, seo-audit
skills/     source-verification, revenue-filter, content-voice,
            metrics-methodology, seo-optimization, lead-gen-funnels,
            social-media-ops, trend-scanning, autocompany
hooks/      hooks.json (SVP checks)
scripts/    verify-sources.sh
CLAUDE.md   SVP rules and role map
```

## License

MIT, see [LICENSE](LICENSE).

## Author

[github.com/exhuman777](https://github.com/exhuman777)
