#!/bin/bash

# Vérifie que deux arguments sont fournis
if [ $# -ne 2 ]; then
    echo "Usage: $0 <directory> <search_string>"
    exit 1
fi

filesdir="$1"
searchstr="$2"

# Vérifie que le premier argument est bien un répertoire
if [ ! -d "$filesdir" ]; then
    echo "Error: '$filesdir' is not a directory"
    exit 1
fi

# Compte le nombre total de fichiers (y compris sous-répertoires)
num_files=$(find "$filesdir" -type f | wc -l)

# Compte le nombre de lignes correspondant à searchstr
num_matches=$(grep -r "$searchstr" "$filesdir" 2>/dev/null | wc -l)

# Affiche le résultat
echo "The number of files are $num_files and the number of matching lines are $num_matches"
