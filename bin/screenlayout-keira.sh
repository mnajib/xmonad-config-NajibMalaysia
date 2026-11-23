#!/bin/sh

#xrandr \
#  --output LVDS-1 --primary --mode 1440x900 --pos 0x216 --rotate normal \
#  --output VGA-1 --mode 1920x1080 --pos 1440x0 --rotate normal \
#  --output HDMI-1 --off --output DP-1 --off --output HDMI-2 --off \
#  --output HDMI-3 --off --output DP-2 --off --output DP-3 --off

xrandr \
  --output LVDS-1 --primary --mode 1440x900 --pos 0x216 --rotate normal \
  --output VGA-1 --mode 1920x1080 --pos 1440x0 --rotate normal \
  --output HDMI-1 --off --output DP-1 --off --output HDMI-2 --off \
  --output HDMI-3 --off --output DP-2 --off --output DP-3 --off

# Remove any old virtual monitor on VGA-1 before re-creating it
xrandr --delmonitor VGA-1-usable 2>/dev/null || true

# Create a virtual monitor spanning only the usable left 1500px of VGA-1 (1080px tall)
# Syntax: xrandr --setmonitor <name> <width>/<mm_w>x<height>/<mm_h>+<x_offset>+<y_offset> <output>
#xrandr --setmonitor VGA-1-usable 1500/380x1080/214+1440+0 VGA-1
#
# Trimmed ~0.5" further (1455px usable width instead of 1500px)
#xrandr --setmonitor VGA-1-usable 1455/368x1080/214+1440+0 VGA-1
xrandr --setmonitor VGA-1-usable 1430/368x1080/214+1440+0 VGA-1
#xrandr --setmonitor VGA-1-usable 1475/368x1080/214+1440+0 VGA-1
