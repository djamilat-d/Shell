#!/bin/bash
# Vérifie si un fichier a été passé en paramètre
if [ -z "$1" ]; then
    echo "$0 <test>"
    exit 1
fi

# Affiche le contenu du fichier
cat "$1"
