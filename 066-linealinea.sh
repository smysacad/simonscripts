#!/bin/bash

# Lee un fichero línea a línea con while read y numera cada línea manualmente
read -p "Introduce la ruta del fichero: " fichero

if [ ! -f "$fichero" ]; then
    echo "El fichero '$fichero' no existe."
    exit 1
fi

linea_num=1
while IFS= read -r linea; do
    echo "$linea_num: $linea"
    linea_num=$((linea_num + 1))
done < "$fichero"
