// Funciones
Funcion valor <- solicitarValor(mensaje)
    Definir valorAux Como Real
    Escribir mensaje
    Leer valorAux
    valor <- valorAux
FinFuncion

Funcion ganancia <- calcularGanancia(ingresoTotal, gastoTotal)
    Definir resultado Como Real
    resultado <- ingresoTotal - gastoTotal
    ganancia <- resultado
FinFuncion

// Algoritmo principal
Algoritmo GestionGanancias
    Definir ingresos Como Real
    Definir gastos Como Real
    Dimension ingresos[10]
    Dimension gastos[10]
    
    Definir opcion_, i, n Como Entero
    Definir gananciaNeta, totalIngresos, totalGastos Como Real
    
    Para i <- 1 Hasta 10 Hacer
        ingresos[i] <- 0
        gastos[i] <- 0
    FinPara
    
    n <- 0   // contador de registros
    
    Repetir
        Escribir "------------------------------------"
        Escribir "        MENÚ DE GANANCIAS"
        Escribir "1. Ingresar nuevo registro"
        Escribir "2. Mostrar registros"
        Escribir "3. Editar registro"
        Escribir "4. Calcular ganancia neta total"
        Escribir "5. Salir"
        Escribir "------------------------------------"
        Escribir "Elija una opción: "
        Leer opcion_
        
        Segun opcion_ Hacer
            1:
                Si n < 10 Entonces
                    n <- n + 1
                    ingresos[n] <- solicitarValor("Digite el ingreso del registro " + ConvertirATexto(n) + ":")
                    gastos[n] <- solicitarValor("Digite el gasto del registro " + ConvertirATexto(n) + ":")
                SiNo
                    Escribir "No se pueden registrar más datos (límite alcanzado)."
                FinSi
            2:
                Escribir "----- Registros guardados -----"
                Para i <- 1 Hasta n Hacer
                    Escribir "Registro ", i, ": Ingreso = $", ingresos[i], " | Gasto = $", gastos[i], " | Ganancia = $", calcularGanancia(ingresos[i], gastos[i])
                FinPara
            3:
                Escribir "Ingrese el número de registro a editar (1-", n, "):"
                Leer i
                Si i >= 1 Y i <= n Entonces
                    ingresos[i] <- solicitarValor("Digite el nuevo ingreso para el registro " + ConvertirATexto(i) + ":")
                    gastos[i] <- solicitarValor("Digite el nuevo gasto para el registro " + ConvertirATexto(i) + ":")
                SiNo
                    Escribir "Número de registro inválido."
                FinSi
            4:
                totalIngresos <- 0
                totalGastos <- 0
                Para i <- 1 Hasta n Hacer
                    totalIngresos <- totalIngresos + ingresos[i]
                    totalGastos <- totalGastos + gastos[i]
                FinPara
                gananciaNeta <- calcularGanancia(totalIngresos, totalGastos)
                Escribir "Ganancia neta total de todos los registros: $", gananciaNeta
            5:
                Escribir "Saliendo del programa..."
            De Otro Modo:
                Escribir "Opción inválida, intente de nuevo."
        FinSegun
    Hasta Que opcion_ = 5
FinAlgoritmo
