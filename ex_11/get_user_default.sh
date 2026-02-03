#!/bin/bash
# On cherche l'utilisateur dans /etc/passwd
USER_INFO=$(grep "^$1:" /etc/passwd)

if [ -z "$1" ] || [ -z "$USER_INFO" ]; then
    echo "Error." >&2
    exit 1
fi

# Utilisation de sed pour extraire les colonnes 6 (home) et 7 (shell)
HOME_DIR=$(echo "$USER_INFO" | sed 's/.*:\([^:]*\):[^:]*$/\1/')
SHELL_VAL=$(echo "$USER_INFO" | sed 's/.*:\([^:]*\)$/\1/')

echo "Home Directory: $HOME_DIR"
echo "Default Shell: $SHELL_VAL"
