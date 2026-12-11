#!/bin/bash

# Crea fich01.txt a fich10.txt y comprueba cuántos se han creado
for i in {1..10}; do
    nombre=$(printf "fich%02d.txt" "$i")
    touch "$nombre"
done

creados=$(ls fich[0-9][0-9].txt 2>/dev/null | wc -l)
echo "Se han creado $creados ficheros (fich01.txt a fich10.txt)."
