#!/usr/bin/env bash
set -euo pipefail

main() {
    echo "→ Uninstalling AI Sales Team extension..."

    # Remove the seo-sales bridge skill and agent
    rm -rf "${HOME}/.claude/skills/seo-sales"
    echo "  ✓ Removed seo-sales skill"

    rm -f "${HOME}/.claude/agents/seo-sales.md"
    echo "  ✓ Removed seo-sales agent"

    # Remove the upstream sales skills
    SALES_SKILLS=(
        sales
        sales-prospect
        sales-research
        sales-qualify
        sales-contacts
        sales-outreach
        sales-followup
        sales-prep
        sales-proposal
        sales-objections
        sales-icp
        sales-competitors
        sales-report
        sales-report-pdf
    )

    echo "  → Removing upstream sales skills..."
    for skill in "${SALES_SKILLS[@]}"; do
        if [ -d "${HOME}/.claude/skills/${skill}" ]; then
            rm -rf "${HOME}/.claude/skills/${skill}"
            echo "    ✓ Removed ${skill}"
        fi
    done

    # Remove upstream agents
    SALES_AGENTS=(sales-company sales-contacts sales-opportunity sales-competitive sales-strategy)
    echo "  → Removing upstream sales agents..."
    for agent in "${SALES_AGENTS[@]}"; do
        if [ -f "${HOME}/.claude/agents/${agent}.md" ]; then
            rm -f "${HOME}/.claude/agents/${agent}.md"
            echo "    ✓ Removed ${agent}"
        fi
    done

    echo ""
    echo "✓ AI Sales Team extension uninstalled."
    echo "  Python packages (reportlab, beautifulsoup4) were not removed."
    echo "  To remove: pip3 uninstall reportlab beautifulsoup4"
}

main "$@"
