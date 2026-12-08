#!/usr/bin/env pwsh
# @raycast.schemaVersion 1
# @raycast.title Radar
# @raycast.mode silent
# @raycast.platform windows
# @raycast.packageName Linecast
# @raycast.icon 📡
# @raycast.argument1 { "type": "text", "placeholder": "location (optional)", "optional": true }
# @raycast.description Precipitation radar with temperature and wind — opens in Alacritty via linecast
# @raycast.author Martin Bardon

param([string]$Location = "")

$alacritty = "C:/Program Files/Alacritty/alacritty.exe"
$linecast  = "C:/Users/marti/.local/bin/linecast.exe"

$cmdArgs = @("radar", "--layers", "temp,wind")
if ($Location) { $cmdArgs += @("--location", $Location) }

# Alacritty is a GUI-subsystem exe, so this returns at once and the window stays.
& $alacritty --title "linecast radar" -o "window.dimensions.columns=120" -o "window.dimensions.lines=36" -e $linecast @cmdArgs
