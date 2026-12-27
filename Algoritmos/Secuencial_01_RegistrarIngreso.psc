// SICMO AI – ejercicio PSeInt
Algoritmo Secuencial_01_RegistrarIngreso
    Definir material Como Caracter
    Definir cantidad, costo, total Como Real
    Escribir "Nombre del material:"; Leer material
    Escribir "Cantidad recibida:"; Leer cantidad
    Escribir "Costo unitario:"; Leer costo
    total <- cantidad * costo
    Escribir "Ingreso registrado para: ", material
    Escribir "Valor total: S/ ", total
FinAlgoritmo
