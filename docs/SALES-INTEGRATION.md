# SEO → Sales Integration

How to combine [Claude SEO](https://github.com/AgriciDaniel/claude-seo) and
[AI Sales Team Claude](https://github.com/zubair-trabzada/ai-sales-team-claude)
to turn organic traffic and competitor intelligence into a qualified sales pipeline.

## Why these two tools work together

Claude SEO surfaces who is ranking, what content attracts your target audience, and
which competitors are stealing your traffic. AI Sales Team Claude turns that
intelligence into prospect research, BANT/MEDDIC qualification scores, personalized
outreach sequences, and pipeline reports — without leaving Claude Code.

## Installation

Install both skills independently:

```bash
# Claude SEO
git clone --depth 1 https://github.com/AgriciDaniel/claude-seo.git
bash claude-seo/install.sh

# AI Sales Team Claude
curl -fsSL https://raw.githubusercontent.com/zubair-trabzada/ai-sales-team-claude/main/install.sh | bash
```

## End-to-end workflow

### 1. Identify target accounts from SEO data

Run a competitor backlink audit to surface sites that already link to your rivals —
these are warm accounts with a proven interest in your category.

```
/seo backlinks https://competitor.com
```

Use the referring domains list as your prospecting universe.

### 2. Research each prospect

Feed each high-value domain into AI Sales Team to build a company profile:

```
/sales research https://prospect.com
```

Outputs `COMPANY-RESEARCH.md` with firmographics, size signals, tech stack, and
recent news.

### 3. Audit the prospect's SEO health

Run a page or technical audit on the prospect's site. Weak SEO is a pain point you
can reference in outreach:

```
/seo page https://prospect.com
/seo technical https://prospect.com
```

Note their Core Web Vitals score, missing schema, and content gaps — these become
personalisation hooks.

### 4. Qualify the lead

Score the prospect with BANT and MEDDIC before investing outreach effort:

```
/sales qualify https://prospect.com
```

Outputs `LEAD-QUALIFICATION.md` with a composite score (0–100) and grade
(A+ → D). Focus outreach on A/B-grade accounts.

### 5. Map decision makers

Identify who owns SEO, marketing, or digital at the prospect:

```
/sales contacts https://prospect.com
```

Outputs `DECISION-MAKERS.md` with titles, LinkedIn signals, and recommended
contact order.

### 6. Generate personalised outreach

Use the SEO audit findings as personalisation hooks in a 5-email cold sequence:

```
/sales outreach "prospect.com — weak Core Web Vitals, missing LocalBusiness schema, competitor outranking on 40 keywords"
```

Reference the specific issues Claude SEO surfaced (LCP score, absent schema type,
ranking gap) to write outreach that demonstrates expertise before the first call.

### 7. Prepare for the meeting

```
/sales prep https://prospect.com
```

Outputs `MEETING-PREP.md` with a tailored agenda, anticipated objections, and
suggested discovery questions anchored to their SEO gaps.

### 8. Report the pipeline

```
/sales report-pdf
```

Generates a PDF pipeline report across all prospects researched in the session.

---

## Scoring reference

AI Sales Team scores each prospect on five dimensions:

| Dimension | Weight | What Claude SEO tells you |
|-----------|--------|--------------------------|
| Company Fit | 25% | Industry, size signals from backlink profile |
| Contact Access | 20% | Decision maker mapping |
| Opportunity Quality | 20% | SEO gap size = budget signal |
| Competitive Position | 15% | Where they rank vs. your client |
| Outreach Readiness | 20% | Recent activity, tech stack |

Grade thresholds: **A+** 90–100 · **A** 75–89 · **B** 60–74 · **C** 40–59 · **D** 0–39

---

## Quick-reference command sequence

```bash
# Discovery — find prospects
/seo backlinks https://competitor.com

# For each high-value referring domain:
/sales research https://prospect.com
/seo technical https://prospect.com
/sales qualify https://prospect.com
/sales contacts https://prospect.com
/sales outreach "prospect.com — <key SEO findings>"
/sales prep https://prospect.com

# End of session
/sales report-pdf
```

---

## Related docs

- [Claude SEO Commands](COMMANDS.md)
- [AI Sales Team Claude](https://github.com/zubair-trabzada/ai-sales-team-claude)
- [AI Marketing Claude](https://github.com/zubair-trabzada/ai-marketing-claude) — for post-audit content and ad campaigns
