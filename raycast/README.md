# Raycast (Windows)

[Script Commands](https://manual.raycast.com/script-commands) for Raycast on Windows.
Every `scripts/*.ps1` carries a `# @raycast.*` header; Raycast indexes the folder once it is
registered under **Settings → Script Commands → Script Folders**.

## Install

Raycast is pointed at `C:\Users\marti\raycast-scripts`. Make that a junction into this repo so
edits here are live without touching Raycast again:

```powershell
cmd /c mklink /J C:\Users\marti\raycast-scripts C:\Users\marti\repos\dotfiles\raycast\scripts
```

New files need a re-scan (toggle the folder off/on, or run "Reload Script Commands"); header
edits are picked up live. Hotkey or alias: find the command in Raycast, `Ctrl+K` →
Configure Command.

## scripts/linecast-*.ps1

Open one of [linecast](https://github.com/ashuttl/linecast)'s apps (weather, sunshine, moon,
sky, tides, radar, maps) in an Alacritty window. The optional argument is a location, e.g.
`Weather Prague`; without it linecast uses its saved location (`linecast location set "..."`)
or IP geolocation.

- linecast: `uv tool install linecast` (shim at `~/.local/bin/linecast.exe`); upgrade with
  `uv tool upgrade linecast`; settings in `~/.config/linecast/config.json`.
- Terminal: Alacritty, config in [`../alacritty`](../alacritty). Window size is overridden per
  command with `-o window.dimensions.*` in each script.
- For `--icons nerd` glyphs install a Nerd Font and switch the Alacritty `[font]` family.
