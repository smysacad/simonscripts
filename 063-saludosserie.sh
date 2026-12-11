#!/bin/bash

# Recorre con for una lista de nombres definida en el script y saluda a cada uno
nombres=("Ana" "Carlos" "Lucía" "Marcos")

for nombre in "${nombres[@]}"; do
    echo "¡Hola, $nombre!"
done
