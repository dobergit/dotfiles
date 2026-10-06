#!/usr/bin/env bash
# One item per AeroSpace workspace. Focused = bright highlight pill (Raycast
# selected-row look); occupied = dim letter; empty = hidden.

sketchybar --add event aerospace_workspace_change

FOCUSED_WORKSPACE="$(aerospace list-workspaces --focused)"

for sid in $(aerospace list-workspaces --all); do
    sketchybar --add item "space.$sid" left \
               --set "space.$sid" \
                     updates=on \
                     icon="$sid" \
                     icon.font="$FONT:Semibold:12.5" \
                     icon.padding_left=9 \
                     icon.padding_right=9 \
                     label.drawing=off \
                     background.height=24 \
                     background.corner_radius=7 \
                     background.color=$HILITE \
                     background.drawing=off \
                     click_script="aerospace workspace $sid"
done

# One hidden item updates all workspace items per event (plugins/aerospace.sh).
sketchybar --add item spaces left \
           --set spaces drawing=off updates=on script="$PLUGIN_DIR/aerospace.sh" \
           --subscribe spaces aerospace_workspace_change front_app_switched

sketchybar --trigger aerospace_workspace_change FOCUSED_WORKSPACE="$FOCUSED_WORKSPACE"
