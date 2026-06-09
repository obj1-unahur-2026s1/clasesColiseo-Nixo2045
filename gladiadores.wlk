import armas.*

class Mirmillones {
    var property vida = 100
    var property fuerza
    var property arma
    var property armadura
    
    method puntosDeArmadura() = armadura.puntosDeArmadura(self)
    method destreza() = 15 
    method poderDeAtaque() = arma.poderDeAtaque() + fuerza
    method defensa() = self.puntosDeArmadura() + self.destreza()

    method atacar(gladiador) {
        const dañoCalculado = ( self.poderDeAtaque() - gladiador.defensa() ).max(0)
        gladiador.recibirDaño(dañoCalculado)
    }
    method recibirDaño(cantidad) {
        vida = (vida - cantidad).max(0)
    }
    method pelearCon(enemigo) {
        self.atacar(enemigo)
        enemigo.atacar(self)
    }
    method curar() {
        vida = 100
    }

  method formarGrupoCon(unGladiador){ return
    new Grupo(
      nombre="Mirmillolandia",
      miembros=#{unGladiador,self}
    )
  }
}

class Dimachaerus {
    var property vida = 100
    const property armas = []
    var property destreza

    method puntosDeArmadura() = 0
    method fuerza() = 10
    method poderDeAtaque() = armas.sum({p => p.poderDeAtaque()}) + self.fuerza()
    method defensa() = destreza * 0.5

    method atacar(gladiador) {
        const dañoCalculado = ( self.poderDeAtaque() - gladiador.defensa() ).max(0)
        gladiador.recibirDaño(dañoCalculado)
        destreza += 1
    }
    method recibirDaño(cantidad) {
        vida = (vida - cantidad).max(0)
    }
    method pelearCon(enemigo) {
        self.atacar(enemigo)
        enemigo.atacar(self)
    }
    method curar() {
        vida = 100
    }

    method formarGrupoCon(unGladiador){return
    new Grupo(
      nombre="D-" + (self.poderDeAtaque()+unGladiador.poderDeAtaque()).toString(),
      miembros=#{unGladiador,self}
    )
  }
}

class Grupo{
  const property miembros = #{}
  const property nombre
  var cantPeleas = 0

  method agregar(unGladiador){miembros.add(unGladiador)}
  method sacar(unGladiador){miembros.remove(unGladiador)}

  method puedenCombatir() = miembros.filter({m=>m.vida() > 0})
  method campeon() = self.puedenCombatir().max({m=>m.poderDeAtaque()})

  method combatirCon(unGrupo){
    self.campeon().pelearCon(unGrupo.campeon())
    self.campeon().pelearCon(unGrupo.campeon())
    self.campeon().pelearCon(unGrupo.campeon())
    cantPeleas+=3
  }
}