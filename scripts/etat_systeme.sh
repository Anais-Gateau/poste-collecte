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

# 4. Preparation du nom de fichier horodate (etat_AAAAMMJJ_HHMMSS.txt)
HORODATAGE=$(date +"%Y%m%d_%H%M%S")
FICHIER_RAPPORT="${DOSSIER_DEST}/etat_${HORODATAGE}.txt"

# Recuperation de la passerelle par defaut pour le test de connectivite
PASSERELLE=$(ip route show default | awk '/default/ {print $3; exit}')

# 5. Generation du rapport complet
{
    echo "=================================================================="
    echo " RAPPORT D'ETAT SYSTEME ET RESEAU - POSTE DE COLLECTE"
    echo "=================================================================="
    echo ""

    # --- SECTION 1 : IDENTIFICATION ---
    echo "--- [1. IDENTIFICATION] ---"
    echo "Nom d'hote   : $(hostname)"
    echo "Utilisateur  : $(whoami)"
    echo "Date         : $(date '+%d/%m/%Y %H:%M:%S')"
    echo "Architecture : $(uname -m)"
    echo ""

    # --- SECTION 2 : SYSTEME ---
    echo "--- [2. SYSTEME] ---"
    echo "Noyau Linux  : $(uname -r)"
    echo "Uptime       : $(uptime -p)"
    echo ""

    # --- SECTION 3 : RESSOURCES ---
    echo "--- [3. RESSOURCES] ---"
    echo "Espace disque :"
    df -h -x tmpfs -x devtmpfs
    echo ""
    echo "Memoire disponible :"
    free -h
    echo ""

    # --- SECTION 4 : RESEAU ---
    echo "--- [4. RESEAU] ---"
    echo "Adresses IP :"
    ip -brief address show up
    echo ""
    echo "Passerelle par defaut : ${PASSERELLE:-Non definie}"
    echo ""
    echo "Serveurs DNS :"
    grep -E "^nameserver" /etc/resolv.conf || echo "Aucun serveur DNS trouve"
    echo ""

    # --- SECTION 5 : CONNECTIVITE ---
    echo "--- [5. CONNECTIVITE] ---"
    if [ -n "$PASSERELLE" ] && ping -c 1 -W 2 "$PASSERELLE" > /dev/null 2>&1; then
        echo "Passerelle ($PASSERELLE) : OK"
    else
        echo "Passerelle (${PASSERELLE:-N/A}) : ECHEC"
    fi

    if ping -c 1 -W 2 1.1.1.1 > /dev/null 2>&1; then
        echo "Internet (1.1.1.1)       : OK"
    else
        echo "Internet (1.1.1.1)       : ECHEC"
    fi

    if getent hosts debian.org > /dev/null 2>&1; then
        echo "Resolution DNS           : OK"
    else
        echo "Resolution DNS           : ECHEC"
    fi
    echo ""

    # --- SECTION 6 : PROCESSUS ---
    echo "--- [6. TOP 5 PROCESSUS (MEMOIRE)] ---"
    ps -eo pid,user,%mem,%cpu,comm --sort=-%mem | head -n 6
    echo ""
    echo "=================================================================="
} > "$FICHIER_RAPPORT"

# Verifier que l'ecriture du fichier s'est bien passee
if [ "$?" -ne 0 ]; then
    echo "Erreur : impossible d'ecrire le rapport." >&2
    exit 4
fi

# 6. Afficher le chemin du rapport cree et retourner 0
echo "$FICHIER_RAPPORT"
exit 0
