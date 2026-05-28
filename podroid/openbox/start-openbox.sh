#!/bin/sh

set -e

# Fichier de log
LOG_DIR="$(cd "$(dirname "$0")" && pwd)/logs"
mkdir -p "$LOG_DIR"
LOG_FILE="$LOG_DIR/openbox-session.log"

echo "=== Démarrage d'Openbox ==="
echo "Logs : $LOG_FILE"

# Configuration de dbus
mkdir -p /run/dbus
if [ ! -f /var/lib/dbus/machine-id ]; then
    dbus-uuidgen > /var/lib/dbus/machine-id
fi

# Lancement de dbus system
dbus-daemon --system --nofork --nopidfile >> "$LOG_FILE" 2>&1 &
sleep 1

# Variables d'environnement
export XDG_RUNTIME_DIR="/tmp/runtime-$(whoami)"
mkdir -p "$XDG_RUNTIME_DIR"
chmod 700 "$XDG_RUNTIME_DIR"

export DBUS_SESSION_BUS_ADDRESS="$(dbus-daemon --session --fork --print-address)"

# Lancement d'Openbox avec tint2 (barre des tâches)
tint2 >> "$LOG_FILE" 2>&1 &
openbox-session >> "$LOG_FILE" 2>&1 &

echo ""
echo "=== Openbox démarré ==="
echo ""
echo "Pour changer le scaling :"
echo "  Smartphone : ./set-phone.sh"
echo "  Écran externe : ./set-external.sh"
echo ""
