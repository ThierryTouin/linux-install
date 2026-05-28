#!/bin/sh

echo "=== Arrêt de XFCE4 ==="

killall xfce4-session 2>/dev/null || true
killall xfwm4 2>/dev/null || true
killall xfce4-panel 2>/dev/null || true
killall xfdesktop 2>/dev/null || true
killall xfce4-terminal 2>/dev/null || true
killall xfce4-screensaver 2>/dev/null || true
killall dbus-daemon 2>/dev/null || true

echo "=== XFCE4 arrêté ==="
