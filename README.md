# RA2_1_Ac1 · Desenvolupament de Formularis i Navegació en Flutter

**Alumno:** Jorge Merino (`jmerino-max`)
**Módulo:** Programació multimèdia i dispositius mòbils · CFGS DAM 2º

Aplicación Flutter con dos pantallas:

1. **Formulario** (`FormularioScreen`): el usuario escribe su nombre y su correo, elige una ciudad y acepta los términos.
2. **Detalle** (`DetalleScreen`): muestra los datos recibidos y permite **Confirmar** o **Cancelar**. La respuesta vuelve a la primera pantalla, que la muestra en un `SnackBar` y en un `Text`.

---

## 1. Cómo se cumple cada requisito

| # | Requisito | Dónde está | Widget / técnica |
|---|-----------|-----------|------------------|
| 1 | Formulario con validación: Nombre obligatorio y Correo obligatorio con formato válido | `lib/screens/formulario_screen.dart` | `Form` + `GlobalKey<FormState>`, dos `TextFormField` con `validator` (`_validarNombre`, `_validarCorreo` con `RegExp`) |
| 2 | Checkbox "Acepto los términos y condiciones" obligatorio para enviar | `lib/screens/formulario_screen.dart` | `CheckboxListTile` dentro de un `FormField<bool>` con `validator: _validarTerminos` |
| 3 | Desplegable de ciudad (Barcelona, Madrid, Valencia, Sevilla, Bilbao) | `lib/screens/formulario_screen.dart` | `DropdownButtonFormField<String>` con `validator: _validarCiudad` |
| 4 | Botón "Enviar" que valida y navega a la segunda pantalla pasando los datos | `formulario_screen.dart` (`_enviar`) y `lib/models/datos_usuario.dart` | `_formKey.currentState!.validate()`, `Navigator.push` + `MaterialPageRoute`, datos pasados **por el constructor** en un objeto `DatosUsuario` |
| 5 | La segunda pantalla devuelve un resultado que se muestra en la primera | `lib/screens/detalle_screen.dart` y `_enviar` | `Navigator.pop(context, 'Confirmado' / 'Cancelado')`, `await Navigator.push<String>(...)`, `setState` + `Text` y `ScaffoldMessenger.showSnackBar` |

---

## 2. Estructura del proyecto

```
lib/
├── main.dart                     # Punto de entrada: MaterialApp y pantalla inicial
├── models/
│   └── datos_usuario.dart        # Clase modelo con los datos del formulario
└── screens/
    ├── formulario_screen.dart    # Pantalla 1: formulario + validación + navegación
    └── detalle_screen.dart       # Pantalla 2: muestra datos y devuelve resultado
test/
└── widget_test.dart              # 3 tests de widgets
assets/                           # Recursos (declarado en pubspec.yaml)
docs/evidencias/                  # Salida de los tests y capturas
```

---

## 3. Cómo ejecutarlo

Requisitos: Flutter SDK (canal stable) y Android Studio con el plugin de Flutter, o un navegador.

```bash
flutter pub get        # descarga las dependencias
flutter run            # ejecuta la app (emulador Android, Chrome o Windows)
flutter test           # ejecuta los tests
flutter analyze        # análisis estático del código
```

En Android Studio: **File › Open** sobre esta carpeta, elegir el emulador **Medium Phone API 37** como dispositivo y pulsar ▶ Run.

> **Nota:** la ruta de la carpeta contiene caracteres no ASCII (`2º`, `ó`), y por eso Android no compilaba. Se ha añadido `android.overridePathCheck=true` en `android/gradle.properties` para solucionarlo.
> El dispositivo *Windows (desktop)* no funciona en este PC porque necesita Visual Studio con C++.

Capturas: `docs/evidencias/captura_emulador_android.png` (emulador Android) y `docs/evidencias/captura_formulario_web.jpg` (web).

> Si faltan las carpetas de plataforma (`android/`, `web/`, `windows/`), se generan con:
> `flutter create . --project-name formularis_navegacio --platforms=android,web,windows`
> (no sobrescribe los archivos de `lib/` ni `test/` que ya existen).

---

## 4. Tests

`test/widget_test.dart` contiene tres tests:

1. **Campos vacíos:** al pulsar *Enviar* sin rellenar nada aparecen los cuatro mensajes de error.
2. **Correo inválido:** con `correo-malo` aparece *"El formato del correo no es válido"*.
3. **Flujo completo:** se rellena el nombre y el correo, se elige *Valencia*, se marca el checkbox y se pulsa *Enviar*. Se comprueba que la pantalla de detalle muestra los datos, se pulsa *Confirmar* y se comprueba que la primera pantalla muestra *"Resultado: Confirmado"* (en el `Text` y en el `SnackBar`).

### Resultados (Flutter 3.50.3 · Dart 3.14.3)

```
00:00 +0: Con los campos vacíos se muestran los errores
00:01 +1: Un correo inválido muestra error de formato
00:01 +2: Flujo completo devuelve "Confirmado"
00:03 +3: All tests passed!
```

La salida completa está en `docs/evidencias/test_output.txt`.

`flutter analyze` no da errores ni warnings, solo 4 avisos *info*: en esta versión de Flutter, `package:flutter/material.dart` aparece como obsoleto en favor de `package:material_ui`. Se mantiene `material.dart` porque es el import que se usa en el temario y funciona igual.

---

## 5. Explicación del código (para la defensa)

### `main.dart`
- `main()` llama a `runApp(const MiApp())`, que dibuja el widget raíz.
- `MiApp` es un `StatelessWidget` que devuelve un `MaterialApp`. El `MaterialApp` crea el **Navigator** (la pila de pantallas) y define `home: FormularioScreen()` como primera pantalla.

### `models/datos_usuario.dart`
- `DatosUsuario` agrupa `nombre`, `correo`, `ciudad` y `aceptaTerminos`.
- Los campos son `final` y el constructor usa parámetros `required`. Así nos aseguramos de que siempre vienen todos los datos y de que no cambian después.
- Sirve para pasar todos los datos a la pantalla 2 con **un solo parámetro**.

### `screens/formulario_screen.dart`
- Es un `StatefulWidget` porque su contenido cambia: el checkbox, la ciudad elegida y el resultado.
- `GlobalKey<FormState> _formKey`: identifica el `Form`. Con `_formKey.currentState!.validate()` se ejecutan **todos** los `validator` a la vez.
- `TextEditingController`: guarda el texto escrito en cada `TextFormField`. Se liberan en `dispose()`.
- **Validadores:** cada uno devuelve `null` si el valor es correcto, o un `String` con el error, que Flutter muestra debajo del campo.
  - `_validarCorreo` usa la `RegExp` `^[\w.+-]+@[\w-]+\.[\w.-]+$`, que comprueba que haya texto, una `@`, un dominio, un punto y una extensión.
- **Checkbox:** `Checkbox` no tiene `validator`, así que se envuelve en un `FormField<bool>`. En `onChanged` se actualiza el estado con `setState` y se llama a `estadoCampo.didChange(...)` para que el formulario conozca el nuevo valor.
- **Dropdown:** `DropdownButtonFormField` crea un `DropdownMenuItem` por cada ciudad de la lista con `.map(...).toList()`. `onChanged` guarda la ciudad en `_ciudadSeleccionada`.
- **`_enviar()`** (es `async`):
  1. Valida el formulario. Si algún campo falla, sale con `return`.
  2. Crea un objeto `DatosUsuario`.
  3. Ejecuta `await Navigator.push<String>(context, MaterialPageRoute(builder: (_) => DetalleScreen(datos: datos)))`: abre la pantalla 2 y **espera** a que se cierre.
  4. Comprueba `mounted` (buena práctica después de un `await`).
  5. Guarda la respuesta con `setState` (se ve en el `Text`) y muestra un `SnackBar`. Si se vuelve con la flecha atrás, la respuesta es `null` y se muestra *"Sin respuesta"*.

### `screens/detalle_screen.dart`
- Es un `StatelessWidget` que recibe `DatosUsuario datos` por el constructor y lo muestra en una `Card` con varios `ListTile`.
- **Confirmar** → `Navigator.pop(context, 'Confirmado')` y **Cancelar** → `Navigator.pop(context, 'Cancelado')`. `pop` quita la pantalla de la pila y su segundo parámetro es el valor que recibe el `await` de la pantalla 1.

### Resumen de la navegación
```
FormularioScreen ──Navigator.push(DetalleScreen(datos))──▶ DetalleScreen
       ▲                                                       │
       └──────────── Navigator.pop(context, 'Confirmado') ─────┘
```

---

## 6. Control de versiones (git)

- Repositorio: https://github.com/jmerino-max/Desenvolupament-de-Formularis-i-Navegaci-en-Flutter
- Configuración: `user.name = jmerino-max`, `init.defaultBranch = main`, remoto `origin` por HTTPS.
- Primer commit: *"Proyecto Flutter inicial"* (`.gitignore` de Flutter y README).
- `.gitignore` excluye `build/`, `.dart_tool/`, `.idea/` y otros ficheros generados.
- El código de la práctica se sube desde Android Studio (**Git › Commit** y **Push**).
