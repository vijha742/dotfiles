# OpenCode

Config for [OpenCode](https://opencode.ai) (v2 on this machine). Everything
portable is tracked here and symlinked to `~/.config/opencode`.

| File | Purpose |
| --- | --- |
| `opencode.json` | plugins (`ponytail`, `opencode-wakatime`) and the `aws-mcp` MCP server |
| `tui.json` | TUI theme |
| `cli.json` | CLI/TUI preferences (diffs, sidebar, thinking, animations) |
| `commands/` | custom slash commands (`/impeccable`) |
| `skills/` | agent skills (`avoid-ai-writing`, `caveman`, `frontend-slides`, `impeccable`, `op-write`) |

Machine-specific files created at runtime (`node_modules/`, package lockfiles,
`service.json`, `.ponytail-active`) are ignored by `.gitignore` and are not
tracked. Auth and session data live outside this directory:

- `~/.local/share/opencode/auth.json` — provider credentials (secret)
- `~/.local/share/opencode/opencode.db` — session history
- `~/.local/state/opencode/` — local state

## Setup on a new machine

1. Install OpenCode:

   ```sh
   curl -fsSL https://opencode.ai/install | bash
   ```

2. Link the config (move any existing directory aside first):

   ```sh
   mv ~/.config/opencode ~/.config/opencode.bak 2>/dev/null || true
   ln -sfn ~/dotfiles/opencode ~/.config/opencode
   ```

3. Install the plugins declared in `opencode.json`:

   ```sh
   opencode plugin add @dietrichgebert/ponytail
   opencode plugin add opencode-wakatime
   ```

4. Log in to providers (GitHub Copilot and Nvidia here):

   ```sh
   opencode auth login
   ```

   To avoid re-authenticating, move credentials securely with
   `opencode auth export` on the old machine and `opencode auth import` on the
   new one.

5. Install runtime dependencies for the extras:

   ```sh
   # aws-mcp server
   curl -LsSf https://astral.sh/uv/install.sh | sh

   # WakaTime plugin
   mkdir -p ~/.wakatime   # then copy ~/.wakatime.cfg with your API key
   ```

6. Verify:

   ```sh
   opencode plugin list
   opencode auth list
   ```

## Skill notes

`skills/frontend-slides` is the upstream skill checkout; its `.git/` and Claude
plugin duplicate (`plugins/`) are not tracked because OpenCode only needs the
top-level `SKILL.md` and companion files.

`skills/impeccable/scripts/bin/` holds a platform-specific binary and is not
tracked; the launcher downloads it on first run.
