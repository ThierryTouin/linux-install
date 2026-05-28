#!/bin/sh

echo "=== Arrêt d'Openbox ==="

killall openbox 2>/dev/null || true
killall tint2 2>/dev/null || true
killall dbus-daemon 2>/dev/null || true

echo "=== Openbox arrêté ==="
