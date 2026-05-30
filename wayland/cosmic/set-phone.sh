#!/bin/sh

echo "=== Configuration pour écran smartphone (scale x2) ==="

# Répertoire de configuration de cosmic-comp
COSMIC_COMP_DIR="$HOME/.config/cosmic/com.system76.CosmicComp/v1"
mkdir -p "$COSMIC_COMP_DIR"

# Scaling via la config COSMIC (cosmic-comp)
# Le facteur d'échelle est un entier ou flottant (1 = 100%, 2 = 200%)
echo "2" > "$COSMIC_COMP_DIR/scale"

# Variables d'environnement pour compatibilité apps GTK/Qt
export GDK_SCALE=2
export GDK_DPI_SCALE=0.5
export QT_SCALE_FACTOR=2

echo "Scaling appliqué : x2 (200%)"
echo ""
echo "Note : un redémarrage de la session COSMIC est recommandé"
echo "pour appliquer complètement le changement."
echo "Pour persister les variables, ajoutez dans ~/.profile :"
echo "  export GDK_SCALE=2"
echo "  export GDK_DPI_SCALE=0.5"
echo "  export QT_SCALE_FACTOR=2"
