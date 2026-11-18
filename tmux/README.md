# tmux

Config lives in `.tmux.conf`, symlinked to `~/.tmux.conf`.

Plugins are managed by [tpack](https://github.com/tmuxpack/tpack) (a TPM-compatible
plugin manager with a TUI). The config declares:

- `tmux-plugins/tmux-sensible`
- `tmux-plugins/tmux-resurrect`

## Setup on a new machine

1. Install requirements: `tmux` (1.9+), `git`, `bash`.

2. Install the `tpack` binary:

   ```sh
   # Debian / Ubuntu / Mint (grab the .deb from the releases page first)
   sudo dpkg -i tpack_*.deb

   # Arch
   yay -S tpack-bin

   # macOS / Linux via Homebrew
   brew install tmuxpack/tpack/tpack

   # Any system with Go
   go install github.com/tmuxpack/tpack/cmd/tpack@latest
   ```

3. Link the config:

   ```sh
   ln -sfn ~/dotfiles/tmux/.tmux.conf ~/.tmux.conf
   ```

4. Start tmux and install the plugins with **`prefix + I`**
   (`prefix` is `C-a` in this config). The tpack TUI is **`prefix + T`**.

## Everyday use

| Action | Command |
| --- | --- |
| Reload config | `prefix + r` |
| Install plugins | `prefix + I` |
| tpack TUI | `prefix + T` |
| Update all plugins | `tpack update` |
| Remove unused plugins | `tpack clean` |

Plugins are cloned into `~/.tmux/plugins`.
