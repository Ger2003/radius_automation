## freeradius_manager

Script shell (bash) fournissant un menu interactif pour gérer des tâches courantes liées à FreeRADIUS.

Le script `freeradius_manager.sh` affiche un menu au démarrage et guide l'utilisateur pour effectuer des actions (ajout/suppression d'utilisateurs, gestion des clients RADIUS, redémarrage, debug, etc.).

## Capture du menu
À l'exécution, le script affiche un menu similaire à celui-ci :

```
=================================
        FreeRADIUS Manager
=================================
1) Installer FreeRADIUS
2) Ajouter un utilisateur
3) Supprimer un utilisateur
4) Ajouter un client RADIUS
5) Supprimer un client RADIUS
6) Redémarrer FreeRADIUS
7) Statut FreeRADIUS
8) Mode debug (freeradius -X)
9) Quitter
=================================
Votre choix :
```

## Options (description rapide)
- 1) Installer FreeRADIUS : installe les paquets nécessaires (fonctionne sur les distributions supportées, ex: Debian/Ubuntu).
- 2) Ajouter un utilisateur : ajoute un utilisateur RADIUS (dépend du backend utilisé, ex: fichier `users` ou base de données).
- 3) Supprimer un utilisateur : supprime un utilisateur existant.
- 4) Ajouter un client RADIUS : ajoute un client (NAS) dans la configuration (`clients.conf` ou équivalent).
- 5) Supprimer un client RADIUS : supprime un client existant.
- 6) Redémarrer FreeRADIUS : redémarre/recharge le service (ex: `systemctl restart freeradius`).
- 7) Statut FreeRADIUS : affiche l'état du service (ex: `systemctl status freeradius`).
- 8) Mode debug : lance `freeradius -X` pour démarrer en mode débogage et afficher les logs en direct.
- 9) Quitter : ferme le script.

## Prérequis
- Système Linux (le script utilise des commandes système comme `systemctl`, `apt` ou `yum`).
- `bash` disponible (script shell).
- Accès root ou exécution avec `sudo` pour installer/éditer les fichiers de configuration et contrôler le service FreeRADIUS.
- FreeRADIUS installé si vous utilisez les fonctionnalités de gestion (ou utiliser l'option 1 pour installer).

## Lancer le script
1. Donner les droits d'exécution (si nécessaire) :

```bash
chmod +x freeradius_manager.sh
```

2. Exécuter :

```bash
sudo ./freeradius_manager.sh
```

(L'utilisation de `sudo` est recommandée pour que le script puisse écrire les fichiers de configuration et redémarrer le service.)

## Remarques
- Le script est prévu pour un usage local/admin. Vérifiez et adaptez les chemins de configuration en tête du script si nécessaire.
- Sauvegardez vos fichiers FreeRADIUS avant toute modification manuelle.

## Contribuer
- Proposer des améliorations via une issue ou une pull request.

## Licence
Indiquer la licence du projet (ex : MIT).