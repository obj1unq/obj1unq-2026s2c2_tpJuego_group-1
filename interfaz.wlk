import controlador.*
import juego.*
import jugador.*





class PersonajeInformacion {
  const property blanco = "FFFFFFFF"

  method textColor() {
    return blanco
  }

  method position() {
    return self.posicionEnPantalla()
  }

  method text() {
    return  self.valorAMostrar().toString()
  }

  method posicionEnPantalla()

  method valorAMostrar()

  method image()
}


object personajeVida inherits PersonajeInformacion{

  override method posicionEnPantalla(){
    return game.at(7, 12) 
  }

  override method valorAMostrar() {
    return jugador.vidaActualmente()
  }

  override method image() {
    return "corazon.png"
  } 

}

object personajeHidratacion inherits PersonajeInformacion{

  override method valorAMostrar() {
    return  jugador.nivelDeAgua()
  }

  override method posicionEnPantalla(){
    return game.at(7, 11) 
  }

  override method image() {
    return "aguaIcono.png"
  } 
}

object personajeHilo inherits PersonajeInformacion{

  override method valorAMostrar() {
    return  jugador.hiloActual()
  }

  override method posicionEnPantalla(){
    return game.at(5, 11)  
  }

  override method image() {
    return "hiloIcono.png"
  }
}



object personajeMadera inherits PersonajeInformacion{

  override method valorAMostrar() {
    return  jugador.madera()
  }

  override method posicionEnPantalla(){
    return game.at(5, 12)   
  }

  override method image() {
    return "maderaIcono.png"
  }

}



object personajeInventario inherits PersonajeInformacion{

  override method valorAMostrar() {
    return " "
  }

  override method posicionEnPantalla(){
    return game.at(0, 12) 
  }

  override method image() {
    return "maderaInventarioVacio.png"
  }

}


object fondoInterfaz{

  var property position = game.at(0,11)

  method image() {
    return "interfaz.png"
  }

}


object estadoDelDia {

  var estado = dia

  method position() {
    return game.at(0,11)
  }

  method image() {
    return estado.image()
  }

  method cambiarEstado() {
    estado = estado.siguiente()
  }

  method reiniciarDia() {
    estado = noche
  }
  
}

object oleadaActual {
  method position() {
    return game.at(2,11)
  }

  method text() {
    return "Oleada Actual: " ++ controladorDeDiaNoche.oleadaActual()
  }

  method textColor() = "FF0000FF"


}

object dia {
  method image() {
    return "logoSol.png"
  }

  method siguiente() {
    return noche
  }
}

object noche {
  method image() {
    return "logoLuna.png"
  }



  method siguiente() {
    return dia
  }
}