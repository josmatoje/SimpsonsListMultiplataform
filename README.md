# SimpsonsListMultiplataform
This app is a list of the characters from the TV show The Simpsons. The app use KMM for the backend and SwiftUI for the iOS interface, beeing posible to create an Android interface in JetpackCompose.

## Cómo generar el framework KMM.
    Primero tendriamos que realizar unas pequeñas configuraciones en el shared/build.gradle.kts.
    Debemos compilar el modulo de xcframeworks. En consola './gradlew assembleXCFramework'
    Luego deberiamos buscar en shared/build/xcode-frameworks/debug/ un paquete que sea Shared.frameworks.
    Finalmente, ese es el paquete que deberiamos importar al proyecto de scode si deseamos trabajar con el framework de manera independiente.
    
## Cómo ejecutar la app en Xcode.
    Simplemente entrando en la carpeta iOSApp del proyecto y haciendo doble click en el archivo iosApp.xcodeproj nos abrirá automaticamente el proyecto siempre que tengamos xCode instalado.
    
## Decisiones técnicas que tomaste.
    He decidido no usar ComposeMultiplataform porque prefiero usar toda la potencia que tiene swiftUI siendo lenguaje nativo para iOS y desarrollando así la parte visual sin perder ninguna opción nativa de iOS.
    He seguido una arquitectura MVVM agrupando las vistas y los viewModels en carpetas, aunque para un proyecto más grande se podría plantear una agrupación por pantallas en la que tuvieras la vista y su viewModel en una carpeta permitiendo más claridad a la hora del desarrollo.

## Qué harías para escalarlo o usarlo en producción.
    Primero realizaría el módulo de Android, ya que ahora mismo no muestra nada.
    Implementaría el resto de endpoints de la api permitiendo visualizar otros tipos de datos.
    Mejoraría la interfaz, dandole un estilo propio a la app.
    Localizaria los textos e intentaría plantearlo desde KMM para tener acceso en ambas tecnologías.
    SQLDelight para que siguiera funcionando la app con los datos cargados previamente si no tuviera conexión a internet.
    
