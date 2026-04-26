#!/bin/bash

# Comprimir los archivos y/o carpetas adentro de una carpeta 

read -p "Ingrese carpeta a comprimir: " carpeta
tar -czf carpeta_comprimida.tar.gz "$carpeta/"

#Para usar zip hay que instalarlo por medio de sudo apt install zip
read -p "Ingrese carpeta a comprimir: " carpeta
zip -r carpeta_comprimida.zip "$carpeta/"
