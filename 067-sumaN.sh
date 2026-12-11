#!/bin/bash

# Pide un número N y suma todos los enteros de 1 a N con un bucle while
read -p "Introduce un número N: " n

i=1
suma=0

while [ "$i" -le "$n" ]; do
    suma=$((suma + i))
    i=$((i + 1))
done

echo "La suma de 1 a $n es: $suma"
