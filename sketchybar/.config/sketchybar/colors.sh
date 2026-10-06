#!/usr/bin/env sh
# Raycast-style graphite palette: near-black translucent surfaces, subtle
# light borders, monochrome text with iOS-system accent colors for state.

# Surfaces ───────────────────────────────────────────────────────────────────
export BAR_COLOR=0xe61a1a1c       # bar background (≈90% — lets blur show through)
export PANEL=0xf01c1c1e           # popup / card background
export HILITE=0x24ffffff          # selected-row / focused highlight fill
export HOVER=0x14ffffff           # subtle hover fill
export BORDER=0x26ffffff          # hairline border on cards / pills

# Text ─────────────────────────────────────────────────────────────────────
export TEXT=0xfff2f2f7            # primary
export SUBTEXT=0xffaeaeb2         # secondary
export DIM=0xff8e8e93            # tertiary / muted icons
export FAINT=0x40ffffff           # separators

# iOS system accents (state) ──────────────────────────────────────────────
export RED=0xffff453a
export ORANGE=0xffff9f0a
export YELLOW=0xffffd60a
export GREEN=0xff30d158
export TEAL=0xff64d2ff
export BLUE=0xff0a84ff
export INDIGO=0xff5e5ce6
export PURPLE=0xffbf5af2
export PINK=0xffff375f

# Semantic roles ──────────────────────────────────────────────────────────
export ICON_COLOR=$DIM
export LABEL_COLOR=$TEXT
export ACCENT=$BLUE

export POPUP_BACKGROUND_COLOR=$PANEL
export POPUP_BORDER_COLOR=$BORDER

export TRANSPARENT=0x00000000
