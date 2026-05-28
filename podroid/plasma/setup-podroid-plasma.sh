#!/bin/sh

set -e

echo "=== Installation du bureau Plasma (KDE) pour Podroid ==="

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

echo "=== Installation de Plasma et dépendances ==="
apk add \
    plasma-desktop \
    plasma-workspace \
    sddm \
    konsole \
    dbus \
    breeze \
    breeze-icons \
    font-dejavu \
    xorg-server \
    xinit \
    xf86-video-fbdev \
    xf86-input-libinput

# Installation des applications communes
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
. "$SCRIPT_DIR/../common/install-apps.sh"

echo ""
echo "=== Installation terminée ==="
echo ""
echo "Pour démarrer Plasma :"
echo "   ./start-plasma.sh"
echo ""
echo "Pour changer le scaling :"
echo "   Smartphone : ./set-phone.sh"
echo "   Écran externe : ./set-external.sh"
echo ""
