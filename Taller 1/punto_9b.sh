#!/bin/bash 

# Contar la cantidad de subcarpetas almacenadas en una carpeta en particular. También se debe decir la cantidad de archivos adentro de cada subcarpeta

read -p "Ingrese la carpeta: " carpeta

subcarpetas=$(find "$carpeta" -mindepth 1 -maxdepth 1 -type d | wc -l) #type directory

echo "Cantidad de subcarpetas: $subcarpetas"

for subcarpeta in "$carpeta"/*/; do

    nombre=$(basename "$subcarpeta")
    archivos=$(find "$subcarpeta" -maxdepth 1 -type f | wc -l) #type file

    echo "La subcarpeta $nombre tiene $archivos archivos"
done
