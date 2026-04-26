#!/bin/bins

# Saber cuáles archivos en una carpeta han sido modificados en las últimas 24 horas

read -p "Ingrese una carpeta: " carpeta

find "$carpeta" -type f -mtime -1