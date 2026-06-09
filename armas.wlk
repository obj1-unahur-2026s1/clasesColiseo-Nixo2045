class ArmaDeFilo {
    var property filo // Número entre 0 y 1
    var property longitud // En centímetros
    
    method poderDeAtaque() = filo * longitud
}

class ArmaContundente {
    var property peso
    
    method poderDeAtaque() = peso
}

class Casco {
    method puntosDeArmadura(gladiador) = 10
}

class Escudo {
    method puntosDeArmadura(gladiador) = 5 + (gladiador.destreza() * 0.1)
}