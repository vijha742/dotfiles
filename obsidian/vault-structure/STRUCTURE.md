# Vault Folder Structure

This documents the top-level folder layout of the vault so you can recreate
it on any machine. The `install.sh` script creates the essential ones automatically.

## Core Folders

```
vault/
│
├── _inbox/              # Drop zone for new, unsorted notes
│
├── TEMPLATE/            # Templater / core template files (tracked in dotfiles)
│   ├── Daily Template.md
│   ├── WEEKLY TEMPLATE.md
│   ├── DSA Template.md
│   ├── Project Template.md
│   ├── YouTube Template.md
│   ├── BLOG template.md
│   ├── Contest template.md
│   └── Zettelkasten method.md
│
├── Diary/               # Time-based journaling
│   └── YYYY/
│       ├── Daily/       # Daily notes (linked in daily-notes.json)
│       └── Weekly/
│
├── Projects/            # Active project notes
├── Archive/             # Finished / deprecated content
├── Clippings/           # Web clippings, saved articles
├── Books/               # Book notes & reviews
├── Courses/             # Course / learning notes
├── Anime/               # Media tracking — anime
├── Movies/              # Media tracking — movies
├── YouTube/             # YouTube video notes
├── Webpages/            # Saved webpage notes
├── LeetCode/            # DSA problem notes
├── Technologies/        # Tech deep-dives
├── Blogs/               # Blog drafts / published posts
├── Events/              # Events, conferences, hackathons
├── Story/               # Creative writing
├── Job/                 # Job hunting / applications
├── Improvement/         # Self-improvement notes
│
├── Excalidraw/          # Excalidraw drawings
│   └── Scripts/         # Excalidraw scripts
│
├── assets/              # Attachments folder (images, PDFs, etc.)
│                        # Obsidian is set to save attachments here per-note
│
├── HOMEPAGE.md          # Homepage (opened by Homepage plugin on startup)
├── VAULT.md             # Vault index / meta note
│
└── .obsidian/           # Obsidian config (tracked in dotfiles)
```

## Hidden / System Folders (Not tracked)

```
├── .git/                # Git repo for the vault
├── .gitignore           # Excludes workspace.json, personal logs, etc.
├── raw/                 # Raw / unprocessed imports
├── semanticSearch/      # Semantic search index (auto-generated)
├── .kb-metadata/        # KB Assistant metadata
├── .vault_index/        # Vault index cache
├── __pycache__/         # Python cache (from any scripts)
└── .obsidian-semantic/  # Semantic plugin data
```

## Naming Conventions

| Pattern | Meaning |
|---|---|
| `_inbox` | Underscore prefix = system/meta folder |
| `TEMPLATE/` | Uppercase = special system folders |
| `HOMEPAGE.md` | Uppercase = special root-level files |
| `01Index.md` | Numbered prefix = navigation index files |
| `assets/` | Per-note folder for attachments (`./assets`) |

## cssclasses Used

| Class | Effect |
|---|---|
| `dashboard` | Wide layout, flex-wrap columns for dashboard notes |
| `kb-assistant-dashboard` | Styled card layout for KB assistant |
| `e-matrix` | Eisenhower matrix kanban layout (2×2 grid) |

