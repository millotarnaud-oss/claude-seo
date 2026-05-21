# AI Sales Team Extension for Claude SEO

Integrates [AI Sales Team Claude](https://github.com/zubair-trabzada/ai-sales-team-claude)
into Claude SEO. Installs 14 sales skills, 5 parallel agents, 4 Python scripts,
and a bridge skill (`seo-sales`) that connects SEO findings to sales workflows.

## Prerequisites

- Claude SEO installed
- Python 3.8+
- git

## Installation

```bash
./extensions/ai-sales-team/install.sh
```

The installer:
1. Verifies Claude SEO is present
2. Clones and installs AI Sales Team Claude (14 skills, 5 agents, scripts, templates)
3. Deploys the `seo-sales` bridge skill and agent

## Commands

### Via Claude SEO (bridge)

| Command | What it does |
|---------|-------------|
| `/seo sales prospect <url>` | Full prospect audit (5 parallel agents) |
| `/seo sales quick <url>` | 60-second prospect snapshot |
| `/seo sales research <url>` | Company research and firmographics |
| `/seo sales qualify <url>` | Lead qualification (BANT + MEDDIC) |
| `/seo sales contacts <url>` | Decision maker identification |
| `/seo sales outreach <prospect>` | 5-email cold outreach sequence |
| `/seo sales followup <prospect>` | Follow-up email sequence |
| `/seo sales prep <url>` | Meeting preparation brief |
| `/seo sales proposal <client>` | Client proposal with pricing |
| `/seo sales objections <topic>` | Objection handling playbook |
| `/seo sales icp <description>` | Ideal Customer Profile builder |
| `/seo sales competitors <url>` | Competitive intelligence |
| `/seo sales report` | Pipeline report (Markdown) |
| `/seo sales report-pdf` | Pipeline report (PDF) |

### Standalone (direct sales skill)

All `/sales <command>` commands remain available directly.

## SEO Context Injection

The bridge skill automatically scans the working directory for recent SEO output
files and injects relevant findings as personalisation context into sales commands.
SEO weaknesses (poor CWV, missing schema, content gaps) become outreach hooks.

## SEO Audit Integration

When a B2B, SaaS, or Agency site is detected during `/seo audit`, the `seo-sales`
agent is spawned automatically to produce a **Sales Intelligence** section:
- ICP signals from homepage and pricing
- Competitor domains as warm prospects
- Sales funnel health (CTAs, case studies, pricing indexation)
- Outreach hooks derived from SEO weaknesses

## Full workflow

See [docs/SALES-INTEGRATION.md](../../docs/SALES-INTEGRATION.md) for the complete
8-step SEO → Sales workflow.

## Uninstall

```bash
./extensions/ai-sales-team/uninstall.sh
```

Removes the bridge skill/agent and all upstream sales skills.
