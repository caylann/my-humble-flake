#!/usr/bin/env bash

INTERFACE="warp"

case "$1" in
--toggle)
  if ip link show "$INTERFACE" >/dev/null 2>&1; then
    sudo awg-quick down "$INTERFACE"
  else
    sudo awg-quick up "$INTERFACE"
  fi
  ;;
*)
  if ip link show "$INTERFACE" >/dev/null 2>&1; then
    echo "%{F#f5f5f5}awg: on%{F-}"
  else
    echo "%{F#f5f5f5}awg: off%{F-}"
  fi
  ;;
esac
