// Clase modelo: agrupa en un solo objeto los datos del formulario.
// Así podemos pasar TODOS los datos a la segunda pantalla con un único
// parámetro del constructor, en lugar de pasar cada campo por separado.

class DatosUsuario {
  // Los campos son "final": una vez creado el objeto no se pueden cambiar.
  final String nombre;
  final String correo;
  final String ciudad;
  final bool aceptaTerminos;

  // Constructor con parámetros con nombre y obligatorios (required).
  const DatosUsuario({
    required this.nombre,
    required this.correo,
    required this.ciudad,
    required this.aceptaTerminos,
  });
}
