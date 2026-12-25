#!/usr/bin/env bash

count_files() {
    ls -1 | wc -l
}

target=$(count_files)
guess=-1

echo "Combien de fichiers se trouvent dans le répertoire actuel ?"

while [ "$guess" -ne "$target" ]; do
    read -r -p "Votre estimation : " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Veuillez entrer un nombre entier valide."
    elif [ "$guess" -lt "$target" ]; then
        echo "Trop bas, essayez encore."
    elif [ "$guess" -gt "$target" ]; then
        echo "Trop haut, essayez encore."
    else
        echo "Félicitations ! Vous avez deviné le bon nombre de fichiers ($target)."
    fi
done
