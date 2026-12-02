#!/bin/bash
read -p "Entrez le nouveau nom de la VM (ex: xubuntu-vm) : " NEW_NAME
if [[ -z "$NEW_NAME" ]]; then
    echo "Erreur : le nom ne peut pas être vide."
    exit 1
fi
OLD_NAME=$(hostname)
sudo hostnamectl set-hostname "$NEW_NAME"
sudo sed -i "s/$OLD_NAME/$NEW_NAME/g" /etc/hosts
echo "Nom changé avec succès de '$OLD_NAME' vers '$NEW_NAME'."
exec bash
