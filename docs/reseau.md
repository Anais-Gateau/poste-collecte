# Configuration réseau du poste de collecte

## 1. Paramètres d'adressage retenus

Pour garantir un accès permanent et prévisible au poste de collecte en SSH, une configuration **IPv4 statique** (en dehors de la plage DHCP) a été retenue sur l'interface filaire `eth0`.

| Paramètre | Valeur retenue | Rôle |
|---|---|---|
| **Interface** | `eth0` | Interface Ethernet filaire |
| **Adresse IPv4** | `192.168.1.50` | Adresse fixe attribuée au Raspberry Pi |
| **Masque de sous-réseau** | `255.255.255.0` (`/24`) | Définit le réseau local (`192.168.1.0/24`) |
| **Passerelle par défaut** | `192.168.1.1` | Routeur permettant l'accès aux réseaux externes |
| **DNS primaire** | `192.168.1.1` | Résolution DNS locale / relais du routeur |
| **DNS secondaire** | `1.1.1.1` | Serveur DNS public (Cloudflare) de secours |

## 2. Mise en place sur Raspberry Pi OS (NetworkManager)

Sur Raspberry Pi OS (Bookworm), la configuration réseau s'effectue via `nmcli` :

1. Afficher le nom de la connexion filaire active :
   ```bash
   nmcli connection show
