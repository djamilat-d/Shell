#!/bin/bash

if [ $# -lt 1 ]; then
    echo "No commit message, no add and no push."
    exit 1
fi

MESSAGE=$1
shift # On retire le message de la liste des arguments pour ne garder que les fichiers

if [ $# -eq 0 ]; then
    git add .
else
    git add "$@"
fi

git commit -m "$MESSAGE"
git push
