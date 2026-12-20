#!/usr/bin/env bash

compter_fichiers() {
    local fichier total=0
    shopt -s dotglob nullglob
    for fichier in ./*; do
        if [[ -f "$fichier" && ! -L "$fichier" ]]; then
            ((total += 1))
        fi
    done
    printf '%s\n' "$total"
}

nombre=$(compter_fichiers)
echo "Combien de fichiers se trouvent dans le répertoire actuel ?"

while true; do
    printf 'Votre réponse : '
    read -r reponse || exit 1
    if [[ ! $reponse =~ ^0*([0-9]+)$ ]]; then
        echo "Entrez un nombre entier positif ou nul."
        continue
    fi

    # Ignorer les zéros initiaux et éviter les débordements sur les grands nombres.
    essai=${BASH_REMATCH[1]}
    if [[ $essai == "$nombre" ]]; then
        echo "Félicitations ! Vous avez trouvé le bon nombre de fichiers."
        break
    elif (( ${#essai} > ${#nombre} || essai > nombre )); then
        echo "Votre estimation est trop haute. Réessayez."
    else
        echo "Votre estimation est trop basse. Réessayez."
    fi
done
