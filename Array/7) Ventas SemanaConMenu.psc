// Funciones 
Funcion nombreDelDia <- solicitarNombreDia(numeroDia)
    Definir nombreIngresado Como Cadena
    Escribir "Ingrese el nombre del día ", numeroDia, ":"
    Leer nombreIngresado
    nombreDelDia <- nombreIngresado
FinFuncion

Funcion ventasDelDia <- solicitarVentasDia(nombreDia)
    Definir ventasIngresadas Como Real
    Escribir "Total de ventas para ", nombreDia, " ($):"
    Leer ventasIngresadas
    ventasDelDia <- ventasIngresadas
FinFuncion

Funcion totalVentas <- calcularTotalVentas(ventas, n)
    Definir i Como Entero
    Definir suma Como Real
    suma <- 0
    Para i <- 1 Hasta n Con Paso 1 Hacer
        suma <- suma + ventas[i]
    FinPara
    totalVentas <- suma
FinFuncion

// Algoritmo principal 
Algoritmo VentasSemanaConMenu
    Definir dias Como Cadena
    Definir ventas Como Real
    Dimension dias[7]
    Dimension ventas[7]
    
    Definir opcion, i Como Entero
    Definir totalSemanal Como Real

    Para i <- 1 Hasta 7 Hacer
        dias[i] <- ""
        ventas[i] <- 0
    FinPara
    
    Repetir
        Escribir "------------------------------------"
        Escribir "        MENÚ VENTAS SEMANALES"
        Escribir "1. Ingresar datos de ventas"
        Escribir "2. Mostrar datos de ventas"
        Escribir "3. Editar datos de un día"
        Escribir "4. Calcular total de ventas semanales"
        Escribir "5. Salir"
        Escribir "------------------------------------"
        Escribir "Elija una opción: "
        Leer opcion
        
        Segun opcion Hacer
            1:
                Para i <- 1 Hasta 7 Hacer
                    dias[i] <- solicitarNombreDia(i)
                    ventas[i] <- solicitarVentasDia(dias[i])
                FinPara
            2:
                Escribir "----- Ventas registradas -----"
                Para i <- 1 Hasta 7 Hacer
                    Si dias[i] <> "" Entonces
                        Escribir dias[i], ": $", ventas[i]
                    SiNo
                        Escribir "Día ", i, " sin registrar"
                    FinSi
                FinPara
            3:
                Escribir "Ingrese el número de día a editar (1-7):"
                Leer i
                Si i >= 1 Y i <= 7 Entonces
                    dias[i] <- solicitarNombreDia(i)
                    ventas[i] <- solicitarVentasDia(dias[i])
                SiNo
                    Escribir "Número inválido"
                FinSi
            4:
                totalSemanal <- calcularTotalVentas(ventas, 7)
                Escribir "El total de ventas en la semana es: $", totalSemanal
            5:
                Escribir "Saliendo del programa..."
            De Otro Modo:
                Escribir "Opción inválida, intente de nuevo."
        FinSegun
    Hasta Que opcion = 5
FinAlgoritmo
