#!/bin/bash

# Lee /etc/passwd con while read e IFS=: mostrando usuario y shell en columnas
printf "%-20s %-20s\n" "USUARIO" "SHELL"
printf "%-20s %-20s\n" "-------" "-----"

while IFS=: read -r usuario _ _ _ _ _ shell; do
    printf "%-20s %-20s\n" "$usuario" "$shell"
done < /etc/passwd
