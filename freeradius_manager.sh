#!/bin/bash

# ==============================
# VARIABLES
# ==============================
RADIUS_DIR="/etc/freeradius/3.0"
USERS_FILE="$RADIUS_DIR/mods-config/files/authorize"
CLIENTS_FILE="$RADIUS_DIR/clients.conf"
LOG_FILE="/var/log/freeradius-manager.log"
DATE=$(date +"%Y-%m-%d %H:%M:%S")

# ==============================
# VERIFICATION ROOT
# ==============================
if [ "$EUID" -ne 0 ]; then
  echo "❌ Exécute ce script en root (sudo)"
  exit 1
fi

# ==============================
# LOGGING
# ==============================
log() {
  echo "[$DATE] $1" >> "$LOG_FILE"
}

# ==============================
# INSTALLATION
# ==============================
install_freeradius() {
  echo "[+] Installation de FreeRADIUS..."
  apt update
  apt install -y freeradius freeradius-utils
  systemctl enable freeradius
  systemctl start freeradius
  echo "[✓] FreeRADIUS installé"
  log "Installation FreeRADIUS"
}

# ==============================
# UTILISATEURS
# ==============================
add_user() {
  read -p "Nom d'utilisateur : " USER
  read -s -p "Mot de passe : " PASS
  echo

  check_include

  if grep -q "^$USER " "$USERS_FILE" 2>/dev/null; then
    echo "⚠️ Utilisateur déjà existant"
    return
  fi

  mkdir -p "$(dirname "$USERS_FILE")"
  touch "$USERS_FILE"

  cp "$USERS_FILE" "$USERS_FILE.bak.$(date +%F_%T)"
  echo "$USER Cleartext-Password := \"$PASS\"" >> "$USERS_FILE"

  echo "[✓] Utilisateur ajouté dans wifi_users"
  log "Ajout utilisateur WiFi $USER"
}


delete_user() {
  read -p "Nom d'utilisateur à supprimer : " USER

  if ! grep -q "^$USER " "$USERS_FILE"; then
    echo "⚠️ Utilisateur introuvable"
    return
  fi

  cp "$USERS_FILE" "$USERS_FILE.bak.$(date +%F_%T)"
  sed -i "/^$USER /d" "$USERS_FILE"

  echo "[✓] Utilisateur supprimé de wifi_users"
  log "Suppression utilisateur WiFi $USER"
}


# ==============================
# CLIENTS RADIUS
# ==============================
add_client() {
  read -p "Nom du client : " NAME
  read -p "Adresse IP : " IP
  read -s -p "Secret : " SECRET
  echo

  if grep -q "client $NAME" "$CLIENTS_FILE"; then
    echo "⚠️ Client déjà existant"
    return
  fi

  cp "$CLIENTS_FILE" "$CLIENTS_FILE.bak.$(date +%F_%T)"

  cat <<EOF >> "$CLIENTS_FILE"

client $NAME {
    ipaddr = $IP
    secret = $SECRET
}
EOF

  echo "[✓] Client ajouté"
  log "Ajout client $NAME ($IP)"
}

delete_client() {
  read -p "Nom du client à supprimer : " NAME

  if ! grep -q "client $NAME" "$CLIENTS_FILE"; then
    echo "⚠️ Client introuvable"
    return
  fi

  cp "$CLIENTS_FILE" "$CLIENTS_FILE.bak.$(date +%F_%T)"
  sed -i "/client $NAME {/,/}/d" "$CLIENTS_FILE"

  echo "[✓] Client supprimé"
  log "Suppression client $NAME"
}

# ==============================
# SERVICE
# ==============================
restart_radius() {
  systemctl restart freeradius
  echo "[✓] FreeRADIUS redémarré"
  log "Redémarrage FreeRADIUS"
}

status_radius() {
  systemctl status freeradius --no-pager
}

debug_radius() {
  freeradius -X
}

# ==============================
# MENU INTERACTIF
# ==============================
menu() {
  while true; do
    clear
    echo "===================================="
    echo "       FreeRADIUS Manager"
    echo "===================================="
    echo "1) Installer FreeRADIUS"
    echo "2) Ajouter un utilisateur"
    echo "3) Supprimer un utilisateur"
    echo "4) Ajouter un client RADIUS"
    echo "5) Supprimer un client RADIUS"
    echo "6) Redémarrer FreeRADIUS"
    echo "7) Statut FreeRADIUS"
    echo "8) Mode debug (freeradius -X)"
    echo "9) Quitter"
    echo "===================================="
    read -p "Votre choix : " CHOICE

    case $CHOICE in
      1) install_freeradius ;;
      2) add_user; restart_radius ;;
      3) delete_user; restart_radius ;;
      4) add_client; restart_radius ;;
      5) delete_client; restart_radius ;;
      6) restart_radius ;;
      7) status_radius ;;
      8) debug_radius ;;
      9) echo "👋 Au revoir"; exit 0 ;;
      *) echo "❌ Choix invalide" ;;
    esac

    read -p "Appuyez sur Entrée pour continuer..."
  done
}

# ==============================
# LANCEMENT
# ==============================
menu
