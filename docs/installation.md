# Procédure de mise en service du poste de collecte

Ce guide détaille toutes les étapes permettant de déployer le poste de collecte à partir d'une carte microSD vierge jusqu'à l'exécution du script de supervision.

## 1. Prérequis

- Un Raspberry Pi (modèle 3B+, 4 ou 5) avec son alimentation.
- Une carte microSD (16 Go minimum) et un lecteur de carte sur le PC d'administration.
- Un câble Ethernet relié au réseau local.
- Le logiciel **Raspberry Pi Imager** installé sur le PC.
- Une paire de clés SSH générée sur le PC (`~/.ssh/id_ed25519` et `~/.ssh/id_ed25519.pub`).

## 2. Préparation de la carte SD (Raspberry Pi Imager)

1. Insérer la carte microSD dans le PC et ouvrir **Raspberry Pi Imager**.
2. **Modèle de Raspberry Pi** : sélectionner le modèle utilisé (ex. *Raspberry Pi 4*).
3. **Système d'exploitation** : choisir *Raspberry Pi OS (other)* > **Raspberry Pi OS Lite (64-bit)** (version serveur sans interface graphique).
4. **Stockage** : sélectionner la carte microSD.
5. Cliquer sur **Suivant**, puis sur **Modifier les réglages** (icône engrenage) :
   - **Onglet Général** :
     - Définir le nom d'hôte : `poste-collecte`
     - Créer un utilisateur (ex. `pi` ou `admin-collecte`) avec un mot de passe robuste.
     - Configurer le fuseau horaire (`Europe/Paris`) et le clavier (`fr`).
   - **Onglet Services** :
     - Cocher **Activer SSH**.
     - Sélectionner **Utiliser uniquement l'authentification par clé publique** et coller le contenu de la clé publique du PC (`~/.ssh/id_ed25519.pub`).
6. Cliquer sur **Enregistrer**, confirmer l'écriture et attendre la fin de la vérification.

## 3. Premier démarrage et mise à jour du système

1. Insérer la carte SD dans le Raspberry Pi, brancher le câble Ethernet puis l'alimentation.
2. Repérer l'adresse IP attribuée en DHCP (via l'interface du routeur ou un scan réseau `nmap -sn <sous-reseau>`).
3. Se connecter en SSH depuis le PC d'administration :
   ```bash
   ssh <utilisateur>@<IP_DHCP>
