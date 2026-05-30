#!/bin/sh

echo "=== Configuration pour écran externe (scale x1) ==="

# Répertoire de configuration de cosmic-comp
COSMIC_COMP_DIR="$HOME/.config/cosmic/com.system76.CosmicComp/v1"
mkdir -p "$COSMIC_COMP_DIR"

# Scaling via la config COSMIC (cosmic-comp)
# Le facteur d'échelle est un entier ou flottant (1 = 100%, 2 = 200%)
echo "1" > "$COSMIC_COMP_DIR/scale"

# Variables d'environnement pour compatibilité apps GTK/Qt
export GDK_SCALE=1
export QT_SCALE_FACTOR=1
unset GDK_DPI_SCALE

echo "Scaling appliqué : x1 (100%)"
echo ""
echo "Note : un redémarrage de la session COSMIC est recommandé"
echo "pour appliquer complètement le changement."
echo "Pour persister les variables, ajoutez dans ~/.profile :"
echo "  export GDK_SCALE=1"
echo "  export QT_SCALE_FACTOR=1"
