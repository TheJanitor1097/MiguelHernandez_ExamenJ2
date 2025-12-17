Proceso ExamenPunto_02
	Definir Tiempo,MenorTiempo, sistema Como Entero;
	MenorTiempo <- 9999999;
	para sistema <- 1 Hasta 10 Hacer
		Escribir "Digite el tiempo del corredor.";
		leer Tiempo;
		si Tiempo < MenorTiempo Entonces
			MenorTiempo <- Tiempo;
		FinSi
	FinPara
	Escribir "El menor tiempo fue: ", MenorTiempo;
FinProceso
