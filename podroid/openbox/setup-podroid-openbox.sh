#!/bin/sh

set -e

echo "=== Installation d'Openbox pour Podroid ==="

# Vérifier root
if [ "$(id -u)" -ne 0 ]; then
    echo "Ce script doit être lancé en root"
    exit 1
fi

# Activer le dépôt community si nécessaire
sed -i 's/^#\(.*community.*\)$/\1/' /etc/apk/repositories

echo "=== Mise à jour des paquets ==="
apk update
apk upgrade

echo "=== Installation d'Openbox et dépendances ==="
apk add \
    openbox \
    tint2 \
    feh \
    xterm \
    dbus \
    adw-gtk3 \
    adwaita-icon-theme \
    font-dejavu

# Installation des applications communes
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
. "$SCRIPT_DIR/../common/install-apps.sh"

echo ""
echo "=== Installation terminée ==="
echo ""
echo "Pour démarrer Openbox :"
echo "   ./start-openbox.sh"
echo ""
echo "Pour changer le scaling :"
echo "   Smartphone : ./set-phone.sh"
echo "   Écran externe : ./set-external.sh"
echo ""
