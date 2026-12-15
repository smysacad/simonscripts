#!/bin/bash

# Calcula el factorial de un número de forma recursiva
factorial() {
    local n="$1"

    if [ "$n" -le 1 ]; then
        echo 1
    else
        local anterior
        anterior=$(factorial $((n - 1)))
        echo $((n * anterior))
    fi
}

read -p "Introduce un número entero no negativo: " num

if [ "$num" -lt 0 ]; then
    echo "No existe el factorial de un número negativo."
    exit 1
fi

resultado=$(factorial "$num")
echo "El factorial de $num es: $resultado"
