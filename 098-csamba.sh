#!/bin/bash

# Crea una carpeta con todos los permisos y la comparte por Samba para toda la red
if [ "$EUID" -ne 0 ]; then
    echo "Este script debe ejecutarse como root."
    exit 1
fi

# Instala Samba si no está instalado
if ! command -v smbd > /dev/null 2>&1; then
    echo "Samba no está instalado. Instalando..."
    apt-get update && apt-get install -y samba
fi

read -p "Introduce la ruta completa de la carpeta a compartir: " carpeta

mkdir -p "$carpeta"
chmod -R 777 "$carpeta"

nombre_recurso=$(basename "$carpeta")
conf_samba="/etc/samba/smb.conf"

# Añade la sección si aún no existe en smb.conf
if ! grep -q "^\[$nombre_recurso\]" "$conf_samba"; then
    {
        echo ""
        echo "[$nombre_recurso]"
        echo "   path = $carpeta"
        echo "   browseable = yes"
        echo "   writable = yes"
        echo "   guest ok = yes"
        echo "   public = yes"
        echo "   create mask = 0777"
        echo "   directory mask = 0777"
    } >> "$conf_samba"
fi

systemctl restart smbd
echo "Carpeta '$carpeta' compartida como [$nombre_recurso] y servicio Samba reiniciado."
