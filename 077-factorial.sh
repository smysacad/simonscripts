#!/bin/bash

# Pide un número y calcula su factorial con un bucle while
read -p "Introduce un número entero no negativo: " num

if [ "$num" -lt 0 ]; then
    echo "No existe el factorial de un número negativo."
    exit 1
fi

factorial=1
i=1

while [ "$i" -le "$num" ]; do
    factorial=$((factorial * i))
    i=$((i + 1))
done

echo "El factorial de $num es: $factorial"
