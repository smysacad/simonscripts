#!/bin/bash

# Comprime logs .log que superen un tamaño en KB en antiguos/ y vacía el original
if [ "$#" -ne 2 ]; then
    echo "Uso: $0 <carpeta_logs> <tamano_max_kb>"
    exit 1
fi

carpeta="$1"
max_kb="$2"

if [ ! -d "$carpeta" ]; then
    echo "Error: la carpeta '$carpeta' no existe."
    exit 1
fi

destino="$carpeta/antiguos"
mkdir -p "$destino"
fecha=$(date "+%Y-%m-%d_%H%M%S")

for fichero in "$carpeta"/*.log; do
    if [ -f "$fichero" ]; then
        tamano_kb=$(du -k "$fichero" | cut -f1)

        if [ "$tamano_kb" -gt "$max_kb" ]; then
            nombre=$(basename "$fichero")
            tar -czf "$destino/${nombre}_${fecha}.tar.gz" -C "$carpeta" "$nombre"
            : > "$fichero"
            echo "Rotado y vaciado: $nombre (${tamano_kb} KB)"
        fi
    fi
done
