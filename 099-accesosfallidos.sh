#!/bin/bash

# Muestra el top 5 de usuarios e IPs con intentos fallidos en el log de autenticación
log_auth="${1:-/var/log/auth.log}"

if [ ! -f "$log_auth" ]; then
    echo "Error: no se encuentra el fichero de log '$log_auth'."
    exit 1
fi

echo "=== TOP 5 USUARIOS CON INTENTOS FALLIDOS ==="
grep -i "failed password" "$log_auth" | sed -E 's/.*for (invalid user )?([^ ]+) from .*/\2/' | sort | uniq -c | sort -nr | head -n 5

echo ""
echo "=== TOP 5 IPS CON INTENTOS FALLIDOS ==="
grep -i "failed password" "$log_auth" | grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}' | sort | uniq -c | sort -nr | head -n 5
