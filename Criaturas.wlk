class Criatura {
  const poderMagico
  const astucia
  var rol

  method cambiarDeRol() {
    rol = rol.nuevoRol()
    }

  method poderOfensivo() = poderMagico * 10 + rol.poderExtra()
  method esAstuta()
  method esExtraordinaria() = rol.esExtraordinario(self)
  method esFormidable() = self.esAstuta() or self.esExtraordinaria()
  method astucia() = astucia
}

class Hada inherits Criatura {
  var kilometrosVuelo = 2

  method kilometrosQuePuedeVolar() = kilometrosVuelo
  override method esAstuta() = astucia > 50
  override method esExtraordinaria() = super() and self.kilometrosQuePuedeVolar() > 10

  method aumentarVuelo(cant) {kilometrosVuelo = (kilometrosVuelo + cant).min(25)}
}

class Duende inherits Criatura{

  override method poderOfensivo() = super() * 1.1
  override method esAstuta() = false
}

//Roles
object guardian {
  method poderExtra() = 100
  method esExtraordinario(criatura) = criatura.poderMagico() > 50
  method nuevoRol() = new Domador(mascotas=[new MascotaMitologica(edad=1, tieneCuernos=false)])
}
class Domador {
  const mascotas = []

  method domarMascota(mascota) {mascotas.add(mascota)}

  method cantidadDeMascotasConCuernos() = mascotas.count({m => m.tieneCuernos()})
  method sonTodasVeteranas() = mascotas.all({m => m.esVeterana()})

  method poderExtra() = 150 * self.cantidadDeMascotasConCuernos()
  method esExtraordinario(criatura) = criatura.poderMagico() >= 15 and self.sonTodasVeteranas()
  method nuevoRol() = if(self.cantidadDeMascotasConCuernos() > 0) {hechicero} else throw new Exception(message="ritual cancelado")
}
object hechicero {
  method poderExtra() = 0
  method esExtraordinario(criatura) = true
  method nuevoRol() = guardian
}

class MascotaMitologica {
  const tieneCuernos
  const edad

  method esVeterana() = edad > 10
  method tieneCuernos() = tieneCuernos
}