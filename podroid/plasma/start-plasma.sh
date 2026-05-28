#!/bin/sh

set -e

# Fichier de log
LOG_DIR="$(cd "$(dirname "$0")" && pwd)/logs"
mkdir -p "$LOG_DIR"
LOG_FILE="$LOG_DIR/plasma-session.log"

echo "=== Démarrage de Plasma (KDE) ==="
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

# Lancement de Plasma via xinit
if command -v startplasma-x11 > /dev/null 2>&1; then
    xinit /usr/bin/startplasma-x11 -- :0 >> "$LOG_FILE" 2>&1 &
elif command -v startplasma-wayland > /dev/null 2>&1; then
    startplasma-wayland >> "$LOG_FILE" 2>&1 &
else
    echo "ERREUR : Aucune commande startplasma trouvée."
    echo ""
    echo "Vérification :"
    apk info -L plasma-workspace 2>/dev/null | grep startplasma || true
    find / -name "startplasma*" 2>/dev/null || echo "  Aucun fichier startplasma trouvé."
    echo ""
    echo "Essayez :"
    echo "  apk add plasma-workspace"
    exit 1
fi

echo ""
echo "=== Plasma démarré ==="
echo ""
echo "Pour changer le scaling :"
echo "  Smartphone : ./set-phone.sh"
echo "  Écran externe : ./set-external.sh"
echo ""
