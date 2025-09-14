//definir funciones
SubProceso sumandos(num Por Referencia)
	Definir i Como Entero
	Para i<-1 Hasta 5 Con Paso 1 Hacer
		Escribir "Ingrese el sumando Nº",i,":";
		Leer num[i]
	FinPara
FinSubProceso

SubProceso mostrar_sumandos(num) 
	Definir i Como Entero 
	Escribir "-------------------"
	Escribir "Sumandos ingresados:"
	Para i<-1 Hasta 5 Con Paso 1 Hacer
		Escribir "Sumando Nº",i,":",num[i]
	FinPara
FinSubProceso

SubProceso editar_sumando(num Por Referencia)
	Definir pos Como Entero
	Escribir "¿Qué sumando desea editar? (1-5): "
	Leer pos
	Si pos >= 1 Y pos <= 5 Entonces
		Escribir "El valor actual es: ", num[pos]
		Escribir "Ingrese el nuevo valor: "
		Leer num[pos]
		Escribir "Sumando Nº",pos," editado correctamente."
	SiNo
		Escribir "Posición inválida."
	FinSi
FinSubProceso

Funcion resultado_suma <- proceso_(num) 
	Definir sumar Como Real
	Definir i Como Entero
	sumar<-0
	Para i<-1 Hasta 5 Con Paso 1 Hacer
		sumar<-sumar+num[i]
	FinPara
	resultado_suma <- sumar
FinFuncion

SubProceso Elresultado(sumar) 
	Escribir "----------"
	Escribir "El resultado de la suma es: ", sumar
FinSubProceso

//algoritmo principal
Algoritmo sumar5
	Definir num Como Real
	Dimension num[5]
	Definir opcion_ Como Entero
	Definir suma_total Como Real 
	Definir i Como Entero
	
	Para i <- 1 Hasta 5 Con Paso 1 Hacer
		num[i] <- 0
	FinPara
	
	Repetir
		Escribir "====== MENÚ DE SUMAS ======"
		Escribir "1. Ingresar sumandos"
		Escribir "2. Mostrar sumandos ingresados"
		Escribir "3. Editar un sumando"
		Escribir "4. Calcular y mostrar la suma"
		Escribir "5. Salir"
		Escribir "Seleccione una opción:"
		Leer opcion_
		
		Segun opcion_ Hacer
			1: 
				sumandos(num) 
				Escribir "Sumandos ingresados correctamente."
			2: 
				mostrar_sumandos(num) 
			3: 
				editar_sumando(num)
			4: 
				suma_total <- proceso_(num) 
				Elresultado(suma_total) 
			5:
				Escribir "Saliendo del programa..."
			De Otro Modo:
				Escribir "Opción inválida. Por favor, intente de nuevo."
		FinSegun
		Escribir ""
	Hasta Que opcion_ = 5
FinAlgoritmo
