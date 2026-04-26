#!/bin/bash

# Crear una carpeta que tenga X carpetas adentro. X debe ser un valor solicitado por consola 

read -p "Ingrese el numero de carpetas: " nCarpetas

mkdir -p carpeta_8a && cd carpeta_8a/
for ((i=1; i<=nCarpetas; i++)); do
    mkdir -p carpeta_8a_$i
done
ls
