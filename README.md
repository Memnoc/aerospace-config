# AeroSpace Config (COSMIC-style Keybindings)

A macOS configuration for [AeroSpace](https://github.com/nikitabobko/AeroSpace) that mirrors the
[COSMIC](https://github.com/pop-os/cosmic-comp) tiling window manager defaults, so muscle memory carries
over between COSMIC on Linux and macOS. Super maps to Option.

## Installation

1. Install AeroSpace via Homebrew:
   ```bash
   brew install --cask nikitabobko/tap/aerospace
   ```

   Optional extras (started from `after-startup-command`): `borders` draws the focused window
   outline, `sketchybar` is the top panel (config in `sketchybar/`):
   ```bash
   brew tap felixkratz/formulae && brew install borders sketchybar blueutil
   ```
   The panel expects the macOS menu bar set to auto-hide (System Settings > Control Center).
   `blueutil` drives the Bluetooth toggle in the panel's control centre popup.
   AltTab (`brew install --cask alt-tab`) handles Option-Tab.
   Karabiner-Elements (`brew install --cask karabiner-elements`) makes a lone Option tap send
   Command-Space (Spotlight). Copy the rule, then enable it under
   Complex Modifications > Add rule:
   ```bash
   mkdir -p ~/.config/karabiner/assets/complex_modifications
   cp karabiner/cosmic-super-tap.json ~/.config/karabiner/assets/complex_modifications/
   ```

2. Clone this repo to `~/.config/aerospace`. `cosmic-actions.py` is called from there and needs
   `/opt/homebrew/bin/python3`.

3. Launch AeroSpace, grant it Accessibility access, then reload:
   ```bash
   aerospace reload-config
   ```

## Keybindings

See [COSMIC-SHORTCUTS.md](COSMIC-SHORTCUTS.md) for the full list and the differences from COSMIC.

## Customization

Edit `~/.config/aerospace/aerospace.toml` to:

- Change launched apps (Ghostty, Finder, Firefox)
- Adjust gap sizes in the `[gaps]` section
- Add workspace-to-monitor assignments
- Modify keybindings to taste

## License

MIT
