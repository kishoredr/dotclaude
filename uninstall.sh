#!/usr/bin/env bash
# Claude Folder Setup — Uninstaller (macOS / Linux)

set -e

TARGET="$HOME/.claude"
CLAUDE_MD="$HOME/CLAUDE.md"
YELLOW='\033[1;33m'; RED='\033[0;31m'; NC='\033[0m'

read -p "$(echo -e "${RED}Remove ~/.claude and ~/CLAUDE.md? This cannot be undone. [y/N]: ${NC}")" confirm
[[ "$confirm" =~ ^[Yy]$ ]] || { echo "Aborted."; exit 0; }

[ -d "$TARGET" ]   && rm -rf "$TARGET"   && echo -e "${YELLOW}Removed ~/.claude${NC}"
[ -f "$CLAUDE_MD" ] && rm "$CLAUDE_MD"   && echo -e "${YELLOW}Removed ~/CLAUDE.md${NC}"

echo "Uninstall complete."
