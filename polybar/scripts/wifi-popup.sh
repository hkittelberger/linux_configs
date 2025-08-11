#!/bin/bash

ESSID=$(nmcli -t -f active,ssid dev wifi | grep '^yes' | cut -d: -f2)
SIGNAL=$(nmcli -t -f active,signal dev wifi | grep '^yes' | cut -d: -f2)

if [[ -n "$ESSID" ]]; then
  notify-send "Wi-Fi" "Connected to: $ESSID\nSignal Strength: $SIGNAL%"
else
  notify-send "Wi-Fi" "Not connected to any network"
fi
