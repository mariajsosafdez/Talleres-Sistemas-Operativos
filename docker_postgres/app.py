import psycopg2
import time
import os

# Esperar a que la DB esté lista
time.sleep(5)

conexion = psycopg2.connect( # Trae los datos del compose
    host=os.getenv("DB_HOST"),  
    database=os.getenv("DB_NAME"),
    user=os.getenv("DB_USER"),
    password=os.getenv("DB_PASSWORD"),
    port="5432"
)

cursor = conexion.cursor()

# Crear una tabla
cursor.execute("""
CREATE TABLE IF NOT EXISTS materias (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(50),
    nota NUMERIC(3,2)
);
""")

# Inserta varios datos a la vez
datos = [
    ("Sistemas Operativos", 5.0),
    ("Cálculo", 4.2),
    ("Estructuras", 4.5)
]

cursor.executemany("""
INSERT INTO materias (nombre, nota)
VALUES (%s, %s);
""", datos)
# Extra: guarda los datos así para evitar inyecciones sql

conexion.commit()

# Select para mostrar los datos que guardamos
cursor.execute("SELECT * FROM materias;")
filas = cursor.fetchall()

print("Datos en la tabla:")
for fila in filas:
    print(fila)

cursor.close()
conexion.close()