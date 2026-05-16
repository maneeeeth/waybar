#!/bin/bash

declare -A levels=(
  [0]=""
  [25]=""
  [50]=""
  [75]=""
  [100]=""
)

frames=(0 25 50 75 100)
frame_file="/tmp/battery_frame"

status=$(cat /sys/class/power_supply/BAT1/status)
capacity=$(cat /sys/class/power_supply/BAT1/capacity)

if [ "$status" = "Charging" ]; then
  frame=$(cat "$frame_file" 2>/dev/null || echo 0)
  next=$(( (frame + 1) % 5 ))
  echo "$next" > "$frame_file"
  level="${frames[$frame]}"
  icon="${levels[$level]}"
  echo "{\"text\": \"$icon $capacity%\", \"class\": \"charging\"}"
else
  echo "0" > "$frame_file"
  if (( capacity <= 10 )); then level=0
  elif (( capacity <= 35 )); then level=25
  elif (( capacity <= 60 )); then level=50
  elif (( capacity <= 85 )); then level=75
  else level=100
  fi
  icon="${levels[$level]}"
  echo "{\"text\": \"$icon $capacity%\", \"class\": \"discharging\"}"
fi
