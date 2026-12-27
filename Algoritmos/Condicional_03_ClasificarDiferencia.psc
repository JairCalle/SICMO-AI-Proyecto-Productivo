// SICMO AI – ejercicio PSeInt
Algoritmo Condicional_03_ClasificarDiferencia
    Definir fisico, sistema, diferencia Como Real
    Escribir "Cantidad física:"; Leer fisico
    Escribir "Cantidad del sistema:"; Leer sistema
    diferencia <- fisico - sistema
    Si diferencia = 0 Entonces
        Escribir "Inventario conforme"
    SiNo
        Si diferencia > 0 Entonces
            Escribir "Sobrante de ", diferencia
        SiNo
            Escribir "Faltante de ", Abs(diferencia)
        FinSi
    FinSi
FinAlgoritmo
