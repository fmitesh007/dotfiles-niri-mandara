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

## Notes

- These are my machine's settings (keyboard layout, outputs). Prune anything you don't use from `niri/config.d/50-startup.kdl` and `niri/config.d/70-binds.kdl`, and set your terminal/app in the binds.
- No secrets are included.
