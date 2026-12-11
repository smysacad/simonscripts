#!/bin/bash

# Lee números en bucle: ignora negativos (continue), termina con 0 (break) y suma positivos
suma=0

while true; do
    read -p "Introduce un número (0 para terminar): " num

    if [ "$num" -eq 0 ]; then
        break
    fi

    if [ "$num" -lt 0 ]; then
        continue
    fi

    suma=$((suma + num))
done

echo "Suma de los números positivos: $suma"
