#!/usr/bin/env bash
# ==============================================================================
# Script : etat_systeme.sh
# Description : Collecte l'etat systeme et reseau d'un Raspberry Pi et genere
#               un rapport horodate dans le dossier passe en argument.
# Usage : ./etat_systeme.sh <dossier_destination>
# ==============================================================================

# 1. Verifier qu'un unique argument est fourni
if [ "$#" -ne 1 ]; then
    echo "Erreur : veuillez fournir exactement un dossier de destination." >&2
    echo "Usage : $0 <dossier_destination>" >&2
    exit 1
fi

DOSSIER_DEST="$1"

# 2. Verifier que le dossier existe
if [ ! -d "$DOSSIER_DEST" ]; then
    echo "Erreur : le dossier '$DOSSIER_DEST' n'existe pas." >&2
    exit 2
fi

# 3. Verifier que le dossier est accessible en ecriture
if [ ! -w "$DOSSIER_DEST" ]; then
    echo "Erreur : le dossier '$DOSSIER_DEST' n'est pas accessible en ecriture." >&2
    exit 3
fi

# Supprimer un eventuel slash final pour eviter les doubles slashs (//)
DOSSIER_DEST="${DOSSIER_DEST%/}"
