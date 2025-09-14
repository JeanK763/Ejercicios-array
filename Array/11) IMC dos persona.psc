// Definir Funciones
Funcion peso <- solicitarPesoPersona(numeroPersona)
    Definir pesoAux Como Real
    Escribir "Digite el peso de la persona ", numeroPersona, " (kg):"
    Leer pesoAux
    peso <- pesoAux
FinFuncion

Funcion estatura <- solicitarEstaturaPersona(numeroPersona)
    Definir estaturaAux Como Real
    Escribir "Digite la estatura de la persona ", numeroPersona, " (m):"
    Leer estaturaAux
    estatura <- estaturaAux
FinFuncion

Funcion imc <- calcularIMC(peso, estatura)
    Definir imcAux Como Real
    imcAux <- peso / (estatura * estatura)
    imc <- imcAux
FinFuncion


// Algoritmo principal 
Algoritmo calcular_IMC2
    Dimension pesos[2], estaturas[2], imcs[2]
    Definir opcion_, i Como Entero
    
    // Inicializamos las listas
    Para i <- 1 Hasta 2 Hacer
        pesos[i] <- 0
        estaturas[i] <- 0
        imcs[i] <- 0
    FinPara
    
    Repetir
        Escribir "============================="
        Escribir "       MENÚ PRINCIPAL"
        Escribir "1. Ingresar datos de personas"
        Escribir "2. Mostrar resultados"
        Escribir "3. Editar datos"
        Escribir "4. Salir"
        Escribir "============================="
        Escribir "Seleccione una opción:"
        Leer opcion_
        
        Segun opcion_ Hacer
            1: 
                Para i <- 1 Hasta 2 Hacer
                    pesos[i] <- solicitarPesoPersona(i)
                    estaturas[i] <- solicitarEstaturaPersona(i)
                    imcs[i] <- calcularIMC(pesos[i], estaturas[i])
                FinPara
            2:
                Para i <- 1 Hasta 2 Hacer
                    Si pesos[i] > 0 Y estaturas[i] > 0 Entonces
                        Escribir "Persona ", i, ": Peso= ", pesos[i], " kg, Estatura= ", estaturas[i], " m, IMC= ", imcs[i]
                    SiNo
                        Escribir "Persona ", i, ": Sin datos registrados."
                    FinSi
                FinPara
            3: 
                Escribir "Ingrese el número de persona a editar (1 o 2):"
                Leer i
                Si i >= 1 Y i <= 2 Entonces
                    pesos[i] <- solicitarPesoPersona(i)
                    estaturas[i] <- solicitarEstaturaPersona(i)
                    imcs[i] <- calcularIMC(pesos[i], estaturas[i])
                    Escribir "Datos de la persona ", i, " actualizados."
                SiNo
                    Escribir "Número inválido."
                FinSi
            4:
                Escribir "Saliendo del programa..."
                
            De Otro Modo:
                Escribir "Opción inválida. Intente nuevamente."
        FinSegun
    Hasta Que opcion_ = 4
FinAlgoritmo
