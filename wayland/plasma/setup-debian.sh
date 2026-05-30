#!/bin/sh

set -e

echo "=== Installation du bureau Plasma (KDE Wayland) - Debian/Ubuntu ==="

# Vérifier root
if [ "$(id -u)" -ne 0 ]; then
    echo "Ce script doit être lancé en root"
    exit 1
fi

echo "=== Mise à jour des paquets ==="
apt update
apt upgrade -y

echo "=== Installation de Plasma Wayland et dépendances ==="
apt install -y \
    kde-plasma-desktop \
    plasma-workspace-wayland \
    kwin-wayland \
    konsole \
    dbus-user-session \
    breeze \
    breeze-icon-theme \
    fonts-dejavu \
    qt6-wayland \
    xwayland \
    systemd-logind

# Installation des applications communes
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
. "$SCRIPT_DIR/../common/install-apps-debian.sh"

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
