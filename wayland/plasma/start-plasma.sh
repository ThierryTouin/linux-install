#!/bin/sh

set -e

# Fichier de log
LOG_DIR="$(cd "$(dirname "$0")" && pwd)/logs"
mkdir -p "$LOG_DIR"
LOG_FILE="$LOG_DIR/plasma-session.log"

echo "=== Démarrage de Plasma (Wayland) ==="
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

export XDG_SESSION_TYPE=wayland
export DBUS_SESSION_BUS_ADDRESS="$(dbus-daemon --session --fork --print-address)"

# Lancement de Plasma Wayland
if command -v startplasma-wayland > /dev/null 2>&1; then
    startplasma-wayland >> "$LOG_FILE" 2>&1 &
else
    echo "ERREUR : startplasma-wayland introuvable."
    echo ""
    echo "Essayez d'installer plasma-workspace via votre gestionnaire de paquets."
    exit 1
fi

echo ""
echo "=== Plasma Wayland démarré ==="
echo ""
echo "Pour changer le scaling :"
echo "  Smartphone : ./set-phone.sh"
echo "  Écran externe : ./set-external.sh"
echo ""
