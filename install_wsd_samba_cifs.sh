#!/bin/bash

# Install WSD, Samba, CIFS and configure a basic setup for file sharing on a Linux system.
sudo apt install wsdd2 samba smbclient cifs-utils -y
sudo systemctl enable --now wsdd2 || true
sudo systemctl enable --now smbd || true
sudo systemctl enable --now nmbd || true

# Firewall
sudo ufw allow 5357/tcp
sudo ufw allow 3702/udp

# Add user context for Samba
sudo smbpasswd -a $USER # Añadir usuario
sudo smbpasswd -e $USER # Habilitar usuario

# Backup original smb.conf
sudo cp /etc/samba/smb.conf /etc/samba/smb.conf.bak

# Copy smb.conf to /etc/samba/smb.conf
sudo cp ./example_smb.conf /etc/samba/smb.conf
# Test the smb.conf file for syntax errors
testparm -s
# Create sharedusers group and add current user to it
sudo groupadd sharedusers || true
sudo usermod -aG sharedusers $USER
# View example share folder configuration because it is not in the smb.conf
# Restart services to apply changes
sudo systemctl restart smbd nmbd wsdd2
# Test the Samba setup
smbclient -L //localhost -U $USER
