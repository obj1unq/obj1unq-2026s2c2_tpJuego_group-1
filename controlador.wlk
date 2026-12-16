import items.*
import wollok.game.*
import juego.*
import jugador.*
import enemigos.*
import interfaz.*
import mainJuego.*


const timerDiaYNoche = game.tick(20000, {controladorDeDiaNoche.cambiarEstado()}, false)
const timerDesidratacion = game.tick(2000, {jugador.consumirAgua()}, false)

const timerMurcielagos = game.tick(3000, {creadorDeMurcielagos.crearMurcielago()}, false)

const arbol1 = new Arbol(position = game.at(3,5))
const arbol2 = new Arbol(position = game.at(5,8))
const arbol3 = new Arbol(position = game.at(9,5))


const agua1 = new Agua()


object creadorDeMurcielagos {

  const todosLosMurcielagos = #{}

  method crearMurcielago() {
     const x = 0.randomUpTo(game.width()).truncate(0)
     constructorMurcielago.construir(150,game.at(x,10))
  }

  method añadorMurcielago(murcielago) {
    todosLosMurcielagos.add(murcielago)
  }

  method sacarTodosLosMurcielagos() {
    timerMurcielagos.stop()
    todosLosMurcielagos.forEach({murcielago => game.removeVisual(murcielago)})
  }
}

object creadorDeArañas {

  const todasLasArañas = #{}

  method crearArana() {
     const y = 0.randomUpTo(game.height() - 3).truncate(0)
     constructorAraña.construir(300,game.at(6,y))
  }

  method añadorArana(arana) {
    todasLasArañas.add(arana)
  }

  method sacarTodosLasArana() {
    todasLasArañas.forEach({arana => game.removeVisual(arana)})
  }

  method aumentarVelocidad() {
    todasLasArañas.forEach({arana => arana.aumentarVelocidad()})
  }
}

object creadorDeSerpiente {

  const todasLasSerpientes = #{}

  method crearSerpiente() {
     const x = 0.randomUpTo(game.width()).truncate(0)
     constructorSerpiente.construir(500,game.at(x,10))
  }

  method añadirSerpiente(serpiente) {
    todasLasSerpientes.add(serpiente)
  }

  method sacarTodasLasSerpientes() {
    timerMurcielagos.stop()
    todasLasSerpientes.forEach({serpiente => game.removeVisual(serpiente)})
  }
}


object constructorTelaAraña{

  const todasLasTelas = #{}

  method construir(){
    const x = 0.randomUpTo(game.width()).truncate(0)
    const y = 0.randomUpTo(game.height() - 3).truncate(0)
    const tela = new TelaDeAraña(position = game.at(x,y))
    todasLasTelas.add(tela)
    game.addVisual(tela)
  }

  method sacarTodasLasTelas() {
    todasLasTelas.forEach({tela => game.removeVisual(tela)})
  }
}

object controladorDeDiaNoche {
  var estado = estadoInicial
  var property oleadaActual = 1

  method estado() {
    return estado
  }

  method image() {
    return estado.image()
  }

  method position() {
    return estado.position()
  }

  method cambiarEstado() {
    estado = estado.estadoSiguiente()
    estado.realizarAccion()
  }

  method reiniciarEstado() {
    oleadaActual = 1
    estado = estadoInicial
    estado.realizarAccion()
  }
}


class EstadoDia {
  
  method image()

  method estadoSiguiente() 

  method realizarAccion() {}

  method position() {
    return game.at(0, 0)
  }

}

object estadoInicial inherits EstadoDia {
  override method image(){
    return "arenaDia1.png"
  }

  override method estadoSiguiente(){
    return estadoInicialSegundo
  }

  override method realizarAccion(){
    game.addVisual(agua1)
    estadoDelDia.cambiarEstado()
    timerMurcielagos.stop()
    creadorDeArañas.crearArana()
    creadorDeArañas.crearArana()
    creadorDeArañas.crearArana()
    constructorTelaAraña.construir()
  }

}

object estadoInicialSegundo inherits EstadoDia {
  override method image(){
    return "arenaDia2.png"
  }

  override method estadoSiguiente(){
    return estadoInicialTercero
  }

  override method realizarAccion(){
    agua1.cambiarPosicion()
    controladorDeDiaNoche.oleadaActual(2)
    creadorDeSerpiente.crearSerpiente()
    creadorDeSerpiente.crearSerpiente()
    constructorTelaAraña.construir()
    constructorTelaAraña.construir()
  }
}

object estadoInicialTercero inherits EstadoDia {
  override method image(){
    return "arenaDia3.png"
  }

  override method estadoSiguiente(){
    return estadoPreNocheInicial
  } 

  override method realizarAccion(){
    controladorDeDiaNoche.oleadaActual(3)
    creadorDeSerpiente.crearSerpiente()
    creadorDeArañas.crearArana()
    agua1.cambiarPosicion()
    constructorTelaAraña.construir()
    constructorTelaAraña.construir()
    constructorTelaAraña.construir()

  }
}

object estadoPreNocheInicial inherits EstadoDia {
  override method image(){
    return "arenaDia4.png"
  }

  override method estadoSiguiente(){
    return estadoNocheInicial
  }

  override method realizarAccion(){
    controladorDeDiaNoche.oleadaActual(4)
    creadorDeArañas.crearArana()
    agua1.cambiarPosicion()
    constructorTelaAraña.construir()
    constructorTelaAraña.construir()
    constructorTelaAraña.construir()
    constructorTelaAraña.construir()
  }
}


object estadoNocheInicial inherits EstadoDia {

  override method image(){
    return "arenaDia5.png"
  }

  override method estadoSiguiente(){
    return estadoNoche
  }

  override method realizarAccion(){
    controladorDeDiaNoche.oleadaActual(5)
    creadorDeSerpiente.crearSerpiente()
    estadoDelDia.cambiarEstado()
    game.addVisual(cofre)
    agua1.cambiarPosicion()
    timerMurcielagos.start()
    constructorTelaAraña.construir()
    constructorTelaAraña.construir()
  }  
}

object estadoNoche inherits EstadoDia {
  override method image(){
    return "arenaDia6.png"
  }
 
  override method estadoSiguiente(){
    return estadoInicial
  }
  

  override method realizarAccion(){
    agua1.cambiarPosicion()
    controladorDeDiaNoche.oleadaActual(6)
    constructorTelaAraña.construir()
  }  
}