#!/usr/bin/env bash
# =============================================================================
# Claude Folder Setup — Installer for macOS / Linux
# https://github.com/YOUR_USERNAME/claude-folder-setup
# =============================================================================

set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="$HOME/.claude"
CLAUDE_MD="$HOME/CLAUDE.md"

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BOLD='\033[1m'
NC='\033[0m'

log()    { echo -e "${GREEN}✔${NC} $1"; }
warn()   { echo -e "${YELLOW}⚠${NC}  $1"; }
error()  { echo -e "${RED}✖${NC} $1"; exit 1; }
header() { echo -e "\n${BOLD}$1${NC}"; }

# ── Backup existing .claude ──────────────────────────────────────────────────
if [ -d "$TARGET" ]; then
  BACKUP="$HOME/.claude.backup.$(date +%Y%m%d_%H%M%S)"
  warn "Existing ~/.claude found. Backing up to $BACKUP"
  cp -r "$TARGET" "$BACKUP"
fi

header "📁 Creating .claude folder structure..."
mkdir -p "$TARGET"/{agents,commands,hooks,rules,skills/frontend-design}
log "Folders created"

# ── Copy all .claude files ───────────────────────────────────────────────────
header "📋 Copying config files..."
cp -r "$REPO_DIR/.claude/." "$TARGET/"
log "Agents, commands, hooks, rules, skills, settings.json copied"

# ── Make hooks executable ────────────────────────────────────────────────────
chmod +x "$TARGET"/hooks/*.sh
log "Hooks made executable"

# ── CLAUDE.md ────────────────────────────────────────────────────────────────
if [ ! -f "$CLAUDE_MD" ]; then
  cp "$REPO_DIR/CLAUDE.md" "$CLAUDE_MD"
  log "CLAUDE.md created at $CLAUDE_MD"
else
  warn "CLAUDE.md already exists at $CLAUDE_MD — skipping (not overwriting)"
fi

header "✅ Done! Claude folder setup complete."
echo ""
echo -e "  ${BOLD}~/.claude${NC}      → agents, commands, hooks, rules, skills, settings"
echo -e "  ${BOLD}~/CLAUDE.md${NC}    → project brain (edit this!)"
echo ""
echo -e "  Next: Open ${BOLD}~/CLAUDE.md${NC} and add your projects and stack."
echo ""
