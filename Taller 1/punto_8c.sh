#!/bin/bash

# Usando el resultado del script anterior, se debe modificar el nombre de todos los archivos que tengan un número par como nombre para que ahora tengan un número impar como nombre

read -p "Ingrese el numero de carpetas: " nCarpetas

mkdir -p carpeta_8c && cd carpeta_8c/
for ((i=1; i<=nCarpetas; i++)); do
    mkdir -p carpeta_8c_$i && cd carpeta_8c_$i
    read -p "Ingrese el numero de archivos: " nArchivos
    for((j=1; j<=nArchivos; j++)); do
        touch archivo_$RANDOM
    done
    cd ..
done
for carpeta in $(ls); do
    ls $carpeta
done
for carpeta in $(ls); do
    cd $carpeta
    for archivo in $(ls); do
    numero=${archivo##*_}
        if (( $numero % 2 == 0 )); then
            mv "$archivo" "${archivo%_*}_$((numero + 1))"
        fi
    done
    cd ..
done