# Raycast

[Script Commands](https://manual.raycast.com/script-commands) for Raycast: `scripts/` for Windows
(PowerShell), `scripts-macos/` for macOS (bash). The two live in separate folders so each Raycast
indexes only the commands it can run.

## Windows

Every `scripts/*.ps1` carries a `# @raycast.*` header; Raycast indexes the folder once it is
registered under **Settings → Script Commands → Script Folders**.

Raycast is pointed at `C:\Users\marti\raycast-scripts`. Make that a junction into this repo so
edits here are live without touching Raycast again:

```powershell
cmd /c mklink /J C:\Users\marti\raycast-scripts C:\Users\marti\repos\dotfiles\raycast\scripts
```

New files need a re-scan (toggle the folder off/on, or run "Reload Script Commands"); header
edits are picked up live. Hotkey or alias: find the command in Raycast, `Ctrl+K` →
Configure Command.

## macOS

Point Raycast straight at the repo folder: **Settings → Extensions → Script Commands → Add
Directories** → `<repo>/raycast/scripts-macos`. Each `linecast-*.sh` is a header plus one line
that hands over to `lib/linecast-window.sh`, which has no `@raycast` header and so is not listed.

- **Radar Map** (`linecast-radar-map.sh`, macOS only so far) is the radar zoomed in to the region:
  `linecast radar --zoom 2`, about 2° of latitude top to bottom instead of Radar's 6°, so towns
  and borders are readable under the echoes.
- linecast: `pipx install linecast` (shim at `~/.local/bin/linecast`); upgrade with
  `pipx upgrade linecast`.
- Each command opens its own Alacritty instance (`open -na Alacritty`), windowed at 120×36 with
  decorations, whatever `~/.config/alacritty/alacritty.toml` says. The window closes with
  linecast; after an error (e.g. Tides inland) it waits for a key so the message is readable.

## The linecast commands

Open one of [linecast](https://github.com/ashuttl/linecast)'s apps (weather, sunshine, moon,
sky, tides, radar, maps) in an Alacritty window. The optional argument is a location, e.g.
`Weather Prague`; without it linecast uses its saved location (`linecast location set "..."`)
or IP geolocation.

- Windows linecast: `uv tool install linecast` (shim at `~/.local/bin/linecast.exe`); upgrade with
  `uv tool upgrade linecast`; settings in `~/.config/linecast/config.json`.
- Windows terminal: Alacritty, config in [`../alacritty`](../alacritty). Window size is overridden per
  command with `-o window.dimensions.*` in each script.
- For `--icons nerd` glyphs install a Nerd Font and switch the Alacritty `[font]` family.
