#!/bin/bash

# Vérifier les arguments
if [ $# -ne 2 ]; then
    echo "Error: Two arguments required: <writefile> <writestr>"
    exit 1
fi

writefile="$1"
writestr="$2"

# Créer le répertoire si nécessaire
dirpath=$(dirname "$writefile")
if ! mkdir -p "$dirpath"; then
    echo "Error: Could not create directory '$dirpath'"
    exit 1
fi

# Écrire le texte dans le fichier, en écrasant s'il existe
if ! echo "$writestr" > "$writefile"; then
    echo "Error: Could not write to file '$writefile'"
    exit 1
fi

# Succès
echo "File '$writefile' created with content:"
echo "$writestr"
exit 0
