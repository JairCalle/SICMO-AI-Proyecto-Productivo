// SICMO AI – ejercicio PSeInt
Algoritmo Repetitivo_01_RegistrarVariosMateriales
    Definir i, n Como Entero
    Definir nombre Como Caracter
    Definir cantidad Como Real
    Escribir "¿Cuántos materiales registrará?"; Leer n
    Para i <- 1 Hasta n Hacer
        Escribir "Material ", i, ":"; Leer nombre
        Escribir "Cantidad:"; Leer cantidad
        Escribir "Registrado: ", nombre, " - ", cantidad
    FinPara
FinAlgoritmo
