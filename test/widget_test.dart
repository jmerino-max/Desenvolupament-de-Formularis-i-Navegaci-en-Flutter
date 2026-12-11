// Tests de widgets de la práctica.
// Se ejecutan con: flutter test

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:formularis_navegacio/main.dart';

void main() {
  // Test 1: si pulsamos Enviar con todo vacío, salen los errores.
  testWidgets('Con los campos vacíos se muestran los errores',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MiApp()); // dibuja la app

    await tester.tap(find.byKey(const Key('botonEnviar')));
    await tester.pump(); // redibuja para mostrar los errores

    expect(find.text('El nombre es obligatorio'), findsOneWidget);
    expect(find.text('El correo es obligatorio'), findsOneWidget);
    expect(find.text('Selecciona una ciudad'), findsOneWidget);
    expect(find.text('Debes aceptar los términos y condiciones'),
        findsOneWidget);
  });

  // Test 2: un correo sin formato válido da error.
  testWidgets('Un correo inválido muestra error de formato',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MiApp());

    await tester.enterText(find.byKey(const Key('campoCorreo')), 'correo-malo');
    await tester.tap(find.byKey(const Key('botonEnviar')));
    await tester.pump();

    expect(find.text('El formato del correo no es válido'), findsOneWidget);
  });

  // Test 3: flujo completo -> rellenar, navegar, Confirmar y volver.
  testWidgets('Flujo completo devuelve "Confirmado"',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MiApp());

    // Rellenamos nombre y correo.
    await tester.enterText(find.byKey(const Key('campoNombre')), 'Jorge');
    await tester.enterText(
        find.byKey(const Key('campoCorreo')), 'jorge@ejemplo.com');

    // Abrimos el desplegable y elegimos Valencia.
    await tester.tap(find.byKey(const Key('campoCiudad')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Valencia').last);
    await tester.pumpAndSettle();

    // Marcamos el checkbox de términos.
    await tester.tap(find.byKey(const Key('checkTerminos')));
    await tester.pump();

    // Enviamos y esperamos a que termine la animación de navegación.
    await tester.tap(find.byKey(const Key('botonEnviar')));
    await tester.pumpAndSettle();

    // Estamos en la pantalla 2 y se ven los datos.
    expect(find.text('Detalle de los datos'), findsOneWidget);
    expect(find.text('Jorge'), findsOneWidget);
    expect(find.text('jorge@ejemplo.com'), findsOneWidget);
    expect(find.text('Valencia'), findsOneWidget);

    // Pulsamos Confirmar y volvemos a la pantalla 1.
    await tester.tap(find.byKey(const Key('botonConfirmar')));
    await tester.pumpAndSettle();

    // El resultado se ve en el Text y en el SnackBar.
    expect(find.text('Resultado: Confirmado'), findsNWidgets(2));
  });
}
