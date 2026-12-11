#!/bin/bash

# Pide un número y muestra su tabla de multiplicar completa (del 1 al 10)
read -p "Introduce un número: " num

for i in {1..10}; do
    echo "$num x $i = $((num * i))"
done
