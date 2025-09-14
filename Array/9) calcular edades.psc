// DefinirFunciones
Funcion añoActual <- solicitarAñoActual
    Definir añoIngresado Como Entero
    Escribir "Digite el año actual:"
    Leer añoIngresado
    añoActual <- añoIngresado
FinFuncion

Funcion añoNacimiento <- solicitarAñoNacimiento(numeroPersona)
    Definir añoNacIngresado Como Entero
    Escribir "Digite el año de nacimiento de la persona ", numeroPersona, ":"
    Leer añoNacIngresado
    añoNacimiento <- añoNacIngresado
FinFuncion

Funcion edad <- calcularEdad(añoActual, añoNacimiento)
    Definir edadCalculada Como Entero
    edadCalculada <- añoActual - añoNacimiento
    edad <- edadCalculada
FinFuncion

// Algoritmo principal
Algoritmo calcular_Edades
    Definir añoActual Como Entero
    Definir añoNac Como Entero
    Definir edades Como Entero
    Dimension añoNac[10]
    Dimension edades[10]
    
    Definir opcion_, i, n Como Entero
    
    Para i <- 1 Hasta 10 Hacer
        añoNac[i] <- 0
        edades[i] <- 0
    FinPara
	
	n <- 0  
    añoActual <- 0
    
    Repetir
        Escribir "------------------------------------"
        Escribir "        MENÚ DE EDADES"
        Escribir "1. Ingresar personas"
        Escribir "2. Mostrar edades"
        Escribir "3. Editar datos de una persona"
        Escribir "4. Recalcular todas las edades"
        Escribir "5. Salir"
        Escribir "------------------------------------"
        Escribir "Elija una opción: "
        Leer opcion_
        
        Segun opcion_ Hacer
            1:
                añoActual <- solicitarAñoActual()
                Escribir "¿Cuántas personas desea ingresar (máx. 10)?"
                Leer n
                Si n > 10 Entonces
                    n <- 10
                FinSi
                Para i <- 1 Hasta n Hacer
                    añoNac[i] <- solicitarAñoNacimiento(i)
                    edades[i] <- calcularEdad(añoActual, añoNac[i])
                FinPara
            2:
                Si n = 0 Entonces
                    Escribir "No hay personas registradas."
                SiNo
                    Escribir "----- Edades registradas -----"
                    Para i <- 1 Hasta n Hacer
                        Escribir "Persona ", i, ": ", edades[i], " años (Nacido en ", añoNac[i], ")"
                    FinPara
                FinSi
            3:
                Escribir "Ingrese el número de la persona a editar (1-", n, "):"
                Leer i
                Si i >= 1 Y i <= n Entonces
                    añoNac[i] <- solicitarAñoNacimiento(i)
                    edades[i] <- calcularEdad(añoActual, añoNac[i])
                SiNo
                    Escribir "Número inválido."
                FinSi
            4:
                Si n = 0 Entonces
                    Escribir "No hay personas para recalcular."
                SiNo
                    añoActual <- solicitarAñoActual()
                    Para i <- 1 Hasta n Hacer
                        edades[i] <- calcularEdad(añoActual, añoNac[i])
                    FinPara
                    Escribir "Las edades fueron recalculadas correctamente."
                FinSi
            5:
                Escribir "Saliendo del programa..."
            De Otro Modo:
                Escribir "Opción inválida, intente de nuevo."
        FinSegun
    Hasta Que opcion_ = 5
FinAlgoritmo
