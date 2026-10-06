#!/usr/bin/env bash
# All workspace items in one pass. Runs from the hidden "spaces" item on
# aerospace_workspace_change and front_app_switched — one script per event, not one per
# workspace (41 scripts × 2 CLI calls per app switch piled up when AeroSpace was slow).

source "$CONFIG_DIR/colors.sh"

# One run at a time; an event during a run marks it dirty and the run loops once more.
# A lock older than 10 s belongs to a run that died — take it over.
LOCK="${TMPDIR:-/tmp}/sketchybar-aerospace.lock"
DIRTY="$LOCK.dirty"
touch "$DIRTY"
if ! mkdir "$LOCK" 2>/dev/null; then
    [ -n "$(find "$LOCK" -maxdepth 0 -mtime +10s 2>/dev/null)" ] || exit 0
    rmdir "$LOCK" 2>/dev/null
    mkdir "$LOCK" 2>/dev/null || exit 0
fi
trap 'rmdir "$LOCK" 2>/dev/null' EXIT

# Every CLI call is time-boxed, so a hung AeroSpace can't leave scripts waiting forever.
as() { perl -e 'alarm shift; exec @ARGV' 2 aerospace "$@" 2>/dev/null; }

focused="$FOCUSED_WORKSPACE"
while [ -e "$DIRTY" ]; do
    rm -f "$DIRTY"
    [ -n "$focused" ] || focused="$(as list-workspaces --focused)" || exit 0
    workspaces="$(as list-workspaces --all)" || exit 0
    occupied="$(as list-windows --all --format '%{workspace}')" || exit 0

    args=()
    for sid in $workspaces; do
        if [ "$sid" = "$focused" ]; then
            # Focused — bright highlighted pill.
            args+=(--set "space.$sid" drawing=on background.drawing=on icon.color="$TEXT")
        elif printf '%s\n' "$occupied" | grep -qxF "$sid"; then
            # Has windows — dim letter, no pill.
            args+=(--set "space.$sid" drawing=on background.drawing=off icon.color="$DIM")
        else
            # Empty and unfocused — hidden.
            args+=(--set "space.$sid" drawing=off)
        fi
    done
    [ ${#args[@]} -gt 0 ] && sketchybar "${args[@]}"
    focused=""   # a re-run after another event asks AeroSpace again
done
