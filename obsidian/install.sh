#!/usr/bin/env bash
# =============================================================================
# Obsidian Dotfiles - Install Script
# Sets up Obsidian config in a target vault by symlinking or copying files.
# Usage:  ./install.sh /path/to/your/vault
# =============================================================================

set -euo pipefail

# ── Helpers ──────────────────────────────────────────────────────────────────
RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'; CYAN='\033[0;36m'; NC='\033[0m'
info()    { echo -e "${CYAN}[INFO]${NC}  $*"; }
success() { echo -e "${GREEN}[OK]${NC}    $*"; }
warn()    { echo -e "${YELLOW}[WARN]${NC}  $*"; }
error()   { echo -e "${RED}[ERR]${NC}   $*" >&2; exit 1; }

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# ── Target vault ─────────────────────────────────────────────────────────────
VAULT="${1:-}"
if [[ -z "$VAULT" ]]; then
  echo -e "${CYAN}Usage:${NC} $0 /path/to/your/vault"
  echo "       If no path is given, the current directory is used."
  VAULT="$(pwd)"
fi

[[ -d "$VAULT" ]] || error "Vault path does not exist: $VAULT"
info "Target vault: $VAULT"
OBSIDIAN_DIR="$VAULT/.obsidian"

# ── Mode ─────────────────────────────────────────────────────────────────────
MODE="${INSTALL_MODE:-copy}"   # 'copy' or 'symlink'
info "Install mode: $MODE (set INSTALL_MODE=symlink for symlinks instead)"

backup_and_install() {
  local src="$1"
  local dst="$2"

  if [[ -e "$dst" || -L "$dst" ]]; then
    warn "Backing up existing: $dst → ${dst}.bak"
    mv "$dst" "${dst}.bak"
  fi

  if [[ "$MODE" == "symlink" ]]; then
    ln -s "$src" "$dst"
  else
    if [[ -d "$src" ]]; then
      cp -r "$src" "$dst"
    else
      cp "$src" "$dst"
    fi
  fi
  success "$dst"
}

# ── 1. Core .obsidian config files ───────────────────────────────────────────
info "Installing core config files..."
mkdir -p "$OBSIDIAN_DIR"

CONFIG_FILES=(
  "appearance.json"
  "app.json"
  "backlink.json"
  "canvas.json"
  "community-plugins.json"
  "core-plugins.json"
  "core-plugins-migration.json"
  "daily-notes.json"
  "graph.json"
  "hotkeys.json"
  "page-preview.json"
  "templates.json"
  "types.json"
)
for f in "${CONFIG_FILES[@]}"; do
  backup_and_install "$DOTFILES_DIR/.obsidian/$f" "$OBSIDIAN_DIR/$f"
done

# ── 2. CSS Snippets ───────────────────────────────────────────────────────────
info "Installing CSS snippets..."
mkdir -p "$OBSIDIAN_DIR/snippets"
for css in "$DOTFILES_DIR/.obsidian/snippets/"*.css; do
  fname="$(basename "$css")"
  backup_and_install "$css" "$OBSIDIAN_DIR/snippets/$fname"
done

# ── 3. Theme ─────────────────────────────────────────────────────────────────
info "Installing AnuPpuccin theme..."
mkdir -p "$OBSIDIAN_DIR/themes/AnuPpuccin"
backup_and_install "$DOTFILES_DIR/.obsidian/themes/AnuPpuccin/theme.css"    "$OBSIDIAN_DIR/themes/AnuPpuccin/theme.css"
backup_and_install "$DOTFILES_DIR/.obsidian/themes/AnuPpuccin/manifest.json" "$OBSIDIAN_DIR/themes/AnuPpuccin/manifest.json"

# ── 4. Fonts ──────────────────────────────────────────────────────────────────
info "Installing bundled fonts (Times New Roman variants)..."
mkdir -p "$OBSIDIAN_DIR/fonts"
for font in "$DOTFILES_DIR/.obsidian/fonts/"*; do
  backup_and_install "$font" "$OBSIDIAN_DIR/fonts/$(basename "$font")"
done

# ── 5. TEMPLATE folder ───────────────────────────────────────────────────────
info "Installing note templates..."
mkdir -p "$VAULT/TEMPLATE"
for tpl in "$DOTFILES_DIR/TEMPLATE/"*.md; do
  fname="$(basename "$tpl")"
  backup_and_install "$tpl" "$VAULT/TEMPLATE/$fname"
done

# ── 6. Community plugins notice ──────────────────────────────────────────────
echo ""
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${YELLOW}  MANUAL STEP REQUIRED: Install Community Plugins${NC}"
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo "  Open Obsidian → Settings → Community Plugins → Browse"
echo "  Install these plugins (listed in .obsidian/plugins/stubs/plugins.json):"
echo ""
echo "    1. Excalidraw             (zsviczian)"
echo "    2. Kanban                 (mgmeyers)"
echo "    3. Reading Time           (avr)"
echo "    4. Dataview               (blacksmithgu)"
echo "    5. Banners                (noatpad)"
echo "    6. Calendar               (liamcain)"
echo "    7. Homepage               (mirnovov)"
echo "    8. Buttons                (shabegom)"
echo "    9. Periodic Notes         (liamcain)"
echo "   10. Templater              (SilentVoid13)"
echo "   11. WakaTime               (wakatime)"
echo "   12. YouTube Links          (aamodkore)"
echo ""
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

# ── 7. Vault folder scaffold ─────────────────────────────────────────────────
info "Creating recommended vault folder structure..."
FOLDERS=(
  "_inbox"
  "TEMPLATE"
  "Diary/$(date +%Y)/Daily"
  "Diary/$(date +%Y)/Weekly"
  "Projects"
  "Archive"
  "Excalidraw/Scripts"
  "assets"
  "Clippings"
  "Books"
  "Courses"
)
for folder in "${FOLDERS[@]}"; do
  mkdir -p "$VAULT/$folder"
  success "Created: $VAULT/$folder"
done

# ── Done ──────────────────────────────────────────────────────────────────────
echo ""
success "━━━ All done! Open Obsidian, trust the vault, then install plugins. ━━━"
echo ""
echo -e "${CYAN}Tip:${NC} Set JetBrains Mono as Interface font and Hack Nerd Font as"
echo "     Text font in Obsidian → Appearance for the full experience."
echo ""

