import gladiadores.*

object coliseo{
  method organizarCombate(grupo, otroGrupo){
    grupo.combatirCon(otroGrupo)
  }

  method organizarCombateContraGladiador(grupo, gladiador){
    grupo.forEach({g=>g.pelearCon(gladiador)})
  }

  method curar(gladiador){
    gladiador.curar()
  }

  method curarGrupo(grupo){
    grupo.miembros().forEach({g=>g.curar()})
  }
}