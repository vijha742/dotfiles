#!/usr/bin/env bash
# =============================================================================
# Obsidian Dotfiles - Sync Script
# Pulls the latest config from your live vault back into this dotfiles folder.
# Run this whenever you change Obsidian settings and want to commit the update.
# Usage:  ./sync.sh /path/to/your/vault
# =============================================================================

set -euo pipefail

CYAN='\033[0;36m'; GREEN='\033[0;32m'; NC='\033[0m'
info()    { echo -e "${CYAN}[SYNC]${NC} $*"; }
success() { echo -e "${GREEN}[OK]${NC}   $*"; }

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VAULT="${1:-$(pwd)}"
OBSIDIAN_DIR="$VAULT/.obsidian"

CONFIG_FILES=(
  appearance.json app.json backlink.json canvas.json
  community-plugins.json core-plugins.json core-plugins-migration.json
  daily-notes.json graph.json hotkeys.json page-preview.json
  templates.json types.json
)

info "Syncing config files..."
for f in "${CONFIG_FILES[@]}"; do
  cp "$OBSIDIAN_DIR/$f" "$DOTFILES_DIR/.obsidian/$f" && success "$f"
done

info "Syncing snippets..."
cp "$OBSIDIAN_DIR/snippets/"*.css "$DOTFILES_DIR/.obsidian/snippets/"

info "Syncing theme..."
cp "$OBSIDIAN_DIR/themes/AnuPpuccin/theme.css"    "$DOTFILES_DIR/.obsidian/themes/AnuPpuccin/"
cp "$OBSIDIAN_DIR/themes/AnuPpuccin/manifest.json" "$DOTFILES_DIR/.obsidian/themes/AnuPpuccin/"

info "Syncing templates..."
cp "$VAULT/TEMPLATE/"*.md "$DOTFILES_DIR/TEMPLATE/"

success "━━━ Sync complete. Review changes with git diff, then commit. ━━━"

