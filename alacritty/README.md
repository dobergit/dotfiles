# Alacritty

`alacritty.toml` is the shared config. Alacritty reads only its platform default path, so point
that at this file with a one-line stub:

- Windows — `%APPDATA%\alacritty\alacritty.toml`:
  ```toml
  [general]
  import = ["C:/Users/marti/repos/dotfiles/alacritty/alacritty.toml"]
  ```
- macOS / Linux — `~/.config/alacritty/alacritty.toml`, same stub with the repo path.

The `[terminal.shell]` section is Windows-specific (pwsh); override it in the stub elsewhere.
