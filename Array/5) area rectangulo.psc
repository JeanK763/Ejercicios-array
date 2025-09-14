// Definir funciones
Funcion base <- obtenerBaseRectangulo
    Definir baseIngresada Como Real
    Escribir "Digite la base del rectángulo en metros:"
    Leer baseIngresada
    base <- baseIngresada
FinFuncion

Funcion altura <- obtenerAlturaRectangulo
    Definir alturaIngresada Como Real
    Escribir "Digite la altura del rectángulo en metros:"
    Leer alturaIngresada
    altura <- alturaIngresada
FinFuncion

Funcion area <- calcularAreaRectangulo(base, altura)
    Definir areaCalculada Como Real
    areaCalculada <- base * altura
    area <- areaCalculada
FinFuncion

SubProceso mostrarDatos(base, altura)
    Escribir "Base actual: ", base, " metros"
    Escribir "Altura actual: ", altura, " metros"
FinSubProceso

// Algoritmo principal
Algoritmo calcularAreaRectanguloPrincipal
    Definir baseRectangulo, alturaRectangulo, areaRectangulo Como Real
    Definir opcion_ Como Entero

    baseRectangulo <- 0
    alturaRectangulo <- 0
    
    Repetir
        Escribir ""
        Escribir "==== Menú de opciones ===="
        Escribir "1. Ingresar/Editar base"
        Escribir "2. Ingresar/Editar altura"
        Escribir "3. Mostrar base y altura actuales"
        Escribir "4. Calcular área"
        Escribir "5. Salir"
        Escribir "Seleccione una opción:"
        Leer opcion_
        
        Segun opcion_ Hacer
            1:
                baseRectangulo <- obtenerBaseRectangulo()
            2:
                alturaRectangulo <- obtenerAlturaRectangulo()
            3:
                mostrarDatos(baseRectangulo, alturaRectangulo)
            4:
                Si baseRectangulo = 0 O alturaRectangulo = 0 Entonces
                    Escribir "? Debe ingresar la base y la altura antes de calcular el área."
                SiNo
                    areaRectangulo <- calcularAreaRectangulo(baseRectangulo, alturaRectangulo)
                    Escribir "El área del rectángulo es: ", areaRectangulo, " m2"
                FinSi
            5:
                Escribir "Saliendo del programa..."
            De Otro Modo:
                Escribir "Opción inválida. Intente de nuevo."
        FinSegun
    Hasta Que opcion_ = 5
FinAlgoritmo
