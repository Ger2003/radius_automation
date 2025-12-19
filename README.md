# freeradius_manager

Gestionnaire simple pour automatiser des opérations sur un serveur FreeRADIUS (ajout/suppression/modification d'utilisateurs, gestion des fichiers de configuration, reload du service).

## Fonctionnalités
- Ajouter, modifier et supprimer des utilisateurs RADIUS
- Générer et mettre à jour les fichiers users / clients selon le format attendu
- Recharger le service FreeRADIUS après modification
- Gestion basique des sauvegardes de configuration

## Prérequis
- Linux (tests effectués sur Debian/Ubuntu)
- Python 3.8+
- Accès root ou privilèges suffisants pour écrire les fichiers de configuration et recharger le service
- freeRADIUS installé et configuré

## Installation
1. Cloner le dépôt :
   ```bash
   git clone https://github.com/TON_UTILISATEUR/radius_script.git
   cd radius_script/radius_automation
   ```
2. Créer un environnement virtuel et installer les dépendances (si requirements.txt présent) :
   ```bash
   python3 -m venv .venv
   source .venv/bin/activate
   pip install -r requirements.txt
   ```

## Configuration
- Modifier les chemins et options dans le fichier de configuration (ex: config.yaml ou variables en haut du script) pour pointer vers :
  - emplacements des fichiers FreeRADIUS (ex: /etc/freeradius/3.0/)
  - utilisateur/groupe si nécessaire
- Vérifier la commande de reload (systemctl restart freeradius ou service freeradius restart)

## Utilisation
- Exemple générique :
  ```bash
  python freeradius_manager.py --add-user username --password secret
  python freeradius_manager.py --remove-user username
  python freeradius_manager.py --list-users
  ```
- Pour appliquer les changements au serveur :
  ```bash
  python freeradius_manager.py --apply --reload
  ```

## Sauvegarde et Sécurité
- Les fichiers modifiés sont sauvegardés automatiquement dans un répertoire de sauvegarde avant écriture (vérifier la configuration).
- Les mots de passe ne doivent pas être stockés en clair dans les fichiers publics. Utiliser des variables d'environnement ou un vault si nécessaire.

## Dépannage
- Vérifier les logs FreeRADIUS : /var/log/freeradius/radius.log
- Tester la configuration après modification :
  ```bash
  sudo freeradius -XC
  ```
  (affiche les erreurs de configuration)

## Contribuer
- Ouvrir une issue pour proposer des améliorations ou signaler un bug.
- Fork, créer une branche puis une pull request.

## Licence
Ajouter ici la licence choisie (ex: MIT).