#!/bin/bash

# Crea usuarios y grupos desde un fichero con formato usuario:grupo (requiere root)
if [ "$EUID" -ne 0 ]; then
    echo "Este script debe ejecutarse como root."
    exit 1
fi

if [ "$#" -ne 1 ] || [ ! -f "$1" ]; then
    echo "Uso: $0 <fichero_usuarios>"
    exit 1
fi

fichero="$1"
creados=0
omitidos=0

while IFS=: read -r usuario grupo; do
    # Ignora líneas vacías
    if [ -z "$usuario" ] || [ -z "$grupo" ]; then
        continue
    fi

    # Crea el grupo si no existe
    if ! getent group "$grupo" > /dev/null 2>&1; then
        groupadd "$grupo"
        echo "Grupo creado: $grupo"
    fi

    # Comprueba si el usuario ya existe
    if id "$usuario" > /dev/null 2>&1; then
        echo "Usuario ya existe, omitido: $usuario"
        omitidos=$((omitidos + 1))
    else
        useradd -m -g "$grupo" "$usuario"
        echo "Usuario creado: $usuario (grupo: $grupo)"
        creados=$((creados + 1))
    fi
done < "$fichero"

echo "----------------------------------------"
echo "Resumen -> Creados: $creados | Omitidos: $omitidos"
