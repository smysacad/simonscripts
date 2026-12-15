#!/bin/bash

# Comprueba mediante expresión regular si el valor es un número entero
validar_numero() {
    local dato="$1"
    if [[ "$dato" =~ ^-?[0-9]+$ ]]; then
        return 0
    else
        return 1
    fi
}

while true; do
    read -p "Introduce el primer número entero: " num1
    if validar_numero "$num1"; then
        break
    else
        echo "Entrada no válida. Escribe un número entero."
    fi
done

while true; do
    read -p "Introduce el segundo número entero: " num2
    if validar_numero "$num2"; then
        break
    else
        echo "Entrada no válida. Escribe un número entero."
    fi
done

echo "La suma de $num1 y $num2 es: $((num1 + num2))"
