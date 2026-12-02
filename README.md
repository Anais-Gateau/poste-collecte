# Poste de collecte

Outil de supervision embarqué sur Raspberry Pi permettant de relever périodiquement l'état système et réseau dans un rapport horodaté exploitable.

## Contenu du dépôt

```text
poste-collecte/
├── README.md                 # Présentation du projet et guide rapide
├── .gitignore                # Exclusion des rapports de test et fichiers sensibles
├── scripts/
│   └── etat_systeme.sh       # Script Bash de collecte système et réseau
└── docs/
    ├── installation.md       # Procédure complète de mise en service du Raspberry Pi
    └── reseau.md             # Plan d'adressage et configuration réseau statique
