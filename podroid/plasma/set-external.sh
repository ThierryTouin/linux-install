#!/bin/sh

echo "=== Configuration pour écran externe (scale x1) ==="

# Scaling Plasma via kscreen
kwriteconfig5 --file kdeglobals --group KScreen --key ScaleFactor 1
kwriteconfig5 --file kdeglobals --group KScreen --key ScreenScaleFactors "eDP-1=1;"

# DPI standard
kwriteconfig5 --file kcmfonts --group General --key forceFontDPI 96

# Variables d'environnement pour les apps Qt/GTK
export QT_SCALE_FACTOR=1
export GDK_SCALE=1
unset GDK_DPI_SCALE

echo "Scaling appliqué : x1 (DPI=96)"
echo ""
echo "Note : un redémarrage de la session Plasma est recommandé"
echo "pour appliquer complètement le changement."
echo "Pour persister, ajoutez dans ~/.profile :"
echo "  export QT_SCALE_FACTOR=1"
echo "  export GDK_SCALE=1"
