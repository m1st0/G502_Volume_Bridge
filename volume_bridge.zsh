#!/usr/bin/env zsh
# SPDX-License-Identifier: Apache-2.0
# SPDX-FileCopyrightText: Copyright (c) 2019-2026 Maulik Mistry
#
# Author: Maulik Mistry
# Please share support: https://www.paypal.com/paypalme/m1st0
#                       https://venmo.com/code?user_id=3319592654995456106&created=1753283702
#
# Helps fix easyeffects volume control within KDE


HW="$(pactl list short sinks | awk '!/easyeffects/ {print $2; exit}')"
EE="easyeffects_sink"
if [[ "$(kreadconfig6 --file plasmaparc --group General --key RaiseMaximumVolume)" == "true" ]]; then
  MAX=150
else
  MAX=100
fi

case "$1" in
  up)   pactl set-sink-volume "$HW" +5% ;;
  down) pactl set-sink-volume "$HW" -5% ;;
  mute) pactl set-sink-mute "$HW" toggle ;;
  *)    exit 1 ;;
esac

# keep the EE sink at 100% so it never attenuates
pactl set-sink-volume "$EE" 100%

# OSD showing the hardware level (0 when muted)
if pactl get-sink-mute "$HW" | grep -q yes; then
  VOL=0
else
  VOL="$(pactl get-sink-volume "$HW" | grep -oP '\d+(?=%)' | head -1)"
fi
dbus-send --session --type=method_call --dest=org.kde.plasmashell \
  /org/kde/osdService org.kde.osdService.volumeChanged int32:"$VOL" int32:"$MAX"
