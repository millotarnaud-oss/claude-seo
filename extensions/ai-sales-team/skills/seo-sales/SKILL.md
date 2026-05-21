---
name: seo-sales
description: "Bridge skill: SEO-to-sales pipeline. Routes /seo sales commands to AI Sales Team Claude. Use when user says \"sales prospect\", \"qualify lead\", \"sales research\", \"outreach\", \"sales contacts\", \"decision makers\", \"BANT\", \"MEDDIC\", \"sales report\", \"pipeline\", or \"seo sales\"."
argument-hint: "[command] [url-or-prospect]"
user-invokable: true
license: MIT
compatibility: "Requires AI Sales Team extension installed"
metadata:
  author: AgriciDaniel
  version: "1.9.9"
  category: seo
---

# SEO Sales: AI Sales Team Bridge (Extension)

Bridge skill connecting Claude SEO and
[AI Sales Team Claude](https://github.com/zubair-trabzada/ai-sales-team-claude).
Routes `/seo sales` commands to the underlying `/sales` skill and injects available
SEO findings as personalisation context.

## Architecture Note

This extension mirrors [AI Sales Team Claude](https://github.com/zubair-trabzada/ai-sales-team-claude),
a standalone sales automation skill for Claude Code.

This skill has two components:
- **SKILL.md** (this file): Routes `/seo sales` commands and provides SEO context injection
- **Agent** (`agents/seo-sales.md`): Audit analyst spawned during `/seo audit` to surface sales intelligence from SEO signals

## Prerequisites

Requires the AI Sales Team extension:
```bash
./extensions/ai-sales-team/install.sh
```

**Check availability:** Before running, verify the `sales` skill is installed at
`~/.claude/skills/sales/`. If not found, inform the user to install the extension.

## Command Reference

| `/seo sales` command | Maps to | Output |
|----------------------|---------|--------|
| `/seo sales prospect <url>` | `/sales prospect <url>` | PROSPECT-ANALYSIS.md |
| `/seo sales quick <url>` | `/sales quick <url>` | Terminal output |
| `/seo sales research <url>` | `/sales research <url>` | COMPANY-RESEARCH.md |
| `/seo sales qualify <url>` | `/sales qualify <url>` | LEAD-QUALIFICATION.md |
| `/seo sales contacts <url>` | `/sales contacts <url>` | DECISION-MAKERS.md |
| `/seo sales outreach <prospect>` | `/sales outreach <prospect>` | OUTREACH-SEQUENCE.md |
| `/seo sales followup <prospect>` | `/sales followup <prospect>` | FOLLOWUP-SEQUENCE.md |
| `/seo sales prep <url>` | `/sales prep <url>` | MEETING-PREP.md |
| `/seo sales proposal <client>` | `/sales proposal <client>` | CLIENT-PROPOSAL.md |
| `/seo sales objections <topic>` | `/sales objections <topic>` | OBJECTION-PLAYBOOK.md |
| `/seo sales icp <description>` | `/sales icp <description>` | IDEAL-CUSTOMER-PROFILE.md |
| `/seo sales competitors <url>` | `/sales competitors <url>` | COMPETITIVE-INTEL.md |
| `/seo sales report` | `/sales report` | SALES-REPORT.md |
| `/seo sales report-pdf` | `/sales report-pdf` | SALES-REPORT-*.pdf |

## SEO Context Injection

When running any `/seo sales` command, automatically check for recent SEO output
files in the working directory and inject relevant findings as context:

| File present | Context injected |
|-------------|-----------------|
| `PROSPECT-ANALYSIS.md` | Prospect score and key signals from prior run |
| `SEO-AUDIT-*.md` or audit output | Technical issues, content gaps, CWV score → outreach hooks |
| `BACKLINKS-*.md` | Referring domain count, DA/PA estimates → authority signals |
| `LEAD-QUALIFICATION.md` | BANT/MEDDIC scores → pre-populates qualify context |
| `IDEAL-CUSTOMER-PROFILE.md` | ICP criteria → calibrates BANT scoring |

**Injection format:** Prepend a brief context block to the sales command:
```
[SEO Context: LCP 4.2s (poor), missing LocalBusiness schema, 12 competitor
backlinks from same domain. Use as outreach personalisation hooks.]
```

## SEO-Enhanced Prospect Workflow

For the richest results, run SEO analysis before sales qualification:

```
# 1. SEO audit surfaces technical pain points
/seo technical https://prospect.com

# 2. Backlink audit reveals authority and competitor overlap
/seo backlinks https://prospect.com

# 3. Sales prospect with SEO context auto-injected
/seo sales prospect https://prospect.com
```

The bridge skill detects prior SEO output files and passes them to the sales
agents as personalisation context automatically.

## Routing Logic

1. Parse `/seo sales <command> [args]`
2. Check `~/.claude/skills/sales/SKILL.md` exists — abort with install instructions if not
3. Scan working directory for SEO output files (see Context Injection table above)
4. Build context block from any found SEO outputs
5. Invoke the corresponding `sales-<command>` sub-skill with context prepended
6. Return sales output as-is

## Error Handling

| Scenario | Action |
|----------|--------|
| Extension not installed | Show install command: `./extensions/ai-sales-team/install.sh` |
| Unknown sub-command | List available commands from the table above |
| URL unreachable | Pass error through from sales skill |
| No SEO context found | Run normally without context injection, note opportunity to enrich with `/seo technical <url>` first |
