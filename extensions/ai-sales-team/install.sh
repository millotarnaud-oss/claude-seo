#!/usr/bin/env bash
set -euo pipefail

# AI Sales Team Extension Installer for Claude SEO
# Installs AI Sales Team Claude + deploys the seo-sales bridge skill

main() {
    SEO_SKILL_DIR="${HOME}/.claude/skills/seo"
    SKILL_DIR="${HOME}/.claude/skills/seo-sales"
    AGENT_DIR="${HOME}/.claude/agents"

    echo "════════════════════════════════════════"
    echo "║  AI Sales Team — SEO Extension       ║"
    echo "║  For Claude SEO                      ║"
    echo "════════════════════════════════════════"
    echo ""

    # Check Claude SEO is installed
    if [ ! -d "${SEO_SKILL_DIR}" ]; then
        echo "✗ Claude SEO is not installed."
        echo "  Install it first: curl -fsSL https://raw.githubusercontent.com/AgriciDaniel/claude-seo/main/install.sh | bash"
        exit 1
    fi
    echo "✓ Claude SEO detected"

    # Check Python 3
    if ! command -v python3 >/dev/null 2>&1; then
        echo "✗ Python 3 is required but not installed."
        exit 1
    fi
    echo "✓ Python $(python3 --version 2>&1 | cut -d' ' -f2) detected"

    # Determine source directory
    SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

    # Install AI Sales Team Claude (the upstream skill)
    echo ""
    echo "→ Installing AI Sales Team Claude..."

    TEMP_DIR=$(mktemp -d)
    trap 'rm -rf "${TEMP_DIR}"' EXIT

    if ! command -v git >/dev/null 2>&1; then
        echo "✗ git is required but not found."
        exit 1
    fi

    git clone --depth 1 https://github.com/zubair-trabzada/ai-sales-team-claude.git "${TEMP_DIR}/repo" 2>/dev/null
    echo "  ✓ Cloned ai-sales-team-claude"

    # Run the upstream installer
    bash "${TEMP_DIR}/repo/install.sh"

    # Install the seo-sales bridge skill
    echo ""
    echo "→ Installing seo-sales bridge skill..."
    mkdir -p "${SKILL_DIR}"

    if [ -f "${SCRIPT_DIR}/skills/seo-sales/SKILL.md" ]; then
        cp "${SCRIPT_DIR}/skills/seo-sales/SKILL.md" "${SKILL_DIR}/SKILL.md"
    else
        echo "✗ Bridge skill not found at ${SCRIPT_DIR}/skills/seo-sales/SKILL.md"
        exit 1
    fi
    echo "  ✓ seo-sales skill installed"

    # Install the seo-sales bridge agent
    echo "→ Installing seo-sales bridge agent..."
    mkdir -p "${AGENT_DIR}"

    if [ -f "${SCRIPT_DIR}/agents/seo-sales.md" ]; then
        cp "${SCRIPT_DIR}/agents/seo-sales.md" "${AGENT_DIR}/seo-sales.md"
    else
        echo "✗ Bridge agent not found at ${SCRIPT_DIR}/agents/seo-sales.md"
        exit 1
    fi
    echo "  ✓ seo-sales agent installed"

    echo ""
    echo "✓ AI Sales Team extension installed successfully!"
    echo ""
    echo "Usage (via Claude SEO):"
    echo "  /seo sales prospect https://company.com"
    echo "  /seo sales qualify https://company.com"
    echo "  /seo sales outreach \"company — key SEO findings\""
    echo "  /seo sales report-pdf"
    echo ""
    echo "Usage (standalone):"
    echo "  /sales prospect https://company.com"
    echo "  /sales qualify https://company.com"
    echo ""
    echo "Full docs: extensions/ai-sales-team/README.md"
    echo "To uninstall: ./extensions/ai-sales-team/uninstall.sh"
}

main "$@"
