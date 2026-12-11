// PANTALLA 2: muestra los datos recibidos y permite confirmar o cancelar.
// Al pulsar un botón se cierra con Navigator.pop y DEVUELVE un texto
// a la pantalla anterior ('Confirmado' o 'Cancelado').

import 'package:flutter/material.dart';

import '../models/datos_usuario.dart';

/// StatelessWidget porque solo muestra datos: no cambia nada por dentro.
class DetalleScreen extends StatelessWidget {
  // Datos recibidos desde la pantalla 1 a través del constructor.
  final DatosUsuario datos;

  const DetalleScreen({super.key, required this.datos});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle de los datos')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Card con los datos del usuario.
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.person),
                    title: const Text('Nombre'),
                    subtitle: Text(datos.nombre),
                  ),
                  ListTile(
                    leading: const Icon(Icons.email),
                    title: const Text('Correo'),
                    subtitle: Text(datos.correo),
                  ),
                  ListTile(
                    leading: const Icon(Icons.location_city),
                    title: const Text('Ciudad'),
                    subtitle: Text(datos.ciudad),
                  ),
                  ListTile(
                    leading: const Icon(Icons.check_box),
                    title: const Text('Términos y condiciones'),
                    // Operador ternario: si es true muestra "Aceptados".
                    subtitle:
                        Text(datos.aceptaTerminos ? 'Aceptados' : 'No aceptados'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Botones en una fila.
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    key: const Key('botonCancelar'),
                    // pop cierra esta pantalla y devuelve 'Cancelado'.
                    onPressed: () => Navigator.pop(context, 'Cancelado'),
                    icon: const Icon(Icons.close),
                    label: const Text('Cancelar'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: FilledButton.icon(
                    key: const Key('botonConfirmar'),
                    // pop cierra esta pantalla y devuelve 'Confirmado'.
                    onPressed: () => Navigator.pop(context, 'Confirmado'),
                    icon: const Icon(Icons.check),
                    label: const Text('Confirmar'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
