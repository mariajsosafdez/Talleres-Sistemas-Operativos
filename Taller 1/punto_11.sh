#!/bin/bash

# awk -F"|" '{promedio = ($2 + $3 + $4) / 3
#     printf "%s -> %.2f\n", $1, promedio}' punto_11.txt

awk -F"|" '
BEGIN{
print "Nombre Promedio"
}
{
    promedio = ($2 + $3 + $4) / 3
    if (promedio >= 3.0) aprobados++
    printf "%s -> %.2f\n", $1, promedio
}
END {
    print "Cantidad de aprobados:", aprobados
}' punto_11.txt