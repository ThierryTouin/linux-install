#!/bin/sh

set -e

echo "=== Installation du bureau XFCE pour Podroid ==="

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

echo "=== Installation de XFCE et dépendances ==="
apk add \
    xfce4 \
    xfce4-terminal \
    xfce4-screensaver \
    dbus \
    adw-gtk3 \
    adwaita-xfce-icon-theme \
    font-dejavu

# Stub pm-is-supported (inutile en conteneur, évite les warnings xfce4-session)
printf '#!/bin/sh\nexit 1\n' > /usr/bin/pm-is-supported
chmod +x /usr/bin/pm-is-supported

# Installation des applications communes
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
. "$SCRIPT_DIR/../common/install-apps.sh"

echo ""
echo "=== Installation terminée ==="
echo ""
echo "Pour démarrer XFCE :"
echo "   ./start-xfce4.sh"
echo ""
echo "Pour changer le scaling :"
echo "   Smartphone : ./set-phone.sh"
echo "   Écran externe : ./set-external.sh"
echo ""
