# Obsidian Dotfiles

> Personal Obsidian configuration — theme, plugins, CSS snippets, templates, and vault structure — ready to drop into any new vault.

---

## What's Included

```
obsidian/
├── .obsidian/                    # Drop into vault root as-is
│   ├── appearance.json           # Theme, fonts, enabled snippets
│   ├── app.json                  # Editor settings (vim mode, line numbers…)
│   ├── backlink.json             # Backlink panel config
│   ├── canvas.json               # Canvas snap settings
│   ├── community-plugins.json    # List of enabled community plugins
│   ├── core-plugins.json         # Enabled/disabled core plugins
│   ├── core-plugins-migration.json
│   ├── daily-notes.json          # Daily notes folder + template path
│   ├── graph.json                # Graph view colours and physics
│   ├── hotkeys.json              # Custom keybindings
│   ├── page-preview.json
│   ├── templates.json            # Core templates folder
│   ├── types.json                # Property type definitions
│   │
│   ├── snippets/                 # Custom CSS snippets (all enabled by default)
│   │   ├── dashboard.css             → Wide flex dashboard layout
│   │   ├── dashboard-readlength.css  → Dashboard readable-line override
│   │   ├── eishenhower.css           → 2×2 Eisenhower matrix kanban layout
│   │   └── kb-assistant-dashboard.css→ KB assistant styled cards
│   │
│   ├── themes/
│   │   └── AnuPpuccin/           # AnuPpuccin v1.5.0 (dark mode)
│   │       ├── theme.css
│   │       └── manifest.json
│   │
│   ├── fonts/                    # Bundled Times New Roman variants
│   │   ├── Times_New_Roman.ttf
│   │   ├── Times_New_Roman_Bold.ttf
│   │   ├── Times_New_Roman_Bold_Italic.ttf
│   │   └── Times_New_Roman_Italic.ttf
│   │
│   └── plugins/stubs/
│       └── plugins.json          # Plugin manifest (IDs + repos) for reference
│
├── TEMPLATE/                     # Note templates (copy to vault/TEMPLATE/)
│   ├── Daily Template.md
│   ├── WEEKLY TEMPLATE.md
│   ├── DSA Template.md
│   ├── Project Template.md
│   ├── YouTube Template.md
│   ├── BLOG template.md
│   ├── Contest template.md
│   └── Zettelkasten method.md
│
├── vault-structure/
│   └── STRUCTURE.md              # Full folder structure reference
│
├── install.sh                    # One-command setup for a new vault
└── sync.sh                       # Pull live config back into dotfiles
```

---

## Quick Setup

### Automated (recommended)

```bash
# Clone your dotfiles repo (or navigate to it)
cd ~/dotfiles

# Run the installer, pointing it at the new vault
./obsidian/install.sh ~/path/to/new-vault
```

Then open Obsidian, trust the vault, and install the community plugins listed below.

### Manual

1. Copy `.obsidian/` into your vault root (back up any existing `.obsidian/` first).
2. Copy `TEMPLATE/` into your vault root.
3. Open Obsidian → **Settings → Community Plugins → Browse** → install all 12 plugins.

---

## Community Plugins

These are listed in `.obsidian/community-plugins.json` and must be installed manually through Obsidian (Obsidian doesn't allow bundling plugin binaries in dotfiles).

| Plugin | Author | Purpose |
|---|---|---|
| **Excalidraw** | zsviczian | Infinite whiteboard / visual thinking |
| **Kanban** | mgmeyers | Markdown-backed Kanban boards |
| **Reading Time** | avr | Reading time estimate in status bar |
| **Dataview** | blacksmithgu | Query engine for your notes |
| **Banners** | noatpad | Banner images at the top of notes |
| **Calendar** | liamcain | Calendar widget + daily note nav |
| **Homepage** | mirnovov | Opens `HOMEPAGE.md` on startup |
| **Buttons** | shabegom | Clickable buttons in notes |
| **Periodic Notes** | liamcain | Daily, weekly, monthly note flows |
| **Templater** | SilentVoid13 | Advanced templates with JS/date logic |
| **WakaTime** | wakatime | Tracks time spent writing in Obsidian |
| **YouTube Links** | aamodkore | YouTube thumbnail embeds in notes |

---

## Appearance & Fonts

| Setting | Value |
|---|---|
| **Theme** | AnuPpuccin (dark) |
| **Base font size** | 16 px |
| **Interface font** | JetBrains Mono, American Typewriter |
| **Text (editor) font** | Hack Nerd Font, Hack Nerd Font Mono |
| **Monospace font** | Hack Nerd Font Mono |
| **Ribbon** | Hidden |
| **View header** | Visible |
| **Inline title** | Hidden |
| **Default view** | Source mode |

> **Font install note:** JetBrains Mono and Hack Nerd Font must be installed on the system — Obsidian reads them from the OS. Get them from [Nerd Fonts](https://www.nerdfonts.com/font-downloads).

---

## Editor Settings

| Setting | Value |
|---|---|
| **Vim mode** | ✅ Enabled |
| **Line numbers** | ✅ Enabled |
| **Show inline title** | ❌ Off |
| **Properties display** | Visible |
| **Default view mode** | Source |
| **New file location** | `_inbox/` |
| **Attachment folder** | `./assets` (relative to note) |
| **Always update links** | ✅ Yes |

---

## Custom Hotkeys

| Shortcut | Action |
|---|---|
| `Alt+K` | Create new Kanban board |
| `Alt+Shift+K` | Convert note to Kanban |
| `Alt+/` | Cycle list / checklist |
| `Alt+H` | Insert tag |
| `Alt+→` | Switch theme |
| `Alt+S` | Start slides presentation |
| `Alt+F` | Open file explorer |
| `Ctrl+M` | Move file |
| `Alt+C` | WakaTime API key |

---

## CSS Snippets

All snippets are enabled by default via `appearance.json`.

| Snippet | What it does |
|---|---|
| `dashboard.css` | Turns any note with `cssclasses: dashboard` into a wide flex-column dashboard layout. Hides list bullets, removes indent guides, makes top-level lists into responsive columns. |
| `dashboard-readlength.css` | Overrides readable line width constraint inside dashboard notes so they always span full width. |
| `eishenhower.css` | Styles a Kanban board with `e-matrix` in a lane ID into a 2×2 Eisenhower priority matrix grid. Each quadrant gets a distinct pastel background. |
| `kb-assistant-dashboard.css` | Styled card layout for KB assistant dashboard notes — gradient headers, bordered Dataview tables, rounded code blocks. |

---

## Templates Reference

| Template | Usage |
|---|---|
| `Daily Template.md` | Daily note — Dataview task query + journal sections |
| `WEEKLY TEMPLATE.md` | Weekly log — day-by-day sections |
| `DSA Template.md` | LeetCode / DSA problem — frontmatter + pseudocode |
| `Project Template.md` | Project kickoff — Aim, Use Case, Tech, Prototype |
| `YouTube Template.md` | Video note — main ideas, timestamps, takeaways, actions |
| `BLOG template.md` | Blog post draft skeleton |
| `Contest template.md` | Competitive programming contest log |
| `Zettelkasten method.md` | Atomic Zettelkasten note — ID, content, links, tags |

---

## Keeping Dotfiles in Sync

Whenever you change Obsidian settings and want to persist them back to dotfiles:

```bash
# From your dotfiles repo root
./obsidian/sync.sh ~/path/to/your/vault

# Then review and commit
git diff obsidian/
git add obsidian/
git commit -m "obsidian: sync settings"
```

The `sync.sh` script copies back: config JSONs, CSS snippets, theme files, and templates.

---

## What Is NOT Tracked

The following are intentionally excluded (personal data / auto-generated / too large):

| Path | Reason |
|---|---|
| `workspace.json` | Machine-specific open tabs & panel layout |
| `workspace-mobile.json` | Mobile-specific layout |
| `Diary/` notes | Personal journal entries |
| `Vikas Jha/` folder | Personal notes |
| `assets/` | Attachments / images |
| `Archive/LLM-conversations/` | Personal AI chat logs |
| `.kb-metadata/`, `.vault_index/`, `semanticSearch/` | Auto-generated indexes |
| `Excalidraw/` drawings | Large binary-ish files |
| Plugin binaries (`.obsidian/plugins/*/main.js`) | Must be installed via Obsidian |

Add these to your vault's `.gitignore` if tracking the vault itself in git.

---

## Suggested `.gitignore` for the Vault

```gitignore
# Personal notes
Vikas Jha/
Archive/LLM-conversations/

# Workspace state (machine-specific)
.obsidian/workspace.json
.obsidian/workspace-mobile.json

# Plugin binaries (reinstalled via Obsidian)
.obsidian/plugins/*/main.js
.obsidian/plugins/*/styles.css

# Auto-generated indexes
semanticSearch/
.vault_index/
.kb-metadata/
.obsidian-semantic/
__pycache__/
raw/

# Large assets (optional — remove if you want to track them)
# assets/
```

