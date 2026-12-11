#!/bin/bash

# Muestra las tablas de multiplicar del 1 al 10 con dos bucles anidados
for tabla in {1..10}; do
    echo "Tabla del $tabla:"
    for mult in {1..10}; do
        echo "  $tabla x $mult = $((tabla * mult))"
    done
    echo "--------------------"
done
