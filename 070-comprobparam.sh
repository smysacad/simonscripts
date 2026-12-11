#!/bin/bash

# Recorre todos los parámetros recibidos e indica si es un fichero existente o no
if [ "$#" -eq 0 ]; then
    echo "No se han recibido parámetros. Uso: $0 <param1> [param2 ...]"
    exit 1
fi

for param in "$@"; do
    if [ -f "$param" ]; then
        echo "'$param' es un fichero existente."
    else
        echo "'$param' NO es un fichero existente."
    fi
done
