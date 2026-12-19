# dotfiles: niri + mandara

My personal config for the [niri](https://github.com/YaLTeR/niri) Wayland compositor and the [Mandara](https://mandaraverse.dev) shell.

## What's inside

- `niri/` — `config.kdl` + modular `config.d/` (input, layout, window rules, env, startup, animations, binds, layer rules). **Keybinds are Mandara-oriented** (`config.d/70-binds.kdl` uses `mandara msg ...` for launcher/sidebar/session/clipboard/screenshot/media; window/workspace binds are native niri).
- `mandara/` — `config.toml`, `greeter.toml`, saved looks, and profiles. (The `generated/` cache is intentionally not tracked; Mandara regenerates it.)

## Install

```bash
git clone https://github.com/fmitesh007/dotfiles-niri-mandara.git
cd dotfiles-niri-mandara
./install.sh            # copies into ~/.config (backs up existing)
# or
./install.sh --link     # symlink (good for keeping the repo as the source of truth)
# or
./install.sh --dry-run  # preview
```

Existing `~/.config/niri` and `~/.config/mandara` are backed up to `*.bak-<timestamp>` before being replaced.

## After install

- **niri** — reloads on save; or log out/in. Verify with `niri validate`.
- **mandara** — restart the shell/service so it reads the new config.
- Edit `mandara/config.toml` → `[wallpaper].source.path` to point at your own wallpaper.

## Umbriel (mandara) keybinds

`umbriel/umbriel.toml` is the Mandara/Umbriel keybind config (generated from my setup, with paths normalized). Install it if you use Umbriel:

```bash
mkdir -p ~/.config/umbriel
cp umbriel/umbriel.toml ~/.config/umbriel/umbriel.toml
```

## Keybinds (cheat sheet)

Edit `~/.config/niri/config.d/70-binds.kdl` to change any of these (niri reloads on save).

| Bind | Action |
|---|---|
| `Mod+Space` | Mandara launcher/search |
| `Mod+B` | Mandara sidebar |
| `Alt+V` | Mandara clipboard panel |
| `Mod+Shift+E` / `Ctrl+Alt+Del` | Mandara session menu |
| `Mod+Shift+S` / `Ctrl+Print` | Screenshot region (Mandara) |
| `Print` / `Alt+Print` | Screenshot screen/window (Mandara) |
| `Mod+Shift+T` | Toggle theme mode |
| `Ctrl+Shift+W` | Wallpaper picker |
| `Mod+Return` / `Mod+T` | Terminal (`alacritty` — edit to yours) |
| `Mod+E` | File manager (`nautilus` — change to thunar/dolphin/pcmanfm if you want) |
| `Mod+/` / `Mod+,` | Hotkey overlay (shows configured binds). To change binds, edit `niri/config.d/70-binds.kdl`. |
| `Mod+Q` | Close window |
| `Mod+A` | Toggle float |
| `Mod+D` | Maximize column |
| `Mod+F` | Fullscreen |
| `Mod+R` | Cycle column width (`Mod+-/=` fine resize) |
| `Mod+H/J/K/L` (or arrows) | Focus/move windows |
| `Mod+1-9` | Workspaces |
| `Alt+Tab` | Window switcher (Mandara) |
| Media/brightness keys | Volume/brightness/media via Mandara |

## Notes

- Set your terminal/file manager in `niri/config.d/70-binds.kdl` (look for the "Apps" section).
- **Editable binds:** all keybinds live in `~/.config/niri/config.d/70-binds.kdl` (niri auto-reloads on save). The `Mod+/` overlay shows them but isn't editable itself — edit that file to add/change binds.
- These are my machine's settings (keyboard layout, outputs). Prune anything you don't use from `niri/config.d/50-startup.kdl` and `niri/config.d/70-binds.kdl`.
- No secrets are included.
