#!/usr/bin/env sh
# Shared visual style + item helpers. Sourced by sketchybarrc after FONT/colors.
# Raycast aesthetic: condensed monochrome pills, hairline separators, and
# rounded blurred "cards" for hover/click tooltips.

export FONT_ICON="$FONT:Regular:13.0"
export FONT_LABEL="$FONT:Medium:12.5"
export FONT_TIP="$FONT:Regular:12.0"
export FONT_TIP_HEAD="$FONT:Semibold:11.0"

export PILL_PAD=6     # inner padding around a stat pill's icon+label

# add_pill <name> <icon> <plugin_script> [update_freq] [icon_color]
# Right-anchored monochrome icon + label widget. No background — flat on bar.
add_pill() {
    _name=$1; _icon=$2; _plugin=$3; _freq=${4:-3}; _icol=${5:-$ICON_COLOR}
    sketchybar --add item "$_name" right \
        --set "$_name" \
            update_freq="$_freq" \
            icon="$_icon" \
            icon.font="$FONT_ICON" \
            icon.color="$_icol" \
            icon.padding_left=$PILL_PAD \
            icon.padding_right=4 \
            label.font="$FONT_LABEL" \
            label.color="$LABEL_COLOR" \
            label.padding_left=0 \
            label.padding_right=$PILL_PAD \
            background.drawing=off \
            script="$PLUGIN_DIR/$_plugin"
}

# wire_popup <item> — click toggles its card; leaving the bar dismisses it.
wire_popup() {
    sketchybar --set "$1" \
        popup.align=center \
        popup.horizontal=off \
        popup.y_offset=6
    sketchybar --subscribe "$1" mouse.clicked mouse.exited.global
}

# add_stat_pill <name> <icon> <plugin> [freq] [icon_color] — pill + popup card.
add_stat_pill() {
    add_pill "$@"
    wire_popup "$1"
}

# add_sep <name> — hairline vertical separator between stat groups.
add_sep() {
    sketchybar --add item "$1" right \
        --set "$1" \
            icon="│" \
            icon.font="$FONT:Regular:13.0" \
            icon.color="$FAINT" \
            icon.padding_left=3 \
            icon.padding_right=3 \
            label.drawing=off \
            background.drawing=off
}

# add_tip_head <parent> <name> <title> — small dim section header in a card.
add_tip_head() {
    sketchybar --add item "$2" "popup.$1" \
        --set "$2" \
            icon="$3" \
            icon.font="$FONT_TIP_HEAD" \
            icon.color="$DIM" \
            icon.padding_left=14 \
            icon.padding_right=14 \
            label.drawing=off \
            background.padding_left=0 \
            background.padding_right=0
}

# add_tip_row <parent> <name> <desc> <init> — two-column card row.
add_tip_row() {
    sketchybar --add item "$2" "popup.$1" \
        --set "$2" \
            icon="$3" \
            icon.font="$FONT_TIP" \
            icon.color=$SUBTEXT \
            icon.padding_left=14 \
            icon.padding_right=18 \
            icon.width=132 \
            icon.align=left \
            label="$4" \
            label.font="$FONT_TIP" \
            label.color=$TEXT \
            label.padding_right=14 \
            label.align=right \
            label.width=140 \
            background.padding_left=0 \
            background.padding_right=0
}
