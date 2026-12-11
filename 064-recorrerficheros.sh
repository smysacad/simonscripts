#!/bin/bash

# Recorre los ficheros del directorio actual mostrando su nombre y tamaño
for fichero in *; do
    if [ -f "$fichero" ]; then
        tamano=$(stat -c %s "$fichero")
        echo "$fichero ocupa $tamano bytes."
    fi
done
