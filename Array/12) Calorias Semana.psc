// Definir Funciones 
Funcion caloriasDelDia <- pedirCalorias(dia)
    Definir caloriasAux Como Real
    Escribir "Ingrese las calorías consumidas en el día ", dia, ":"
    Leer caloriasAux
    caloriasDelDia <- caloriasAux
FinFuncion

Funcion totalCaloriasSemana <- calcularSumaCalorias(calorias, n)
    Definir sumaCalorias, i Como Real
    sumaCalorias <- 0
    Para i <- 1 Hasta n Hacer
        sumaCalorias <- sumaCalorias + calorias[i]
    FinPara
    totalCaloriasSemana <- sumaCalorias
FinFuncion

// Algoritmo principal
Algoritmo Calorias_Semana
    Dimension calorias[7]
    Definir opcion_, i Como Entero
    Definir totalSemana Como Real
    
    Para i <- 1 Hasta 7 Hacer
        calorias[i] <- 0
    FinPara
    
    Repetir
        Escribir "==============================="
        Escribir "      MENÚ CALORÍAS SEMANA"
        Escribir "1. Ingresar calorías por día"
        Escribir "2. Mostrar calorías registradas"
        Escribir "3. Editar calorías de un día"
        Escribir "4. Calcular total de la semana"
        Escribir "5. Salir"
        Escribir "==============================="
        Escribir "Seleccione una opción:"
        Leer opcion_
        
        Segun opcion_ Hacer
            1:
                Para i <- 1 Hasta 7 Hacer
                    calorias[i] <- pedirCalorias(i)
                FinPara
                
            2:
                Escribir "----- Calorías registradas -----"
                Para i <- 1 Hasta 7 Hacer
                    Escribir "Día ", i, ": ", calorias[i], " cal."
                FinPara
                
            3:
                Escribir "Ingrese el número de día a editar (1-7):"
                Leer i
                Si i >= 1 Y i <= 7 Entonces
                    calorias[i] <- pedirCalorias(i)
                    Escribir "Día ", i, " actualizado correctamente."
                SiNo
                    Escribir "Número de día inválido."
                FinSi
                
            4:
                totalSemana <- calcularSumaCalorias(calorias, 7)
                Escribir "El total de calorías consumidas en la semana es: ", totalSemana, " cal."
                
            5:
                Escribir "Saliendo del programa..."
                
            De Otro Modo:
                Escribir "Opción inválida, intente de nuevo."
        FinSegun
    Hasta Que opcion_ = 5
FinAlgoritmo
