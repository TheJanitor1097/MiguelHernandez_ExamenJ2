Proceso ULTRAMEGAFINALPOINT_04
//HACER UN MEGA CODIGO que nos permita identificar cuanta contaminacion libera una empresa 
//dependiendo de cuantos electrodomesticos tenga, cuantas horas laborales se usen estos mismo 
// e identificar el valor de contaminacion de cada apartado, tambien se debe permitir añadir nuevos valores 
	//si el usuario asi lo requiere (Esto sera facilito, mira y aprende)
	//-------------------------------------------------------------------------------------------//
	//Sistema//
	Definir Sistema, primeravez Como Entero;
	Definir TOTAL Como Real;
	primeravez = 1;
	//Sistema//
	//Energia//
	definir SistemaE, RepetirE, Electronicos, ElectronicosTotal, ElectronicosE Como Caracter;
	definir NumElecronicos Como Entero;
	Definir ConsumoEnergetico, CEdia, CEmes, CEano, CETOTAL, FactorEmision Como Real;
	ElectronicosTotal = "";
	CETOTAL = 0;
	CEdia = 0;
	//Energia
	//Gas Natural//
	Definir RGasN Como Caracter;
	Definir Calefaccion, Coccion, ECalefaccion, ECoccion Como entero;
	definir CAdia, CAmes, CAano Como Real;
	CAdia = 0;
	//Gas Natural//
	//Agua//
	Definir Agua, AguaDia, AguaMes, Aguaano Como real;
	Definir RAgua Como Caracter;
	//Agua//
	//Residuos//
	Definir Residuos, ResiduosL, SistemaR, RepetirR Como Caracter;
	Definir ResiduosN Como Entero;
	Definir ResiduosDia, ResiduosMes, ResiduosAno, ResiduosTotal, ResiduosEmision Como Real;
	ResiduosL <- "";
	ResiduosDia = 0;
	//Residuos//
	Escribir "Hola usuario, ¿listo para ingresar los datos? Presiona cualquier tecla para continuar";
	Esperar Tecla;
	Limpiar Pantalla;
		Repetir
			si primeravez = 1 Entonces
				Repetir
					Escribir "Empezemos con los aparatos electronicos, por favor escribe un aparato electronico de la oficina.";
					leer Electronicos;
					Escribir "Ahora digita el nuemero de electronicos de este tipo.";
					leer NumElecronicos;
					Escribir "Ahora ingresa su consumo de energia. (kWh)";
					leer ConsumoEnergetico;
					Escribir "Y por ultimo su factor de emision.(KgCO2)";
					leer FactorEmision;
					ElectronicosTotal <- ElectronicosTotal + Electronicos + " - " + ConvertirATexto(NumElecronicos) + " - Consumo energeitco: " + ConvertirATexto(ConsumoEnergetico) + " /// ";
					CEdia <- (ConsumoEnergetico * NumElecronicos) * 8 * FactorEmision + CEdia;
					CEmes <- CEdia * 31 * FactorEmision;
					CEano <- CEdia * 256 * FactorEmision;
					CETOTAL <- CETOTAL + CEano;
					Escribir "¿Ingresar otro electrodomestico? (S/N)";
					leer ElectronicosE;
					Limpiar Pantalla;
				Hasta Que ElectronicosE = "N" 
			SiNo
				Escribir "¿Desea modificar los datos de energia existentes?(S/N)";
				leer RepetirE;
				si RepetirE = "S" Entonces
					Repetir
						ElectronicosTotal <- "";
						CETOTAL = 0;
						CAdia = 0;
						Escribir "Por favor escribe un aparato electronico de la oficina.";
						leer Electronicos;
						Escribir "Ahora digita el nuemero de electronicos de este tipo.";
						leer NumElecronicos;
						Escribir "Ahora ingresa su consumo de energia. (kWh)";
						leer ConsumoEnergetico;
						Escribir "Y por ultimo su factor de emision.(KgCO2)";
						leer FactorEmision;
						ElectronicosTotal <- ElectronicosTotal + Electronicos + " - " + ConvertirATexto(NumElecronicos) + " - Consumo energeitco: " + ConvertirATexto(ConsumoEnergetico) + " /// ";
						CEdia <- (ConsumoEnergetico * NumElecronicos) * 8 * FactorEmision + CEdia;
						CEmes <- CEdia * 31 * FactorEmision;
						CEano <- CEdia * 256 * FactorEmision;
						CETOTAL <- CETOTAL + CEano;
						Escribir "¿Ingresar otro electrodomestico? (S/N)";
						leer ElectronicosE;
						Limpiar Pantalla;
					Hasta Que ElectronicosE = "N" 
				FinSi
			FinSi
			si primeravez = 1 Entonces
				Escribir "Ahora en el apartado de gas natural...";
				Esperar 2 segundos; 
				Escribir "¿Cauntos aparatos de calefaccion hay en la empresa?";
				leer Calefaccion;
				Escribir "¿Cuanta energia consume al dia?";
				leer ECalefaccion;
				Escribir "¿Cuantos aparatos de coccion hay en la empresa?";
				leer Coccion;
				Escribir "¿Cuanta energia consume al dia?";
				leer ECoccion;
				CAdia <- (Calefaccion * ECalefaccion) * 0.19 + CAdia;
				CAmes <- CAdia * 31;
				CAano <- CAdia * 256;
				Limpiar Pantalla;
			SiNo
				Escribir "Desea sobre-escribir los datos de Gas Natural (S/N)";
				leer RGasN;
				si RGasN = "S" Entonces
					CAdia = 0;
					Escribir "¿Cauntos aparatos de calefaccion hay en la empresa?";
					leer Calefaccion;
					Escribir "¿Cuanta energia consume al dia?";
					leer ECalefaccion;
					Escribir "¿Cuantos aparatos de coccion hay en la empresa?";
					leer Coccion;
					Escribir "¿Cuanta energia consume al dia?";
					leer ECoccion;
					CAdia <- (Calefaccion * ECalefaccion) * 0.19 + CAdia;
					CAmes <- CAdia * 31;
					CAano <- CAdia * 256;
					Limpiar Pantalla;
				FinSi
			FinSi
			si primeravez = 1 Entonces
				Escribir "Escribe ahora la cantidad de agua gastada por la empresa al dia. (litros)";
				leer Agua;
				AguaDia <- Agua * 0.02;
				AguaMes <- AguaDia * 31;
				Aguaano <- AguaDia * 256;
				Limpiar Pantalla;
			SiNo
				Escribir "¿Desea sobre-escribir los datos del apartado agua?";
				leer RAgua;
				si RAgua = "S" Entonces
					Escribir "Escribe ahora la cantidad de agua gastada por la empresa al dia. (litros)";
					leer Agua;
					AguaDia <- Agua * 0.02;
					AguaMes <- AguaDia * 31;
					Aguaano <- AguaDia * 256;
					Limpiar Pantalla;
				FinSi
			FinSi
			si primeravez = 1 Entonces
				Repetir
					Escribir "Ahora, escriba el nombre del residuo que quieres colocar";
					leer Residuos;
					Escribir "Ahora escriba el monton de los residuos (kg)";
					leer ResiduosN;
					Escribir "Por ultimo escribe la emision de estos residuos.";
					leer ResiduosEmision;
					ResiduosL <- ResiduosL + Residuos + "-" + ConvertirATexto(ResiduosN) + "=" + ConvertirATexto(ResiduosEmision) + " // ";
					Escribir "¿Añadir otro residuo? (S/N)";
					leer SistemaR;
					ResiduosDia <- ResiduosN * ResiduosEmision + ResiduosDia;
					ResiduosMes <- ResiduosDia * 31;
					ResiduosAno <- ResiduosDia * 256;
					Limpiar Pantalla;
				Hasta Que SistemaR = "N" 
			SiNo
				Escribir "¿Sobre-escribir datos de residuos? (S/N)";
				leer RepetirR;
				si RepetirR = "S" Entonces
					Repetir
					ResiduosDia = 0;
					ResiduosL = "";
					Escribir "Escriba el nombre del residuo.";
					leer Residuos;
					Escribir "Ahora escriba el monton de los residuos (kg)";
					leer ResiduosN;
					Escribir "Por ultimo escribe la emision de estos residuos.";
					leer ResiduosEmision;
					ResiduosL <- Residuos + "-" + ConvertirATexto(ResiduosN) + "=" + ConvertirATexto(ResiduosEmision) + " // ";
					Escribir "¿Añadir otro residuo? (S/N)";
					leer SistemaR;
					ResiduosDia <- ResiduosN * ResiduosEmision + ResiduosDia;
					ResiduosMes <- ResiduosDia * 31;
					ResiduosAno <- ResiduosDia * 256;
				Hasta Que SistemaR = "N" 
					Limpiar Pantalla;
				FinSi
			FinSi
			Escribir "Fin de la recopilacion de datos...";
			TOTAL <- CETOTAL + CAano + Aguaano + ResiduosAno;
			esperar 2 Segundos;
			Escribir "Pulse cualquier tecla para continuar.";
			Esperar Tecla;
			Limpiar Pantalla;
			Escribir "/// ENERGIA ///";
			Escribir ElectronicosTotal;
			Escribir "Emisiones por dia: ",CEdia,"CO2e/kWh";
			Escribir "Emisiones por mes: " ,CEmes,"CO2e/kWh";
			Escribir "Emisiones por año: " ,CEano,"CO2e/kWh";
			Escribir "Emision total al año: ",CETOTAL,"CO2e/kWh";
			Escribir "";
			Escribir "/// GAS NATURAL ///";
			Escribir "Aparatos de Calefaccionen la empresa: ", Calefaccion;
			Escribir "Aparatos de coccion en la empresa: ",Coccion;
			Escribir "Emisiones por dia: ",CAdia,"CO2e/kWh";
			Escribir "Emisiones por mes: " ,CAmes,"CO2e/kWh";
			Escribir "Emisiones por año: " ,CAano,"CO2e/kWh";
			Escribir "";
			Escribir "/// AGUA ///";
			Escribir "Cantidad de agua gastada al dia: ",Agua,"l";
			Escribir "Emisiones por dia: ",AguaDia,"CO2e/kWh";
			Escribir "Emisiones por mes: " ,AguaMes,"CO2e/kWh";
			Escribir "Emisiones por año: " ,Aguaano,"CO2e/kWh";
			Escribir "";
			Escribir "///RESIDUOS///";
			Escribir ResiduosL;
			Escribir "Emisiones por dia: ",ResiduosDia,"CO2e/kWh";
			Escribir "Emisiones por mes: " ,ResiduosMes,"CO2e/kWh";
			Escribir "Emisiones total al año: ",ResiduosAno,"CO2e/kWh";
			Escribir "";
			Escribir "/// TOTAL ///";
			Escribir "Emisiones total emitidas al año: ", TOTAL,"CO2e/kWh";
			Escribir "";
			Escribir "¿Desea editar datos (S) o apagar el sistema (N)?";
			leer SistemaE;
			primeravez = 0;
		Hasta Que SistemaE = "N"
FinProceso
