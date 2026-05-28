#!/bin/sh

echo "=== Arrêt de Plasma ==="

killall startplasma-x11 2>/dev/null || true
killall startplasma-wayland 2>/dev/null || true
killall kwin_x11 2>/dev/null || true
killall kwin_wayland 2>/dev/null || true
killall plasmashell 2>/dev/null || true
killall xinit 2>/dev/null || true
killall dbus-daemon 2>/dev/null || true

echo "=== Plasma arrêté ==="
