Algoritmo LuchaDeRobots
	
    Definir vida1, vida2, fuerza1, fuerza2, velocidad1, velocidad2 Como Entero
    Definir categoria1, categoria2, habilidad1, habilidad2 Como Cadena
    Definir dano Como Entero
	
    // Datos Robot 1
    Escribir "=== ROBOT 1 ==="
    Escribir "Vida (energia): "
    Leer vida1
    Escribir "Categoria (gordo/delgado): "
    Leer categoria1
    Escribir "Fuerza: "
    Leer fuerza1
    Escribir "Velocidad: "
    Leer velocidad1
    Escribir "Habilidad (mega puño/descarga electrica): "
    Leer habilidad1
	
    // Datos Robot 2
    Escribir "=== ROBOT 2 ==="
    Escribir "Vida (energia): "
    Leer vida2
    Escribir "Categoria (gordo/delgado): "
    Leer categoria2
    Escribir "Fuerza: "
    Leer fuerza2
    Escribir "Velocidad: "
    Leer velocidad2
    Escribir "Habilidad (mega puño/descarga electrica): "
    Leer habilidad2
	
    // Ataque Robot 1
    Escribir ""
    Escribir "ROBOT 1 ATACA PRIMERO"
	
    Si habilidad1 = "mega puño" Entonces
        dano <- fuerza1 + 20
    SiNo
        dano <- fuerza1 + 15
    FinSi
	
    vida2 <- vida2 - dano
	
    Escribir "Robot 1 causa ", dano, " puntos de daño."
    Escribir "Vida restante Robot 2: ", vida2
	
    // Ataque Robot 2 (si sigue vivo)
    Si vida2 > 0 Entonces
		
        Escribir ""
        Escribir "ROBOT 2 CONTRAATACA"
		
        Si habilidad2 = "mega puño" Entonces
            dano <- fuerza2 + 20
        SiNo
            dano <- fuerza2 + 15
        FinSi
		
        vida1 <- vida1 - dano
		
        Escribir "Robot 2 causa ", dano, " puntos de daño."
        Escribir "Vida restante Robot 1: ", vida1
		
    FinSi
	
    // Determinar ganador
    Escribir ""
    Si vida1 > vida2 Entonces
        Escribir "GANADOR: ROBOT 1"
        Escribir "PERDEDOR: ROBOT 2"
    Sino
        Si vida2 > vida1 Entonces
            Escribir "GANADOR: ROBOT 2"
            Escribir "PERDEDOR: ROBOT 1"
        Sino
            Escribir "EMPATE"
        FinSi
    FinSi
	
FinAlgoritmo