#!/bin/sh

set -e

echo "=== Installation du bureau Plasma (KDE Wayland) ==="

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

echo "=== Installation de Plasma Wayland et dépendances ==="
apk add \
    plasma-desktop \
    plasma-workspace \
    kwin \
    konsole \
    dbus \
    breeze \
    breeze-icons \
    font-dejavu \
    wayland \
    wayland-protocols \
    qt5-qtwayland \
    qt6-qtwayland \
    xwayland \
    seatd \
    elogind

# Activer seatd (nécessaire pour Wayland sans root)
rc-update add seatd default 2>/dev/null || true
rc-service seatd start 2>/dev/null || true

# Installation des applications communes
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
. "$SCRIPT_DIR/../common/install-apps-alpine.sh"

echo ""
echo "=== Installation terminée ==="
echo ""
echo "Pour démarrer Plasma Wayland :"
echo "   ./start-plasma.sh"
echo ""
echo "Pour changer le scaling :"
echo "   Smartphone : ./set-phone.sh"
echo "   Écran externe : ./set-external.sh"
echo ""
