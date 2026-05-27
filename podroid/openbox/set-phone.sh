#!/bin/sh

echo "=== Configuration pour écran smartphone (scale x2) ==="

# Scaling via Xft.dpi dans .Xresources
echo "Xft.dpi: 192" > ~/.Xresources
xrdb -merge ~/.Xresources

# Variables d'environnement pour les apps GTK
export GDK_SCALE=2
export GDK_DPI_SCALE=0.5

echo "Scaling appliqué : x2 (DPI=192)"
echo ""
echo "Note : les applications déjà ouvertes peuvent nécessiter"
echo "un redémarrage pour prendre en compte le changement."
echo "Pour persister, ajoutez dans ~/.profile :"
echo "  export GDK_SCALE=2"
echo "  export GDK_DPI_SCALE=0.5"
