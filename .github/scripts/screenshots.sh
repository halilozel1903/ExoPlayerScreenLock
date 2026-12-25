#!/usr/bin/env bash
source "$(dirname "$0")/lib.sh"

# Taps the middle of the upper part of the video, which shows or hides the controls.
tap_video() {
  adb shell input tap 540 500
  sleep 1
}

# The controls hide after a few seconds, so the taps below don't look for the text first.
bounds() {
  ui | python3 -c '
import re, sys
import xml.etree.ElementTree as ET
for n in ET.fromstring(sys.stdin.read()).iter("node"):
    if n.get("content-desc") == sys.argv[1]:
        x1, y1, x2, y2 = map(int, re.findall(r"\d+", n.get("bounds")))
        print((x1 + x2) // 2, (y1 + y2) // 2)
        break
' "$1"
}

launch
sleep 15 # wait for the video
tap_video
LOCK="$(bounds "Lock controls")"
FULL="$(bounds "Enter full screen")"
[ -n "$LOCK" ] && [ -n "$FULL" ]
adb exec-out screencap -p > screenshots/portrait.png
adb shell input tap $LOCK
sleep 1
adb exec-out screencap -p > screenshots/locked.png
bounds "Unlock controls" | grep .
adb shell input tap $LOCK
sleep 1
adb shell input tap $FULL
sleep 4
adb shell input tap 300 300
sleep 1
adb exec-out screencap -p > screenshots/fullscreen.png
adb shell input keyevent BACK
sleep 3
dismiss_dialogs
adb shell dumpsys activity activities | grep -q "ResumedActivity.*$PKG"
