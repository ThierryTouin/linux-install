#!/bin/sh

set -e

# Fichier de log
LOG_DIR="$(cd "$(dirname "$0")" && pwd)/logs"
mkdir -p "$LOG_DIR"
LOG_FILE="$LOG_DIR/cosmic-session.log"

echo "=== Démarrage de COSMIC ==="
echo "Logs : $LOG_FILE"

# Variables d'environnement
export XDG_RUNTIME_DIR="${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"
mkdir -p "$XDG_RUNTIME_DIR"
chmod 700 "$XDG_RUNTIME_DIR"

export XDG_SESSION_TYPE=wayland
export XDG_CURRENT_DESKTOP=COSMIC

# Lancement de COSMIC via cosmic-session
if command -v cosmic-session > /dev/null 2>&1; then
    cosmic-session >> "$LOG_FILE" 2>&1 &
else
    echo "ERREUR : cosmic-session introuvable."
    echo ""
    echo "Essayez :"
    echo "  sudo apt install cosmic-session"
    exit 1
fi

echo ""
echo "=== COSMIC démarré ==="
echo ""
echo "Pour changer le scaling :"
echo "  Smartphone : ./set-phone.sh"
echo "  Écran externe : ./set-external.sh"
echo ""
