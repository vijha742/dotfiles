# Hi!

This repository contains my personal dotfiles, which I use on my linux machine.
It contains dotfiles for following :
- Neovim (Editor)
- Tmux (Terminal Multiplexer)
- i3wm (Window Manager)
- alacritty (Terminal Emulator)
- dunst (Notification Daemon)
- greenclip (Clipboard Manager)
- picom (Compositor)
- polybar (Bar)
- rofi (Menu)
- starship (Shell Prompt)
- OpenCode (AI coding agent) — see `opencode/README.md`

## Firefox extensions

`firefox-extensions.tsv` lists all 13 extensions I use (name ⇥ AMO URL).
On a new machine, open every add-on page in tabs and click **Add** on each
(Firefox blocks scripted installs, so that part is manual):

```sh
firefox $(cut -f2 ~/dotfiles/firefox-extensions.tsv)
```

On machines where I have root, `~/policies.json` can force-install the same set
by copying it to `/etc/firefox/policies/policies.json`.
