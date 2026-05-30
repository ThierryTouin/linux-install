#!/bin/sh

echo "=== Configuration pour écran smartphone (scale x2) ==="

# Scaling Plasma via kscreen
kwriteconfig5 --file kdeglobals --group KScreen --key ScaleFactor 2
kwriteconfig5 --file kdeglobals --group KScreen --key ScreenScaleFactors "eDP-1=2;"

# DPI forcé (96 x 2 = 192)
kwriteconfig5 --file kcmfonts --group General --key forceFontDPI 192

# Variables d'environnement pour les apps Qt/GTK
export QT_SCALE_FACTOR=2
export GDK_SCALE=2
export GDK_DPI_SCALE=0.5

echo "Scaling appliqué : x2 (DPI=192)"
echo ""
echo "Note : un redémarrage de la session Plasma est recommandé"
echo "pour appliquer complètement le changement."
echo "Pour persister, ajoutez dans ~/.profile :"
echo "  export QT_SCALE_FACTOR=2"
echo "  export GDK_SCALE=2"
echo "  export GDK_DPI_SCALE=0.5"
