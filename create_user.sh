#!/bin/bash

echo "Software para crear un nuevo usuario de sistema y configurarlo para compartir archivos."

if [ -z "$1" ]; then
  echo "Uso: $0 <nombre_de_usuario>"
  exit 1
fi

USERNAME=$1

echo "Creando usuario del sistema: $USERNAME"
sudo adduser "$USERNAME"
echo "Añadiendo usuario $USERNAME al grupo sharedusers para ver las carpetas del grupo"
sudo usermod -aG sharedusers "$USERNAME"
echo "Añadiendo usuario $USERNAME a la base de datos de Compartir Archivos."
echo "Se te pedirá que establezcas una contraseña para el software de compartir archivos para este usuario."
sudo smbpasswd -a "$USERNAME"
echo "Usuario $USERNAME creado y configurado para Compartir archivos."
echo "Recuerda que el usuario deberá cerrar y volver a iniciar sesión para que los cambios de grupo surtan efecto."
