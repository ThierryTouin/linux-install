#!/bin/sh

set -e

echo "=== Installation du bureau COSMIC (Debian/Ubuntu/Pop!_OS) ==="

# Vérifier root
if [ "$(id -u)" -ne 0 ]; then
    echo "Ce script doit être lancé en root"
    exit 1
fi

echo "=== Mise à jour des paquets ==="
apt update
apt upgrade -y

echo "=== Installation de COSMIC et dépendances Wayland ==="
apt install -y \
    cosmic-session \
    cosmic-comp \
    cosmic-panel \
    cosmic-applets \
    cosmic-app-library \
    cosmic-launcher \
    cosmic-settings \
    cosmic-files \
    cosmic-terminal \
    cosmic-icons \
    pop-icon-theme \
    xwayland \
    dbus-user-session \
    fonts-dejavu

# Installation des applications communes
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
. "$SCRIPT_DIR/../common/install-apps-debian.sh"

echo ""
echo "=== Installation terminée ==="
echo ""
echo "Pour démarrer COSMIC :"
echo "   ./start-cosmic.sh"
echo ""
echo "Pour changer le scaling :"
echo "   Smartphone : ./set-phone.sh"
echo "   Écran externe : ./set-external.sh"
echo ""
