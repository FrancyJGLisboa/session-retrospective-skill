#!/usr/bin/env bash
set -euo pipefail

# Session Retrospective Skill — Cross-platform installer
# Detects your AI coding tool and installs the appropriate format.

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
BOLD='\033[1m'
DIM='\033[2m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
NC='\033[0m'

installed=0

install_claude_code() {
    local target="$HOME/.claude/skills/session-retrospective-skill"
    if [ "$REPO_DIR" = "$target" ]; then
        echo -e "${GREEN}Claude Code${NC}: Already installed at $target"
        installed=1
        return
    fi
    mkdir -p "$target/references"
    cp "$REPO_DIR/SKILL.md" "$target/SKILL.md"
    cp "$REPO_DIR/references/sop-output-template.md" "$target/references/sop-output-template.md"
    echo -e "${GREEN}Claude Code${NC}: Installed to $target"
    installed=1
}

install_copilot() {
    local root
    root="$(git rev-parse --show-toplevel 2>/dev/null || echo ".")"
    local target="$root/.github/prompts"
    mkdir -p "$target/references"
    cp "$REPO_DIR/copilot/what-did-you-do-to-solve-this.prompt.md" "$target/what-did-you-do-to-solve-this.prompt.md"
    cp "$REPO_DIR/copilot/references/sop-output-template.md" "$target/references/sop-output-template.md"
    echo -e "${GREEN}GitHub Copilot${NC}: Installed to $target/"
    echo -e "${DIM}  what-did-you-do-to-solve-this.prompt.md${NC}"
    echo -e "${DIM}  references/sop-output-template.md${NC}"
    echo -e "${DIM}  Use in VS Code: open Copilot Chat > type #what-did-you-do-to-solve-this${NC}"
    installed=1
}

echo -e "${BOLD}Session Retrospective Skill — Installer${NC}"
echo ""

case "${1:-all}" in
    claude|claude-code)
        install_claude_code
        ;;
    copilot|github-copilot)
        install_copilot
        ;;
    all)
        install_claude_code
        install_copilot
        ;;
    *)
        echo "Usage: ./install.sh [claude|copilot|all]"
        echo ""
        echo "  claude   — Install for Claude Code (~/.claude/skills/)"
        echo "  copilot  — Install for GitHub Copilot (.github/prompts/)"
        echo "  all      — Install for all detected tools (default)"
        exit 1
        ;;
esac

if [ "$installed" -gt 0 ]; then
    echo ""
    echo -e "${GREEN}Done.${NC}"
fi
