#!/bin/bash

# Cuenta atrás de 10 a 0 mostrando un número por segundo y termina con ¡Despegue!
for (( i=10; i>=0; i-- )); do
    echo "$i"
    sleep 1
done

echo "¡Despegue!"
