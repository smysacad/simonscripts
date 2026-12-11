#!/bin/bash

# Recorre /etc/passwd y muestra usuarios con UID >= 1000 junto con su UID
while IFS=: read -r usuario _ uid _; do
    if [ "$uid" -ge 1000 ]; then
        echo "Usuario: $usuario | UID: $uid"
    fi
done < /etc/passwd
