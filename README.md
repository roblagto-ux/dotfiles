# dotfiles

My Gentoo + Hyprland setup, managed with [GNU Stow](https://www.gnu.org/software/stow/).

![desktop](screenshots/desktop.png)
![terminal](screenshots/terminal.png)

## What's inside

| Part | Tool |
|------|------|
| OS | Gentoo Linux |
| Compositor | Hyprland (Lua config) |
| Shell / bar / launcher | Noctalia, rofi |
| Terminal | kitty (transparent) |
| Shell | zsh |
| Prompt | Oh My Posh ([theme name]) |
| Fetch | fastfetch + poketerm |
| Wallpapers | skwd-wall v2 |
| Music | Riff, sptlrx (synced lyrics) |

## Layout

Each folder is a Stow package that mirrors the home directory:

```
hypr/.config/hypr/hyprland.lua   ->  ~/.config/hypr/hyprland.lua
kitty/.config/kitty/kitty.conf   ->  ~/.config/kitty/kitty.conf
zsh/.zshrc                       ->  ~/.zshrc
bin/.local/bin/skwd-launch       ->  ~/.local/bin/skwd-launch
portage/                         (copied by hand, not stowed)
```

## Install

```bash
sudo emerge --ask app-admin/stow dev-vcs/git
git clone https://github.com/roblagto-ux/dotfiles.git ~/dotfiles
cd ~/dotfiles
stow hypr kitty rofi fastfetch oh-my-posh noctalia sptlrx zsh bash bin
```

Stow refuses to overwrite existing files, so move or delete any default
configs at those paths first.

## Gentoo (Portage) files

The `portage/` folder holds my `make.conf`, `package.use`,
`package.accept_keywords` and the `world` file. These are root-owned, so they
are copied, not symlinked. Review them before using; `00-cpu-flags` is specific
to my hardware (ASUS VivoBook X515EA).

```bash
sudo cp portage/make.conf /etc/portage/
sudo cp -r portage/package.use portage/package.accept_keywords /etc/portage/
sudo emerge --ask --noreplace $(cat portage/world)
```

## Not in this repo

- Wallpapers (too large)
- skwd-wall binaries: built from source from the `skwd-wall`, `skwd-deck`
  and `skwd-paper` repos, installed to `~/.local/bin`
- Noctalia GUI overrides (`~/.local/state/noctalia/settings.toml`)

## Credits

- [Noctalia](https://github.com/noctalia-dev/noctalia-shell)
- [skwd-wall](https://github.com/liixini/skwd-wall)
- [poketerm](https://github.com/chris-wood-mo/poketerm)
- [Oh My Posh](https://ohmyposh.dev), [Night Owl theme] colors
- [rofi themes by yuky2020](https://github.com/yuky2020/rofi-themes)

(vibecoded 50%)
