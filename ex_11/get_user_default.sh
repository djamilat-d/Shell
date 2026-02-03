#!/bin/bash

# 1. Vérifier si un argument est fourni
if [ -z "$1" ]; then
    echo "Error." >&2
    exit 1
fi

# 2. Chercher la ligne de l'utilisateur dans /etc/passwd
# On utilise sed avec l'option -n pour ne rien afficher par défaut
# La commande sed cherche une ligne commençant par l'utilisateur suivi de ":"
user_line=$(sed -n "/^$1:/p" /etc/passwd)

# 3. Vérifier si l'utilisateur a été trouvé
if [ -z "$user_line" ]; then
    echo "Error." >&2
    exit 1
fi

# 4. Extraire le Home Directory (6ème champ) et le Shell (7ème champ)
# Dans /etc/passwd, les champs sont séparés par ":"
home_dir=$(echo "$user_line" | sed 's/^\([^:]*:\)\{5\}\([^:]*\):.*/\2/')
default_shell=$(echo "$user_line" | sed 's/.*://')

# 5. Affichage final
echo "Home Directory: $home_dir"
echo "Default Shell: $default_shell"
