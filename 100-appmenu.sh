#!/bin/bash

# Programa gestor.sh: menú con funciones para buscar y contar vocales,
# crear ficheros con tamaño por defecto y gestionar una lista de la compra sin duplicados.

lista_compra=()

# Opción 1: busca un fichero en el sistema y cuenta sus vocales
buscar_y_contar_vocales() {
    read -p "Introduce el nombre del fichero a buscar: " nombre_fichero
    ruta_encontrada=$(find / -name "$nombre_fichero" -type f 2>/dev/null | head -n 1)

    if [ -z "$ruta_encontrada" ]; then
        echo "No se encontró el fichero '$nombre_fichero'."
        return
    fi

    echo "Fichero encontrado en: $ruta_encontrada"
    vocales=$(grep -o -i '[aeiouáéíóú]' "$ruta_encontrada" | wc -l)
    echo "Total de vocales en el fichero: $vocales"
}

# Opción 2: crea un fichero con nombre y tamaño (en KB) por defecto
crear_fichero_tamano() {
    read -p "Nombre del fichero [defecto: nuevo.bin]: " nombre
    read -p "Tamaño en KB [defecto: 10]: " tamano_kb

    nombre="${nombre:-nuevo.bin}"
    tamano_kb="${tamano_kb:-10}"

    if ! [[ "$tamano_kb" =~ ^[0-9]+$ ]] || [ "$tamano_kb" -le 0 ]; then
        echo "Tamaño no válido. Debe ser un entero positivo."
        return
    fi

    head -c "$((tamano_kb * 1024))" /dev/zero > "$nombre"
    echo "Fichero '$nombre' creado con un tamaño de ${tamano_kb} KB."
}

# Opción 3: gestiona una lista de la compra sin duplicados y muestra su contador
gestionar_lista_compra() {
    read -p "Introduce un producto para añadir a la lista: " producto

    if [ -z "$producto" ]; then
        echo "El nombre del producto no puede estar vacío."
        return
    fi

    # Comprueba si el producto ya existe en el array
    for item in "${lista_compra[@]}"; do
        if [ "$item" = "$producto" ]; then
            echo "El producto '$producto' ya está en la lista (no se añaden duplicados)."
            echo "Elementos actuales (${#lista_compra[@]}): ${lista_compra[*]}"
            return
        fi
    done

    lista_compra+=("$producto")
    echo "Añadido '$producto'."
    echo "Total de elementos: ${#lista_compra[@]}"
    echo "Lista actual: ${lista_compra[*]}"
}

# Bucle principal del menú
while true; do
    echo ""
    echo "================ GESTOR ================"
    echo "1) Buscar fichero y contar vocales"
    echo "2) Crear fichero con nombre y tamaño"
    echo "3) Lista de la compra sin duplicados"
    echo "0) Salir"
    read -p "Selecciona una opción: " opcion

    case "$opcion" in
        1)
            buscar_y_contar_vocales
            ;;
        2)
            crear_fichero_tamano
            ;;
        3)
            gestionar_lista_compra
            ;;
        0)
            echo "¡Hasta pronto!"
            break
            ;;
        *)
            echo "Opción no válida. Inténtalo de nuevo."
            ;;
    esac
done
