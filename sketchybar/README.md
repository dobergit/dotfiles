# SketchyBar

A Raycast-styled [SketchyBar](https://github.com/FelixKratz/SketchyBar) config,
integrated with [AeroSpace](https://github.com/nikitabobko/AeroSpace).

```
  [ apple ] [ workspaces ] [ front app ] ......  cpu  ram  net │ vol  bat │ clock
```

Graphite/iOS-system palette, condensed **monochrome** stat pills that colorize
only on warning, hairline separators between groups, and — the signature touch —
**click any stat to drop a rounded, blurred tooltip card** with detailed rows.

- **Workspaces** — one item per AeroSpace workspace. Focused = bright highlight
  pill (Raycast selected-row look); workspaces with windows = dim letter; **empty
  workspaces are hidden**. Click to jump.
- **Front app** — focused application name (secondary text).
- **Stats** — CPU load, RAM used, network throughput, volume, battery. Icons are
  neutral grey; the value turns yellow/red (or green for battery) on state.
  **Click a stat** → a card with the full breakdown (top processes, memory
  pressure, SSID/IP, battery health/cycles, …). Cards open on whichever display
  your cursor is on and dismiss when you leave the bar.
- **Clock** — HH:MM; click → date, uptime, time zone, *Open Calendar*.

## Architecture

Two small shared libraries keep the widgets tiny and consistent:

- **`style.sh`** — item factories sourced by `sketchybarrc`:
  `add_pill` / `add_stat_pill` (pill + popup), `add_sep`, `add_tip_head`,
  `add_tip_row` (two-column card rows), `wire_popup`.
- **`plugins/lib/stat_widget.sh`** — a dispatcher. Each stat plugin defines
  `update_pill` (runs on the timer) and optionally `populate_popup` (runs in the
  background the first time the card opens, throttled by `POP_FRESH_TTL`), then
  calls `stat_widget_main`. The lib routes `mouse.clicked` → toggle card +
  populate, and `mouse.exited.global` → dismiss.

Adding a new stat = one item file (pill + tip rows) + one plugin file
(`update_pill` / `populate_popup`).

## Layout (stow)

The real config lives at `sketchybar/.config/sketchybar` and is symlinked to
`~/.config/sketchybar`:

```sh
cd ~/projects/dotfiles
stow sketchybar   # or: ln -snf "$PWD/sketchybar/.config/sketchybar" ~/.config/sketchybar
```

## Dependencies

```sh
brew install --cask font-jetbrains-mono-nerd-font   # bar font + glyphs
brew install felixkratz/formulae/sketchybar
brew services start sketchybar
```

Everything reads from built-in macOS tools (`top`, `vm_stat`, `pmset`,
`memory_pressure`, `system_profiler`, `netstat`). No CPU-temperature row because
`smctemp` isn't installed; `brew install smctemp` to add one.

## AeroSpace hook

`~/.config/aerospace/aerospace.toml` must tell SketchyBar which workspace is
focused on every switch:

```toml
exec-on-workspace-change = [
  "/bin/bash", "-c",
  "sketchybar --trigger aerospace_workspace_change FOCUSED_WORKSPACE=$AEROSPACE_FOCUSED_WORKSPACE PREV_WORKSPACE=$AEROSPACE_PREV_WORKSPACE"
]
```

## Files

| Path | Purpose |
|------|---------|
| `sketchybarrc` | bar appearance, popup-card defaults, item load order |
| `colors.sh` | graphite + iOS-system palette and semantic roles |
| `style.sh` | item factory helpers (pills, separators, card rows) |
| `icons.sh` | Nerd Font glyphs (explicit codepoints) |
| `items/` | item definitions (pill + its tooltip rows) |
| `plugins/` | per-item update/populate scripts |
| `plugins/lib/stat_widget.sh` | shared pill+popup dispatcher |

## Notes

- On a notched MacBook the system menu bar shows through beside the notch (the
  bar is slightly translucent). To hide it: **System Settings → Control Center →
  Automatically hide and show the menu bar → Always**.
- Tune the look in `colors.sh` (palette), `style.sh` (fonts/padding), and
  `sketchybarrc` (`BAR_HEIGHT`, blur, corner radii).
- Reload after edits: `sketchybar --reload` (or click the  logo).
- Glyphs in `icons.sh` are written as explicit codepoints because the editor
  strips raw Nerd Font private-use characters — keep that in mind when editing.
