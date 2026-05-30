#!/bin/sh

echo "=== Configuration pour écran externe (scale x1) ==="

# Scaling via Xft.dpi dans .Xresources
echo "Xft.dpi: 96" > ~/.Xresources
xrdb -merge ~/.Xresources

# Variables d'environnement pour les apps GTK
export GDK_SCALE=1
unset GDK_DPI_SCALE

echo "Scaling appliqué : x1 (DPI=96)"
echo ""
echo "Note : les applications déjà ouvertes peuvent nécessiter"
echo "un redémarrage pour prendre en compte le changement."
echo "Pour persister, ajoutez dans ~/.profile :"
echo "  export GDK_SCALE=1"
