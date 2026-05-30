#!/bin/sh

echo "=== Arrêt de COSMIC ==="

killall cosmic-session 2>/dev/null || true
killall cosmic-comp 2>/dev/null || true
killall cosmic-panel 2>/dev/null || true
killall cosmic-app-library 2>/dev/null || true
killall cosmic-launcher 2>/dev/null || true

echo "=== COSMIC arrêté ==="
