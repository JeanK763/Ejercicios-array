//Definir Funciones 
Funcion promedioMateria <- CalcularPromedioMateria(numMateria, notas)
    Definir i Como Entero
    Definir sumaLocal Como Real
    sumaLocal <- 0
    Para i <- 1 Hasta 3 Hacer    
        Escribir "Digite la nota Nº", i, " de la materia Nº", numMateria, ":"
        Leer notas[numMateria, i]  
        sumaLocal <- sumaLocal + notas[numMateria, i]
    FinPara
    promedioMateria <- sumaLocal / 3
FinFuncion

Funcion promedioGeneral <- CalcularPromedioGeneral(promedios)
    Definir i Como Entero
    Definir sumaLocal Como Real
    sumaLocal <- 0
    Para i <- 1 Hasta 3 Hacer    // fijo en 3 materias
        sumaLocal <- sumaLocal + promedios[i]
    FinPara
    promedioGeneral <- sumaLocal / 3
FinFuncion

SubProceso MostrarResultados(promedios, promedioFinal)
    Definir i Como Entero
    Para i <- 1 Hasta 3 Hacer
        Escribir "Materia ", i, " - Promedio: ", promedios[i]
    FinPara
    Escribir "Promedio general: ", promedioFinal
FinSubProceso

SubProceso EditarNota(notas Por Referencia, promedios Por Referencia)
    Definir mat, pos, i Como Entero
    Definir sumaLocal Como Real
    Escribir "¿De qué materia desea editar la nota? (1-3): "
    Leer mat
    Si mat >= 1 Y mat <= 3 Entonces
        Escribir "¿Qué nota desea editar? (1-3): "
        Leer pos
        Si pos >= 1 Y pos <= 3 Entonces
            Escribir "Valor actual: ", notas[mat, pos]
            Escribir "Ingrese el nuevo valor: "
            Leer notas[mat, pos]
            // recalcular promedio de esa materia
            sumaLocal <- 0
            Para i <- 1 Hasta 3 Hacer
                sumaLocal <- sumaLocal + notas[mat, i]
            FinPara
            promedios[mat] <- sumaLocal / 3
            Escribir "Nota editada y promedio de la materia actualizado."
        SiNo
            Escribir "Posición de nota inválida."
        FinSi
    SiNo
        Escribir "Número de materia inválido."
    FinSi
FinSubProceso

// algoritmo principal
Algoritmo El_promedio
    Definir i, opcion_ Como Entero
    Definir promFinal Como Real
	
    Dimension promedios[3]
    Dimension notas[3, 3]   
	
    Para i <- 1 Hasta 3 Hacer
        promedios[i] <- 0
    FinPara
	
    Repetir
        Escribir "------MENÚ ------"
        Escribir "1. Ingresar notas y calcular promedios por materia"
        Escribir "2. Mostrar promedios por materia"
        Escribir "3. Mostrar promedio general"
        Escribir "4. Editar una nota"
        Escribir "5. Salir"
        Escribir "Seleccione una opción:"
        Leer opcion_
		
        Segun opcion_ Hacer
            1:
                Para i <- 1 Hasta 3 Hacer
                    promedios[i] <- CalcularPromedioMateria(i, notas)
                FinPara
            2:
                Para i <- 1 Hasta 3 Hacer
                    Escribir "Materia ", i, " - Promedio: ", promedios[i]
                FinPara
            3:
                promFinal <- CalcularPromedioGeneral(promedios)
                MostrarResultados(promedios, promFinal)
            4:
                EditarNota(notas, promedios)
            5:
                Escribir "Saliendo del programa..."
            De Otro Modo:
                Escribir "Opción inválida. Intente de nuevo."
        FinSegun
        Escribir ""
    Hasta Que opcion_ = 5
FinAlgoritmo
