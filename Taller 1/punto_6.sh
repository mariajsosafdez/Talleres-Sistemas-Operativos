#!/bin/bash

#Investigue y muestre como usar un if o elif cuando la condición depende de un número flotante, por ejemplo, un programa que muestre un mensaje si una variable es mayor a 4.5

# Se hace el ejemplo con una nota, donde >4.5 representaría
# promedio alto, entre 4.5 y 3.5 es promedio medio y 
# <= 3.5 representa promedio bajo
promedio=4.5

if  (( $(echo "$promedio > 4.5" | bc) )); then
    echo "Promedio alto."
elif (( $(echo "$promedio > 3.5" | bc) )); then
    echo "Promedio medio."
else
    echo "Promedio bajo."
fi