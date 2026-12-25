#!/usr/bin/env bash
source "$(dirname "$0")/lib.sh"

# Prints the middle of the view with this description.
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
sleep 25 # wait for the video
# The controls hide after a few seconds while the video plays, and stay while it is paused.
LOCK=""
for _ in 1 2 3 4 5; do
  adb shell "input tap 540 500; sleep 2; screencap -p /sdcard/shown.png; input tap 540 1238"
  sleep 2
  LOCK="$(bounds "Lock controls")"
  FULL="$(bounds "Enter full screen")"
  [ -z "$LOCK" ] || [ -z "$FULL" ] || break
  adb exec-out cat /sdcard/shown.png > screenshots/failed-shown.png
  adb exec-out screencap -p > screenshots/failed-controls.png
  ui > screenshots/failed-controls.xml
  adb shell input keyevent KEYCODE_WAKEUP
  sleep 8 # until the controls are hidden again
done
[ -n "$LOCK" ]
[ -n "$FULL" ]
# The video is paused, so the button plays it.
bounds "Play" | grep .
rm -f screenshots/failed-*
adb exec-out screencap -p > screenshots/portrait.png
adb shell input tap $LOCK
sleep 1
adb exec-out screencap -p > screenshots/locked.png
bounds "Unlock controls" | grep .
adb shell input tap $LOCK
sleep 1
adb shell input tap $FULL
sleep 4
adb exec-out screencap -p > screenshots/fullscreen.png
adb shell input keyevent BACK
sleep 3
dismiss_dialogs
adb shell dumpsys activity activities | grep -q "ResumedActivity.*$PKG"
