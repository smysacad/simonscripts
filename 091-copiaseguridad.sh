#!/bin/bash

# Comprime una carpeta en ~/backups y borra copias con más de 7 días
if [ "$#" -ne 1 ]; then
    echo "Uso: $0 <ruta_carpeta>"
    exit 1
fi

origen="$1"

if [ ! -d "$origen" ]; then
    echo "Error: la carpeta '$origen' no existe."
    exit 1
fi

destino_dir="$HOME/backups"
mkdir -p "$destino_dir"

nombre_base=$(basename "$origen")
fecha=$(date "+%Y-%m-%d")
archivo_backup="$destino_dir/${nombre_base}_${fecha}.tar.gz"

tar -czf "$archivo_backup" -C "$(dirname "$origen")" "$nombre_base"
echo "Copia de seguridad creada en: $archivo_backup"

# Elimina backups con más de 7 días de antigüedad
find "$destino_dir" -name "*.tar.gz" -type f -mtime +7 -delete
echo "Limpieza de copias antiguas completada."
