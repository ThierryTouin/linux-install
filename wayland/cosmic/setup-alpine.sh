#!/bin/sh

set -e

echo "=== Installation du bureau COSMIC (Alpine) ==="

# Vérifier root
if [ "$(id -u)" -ne 0 ]; then
    echo "Ce script doit être lancé en root"
    exit 1
fi

# Activer le dépôt community et testing (COSMIC est récent)
sed -i 's/^#\(.*community.*\)$/\1/' /etc/apk/repositories
sed -i 's/^#\(.*testing.*\)$/\1/' /etc/apk/repositories

echo "=== Mise à jour des paquets ==="
apk update
apk upgrade

echo "=== Installation de COSMIC et dépendances Wayland ==="
apk add \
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
    xwayland \
    wayland \
    wayland-protocols \
    dbus \
    seatd \
    elogind \
    font-dejavu

# Activer seatd (nécessaire pour Wayland sans root)
rc-update add seatd default 2>/dev/null || true
rc-service seatd start 2>/dev/null || true

# Installation des applications communes
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
. "$SCRIPT_DIR/../common/install-apps-alpine.sh"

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
