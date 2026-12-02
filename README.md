# GoTasks

App móvil hecha con Flutter para organizar las tareas de tu día a día y no perder la motivación.

## ¿Qué hace?

- **Pantalla de bienvenida:** tiene un mensaje de bienvenida y te lleva a las dos vistas principales.
- **Lista de tareas:** agrega tareas con el botón **+**, las borra con la papelera y toca una para ver su detalle.
- **Tareas guardadas:** se guardan en el celular, así que siguen ahí aunque cierres la app.
- **Inspiración diaria:** muestra una frase motivadora aleatoria y puedes cambiarla con un botón.

## Cómo correrla

Necesitas tener Flutter instalado. Después, en la carpeta del proyecto:

    flutter pub get
    flutter run


## Cómo sacar el instalable de Android

    flutter build apk --release

El archivo queda en `build/app/outputs/flutter-apk/app-release.apk`. Cópialo al celular e dale a instalar.

## En iOS

El proyecto ya está configurado para iOS (con nombre e ícono), pero no se pudo probar porque para compilar en iOS hace falta una Mac con Xcode. 

## Cómo sacar el instalable de iOS

`flutter build ipa`

## Hecho con

- Flutter y Dart
- `shared_preferences` para guardar las tareas en el dispositivo
