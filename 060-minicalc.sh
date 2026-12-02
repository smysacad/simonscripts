#!/bin/bash

# Pide dos números y una operación (+, -, x, /) y la resuelve con case
read -p "Introduce el primer número: " num1
read -p "Introduce el segundo número: " num2
read -p "Introduce la operación (+, -, x, /): " op

case "$op" in
    +) echo "Resultado: $((num1 + num2))" ;;
    -) echo "Resultado: $((num1 - num2))" ;;
    x|X) echo "Resultado: $((num1 * num2))" ;;
    /)
        if [ "$num2" -eq 0 ]; then
            echo "Error: no se puede dividir entre cero."
        else
            echo "Resultado: $((num1 / num2))"
        fi
        ;;
    *) echo "Operación no válida." ;;
esac
