# YEURI EXTERNAL 1.0

Proyecto iOS SwiftUI con identidad visual negra y morada, preparado para compilarse desde GitHub Actions.

## Incluye
- Paneles separados para FF Normal y FF Max.
- Seis controles visuales por panel, con estado local guardado durante la sesión.
- Pantalla Account con versión, dispositivo, versión de iOS y estado de conexión claramente indicado.
- Pantalla de biblioteca para importar, organizar, compartir y eliminar documentos locales.
- Diseño y marca YEURI EXTERNAL.
- Workflow `.github/workflows/ios.yml` para compilar en macOS mediante GitHub Actions.

## Importante sobre las funciones
Los controles AIM DRAG, AIMBODY, AIM NECK, ANTENA y similares son únicamente elementos visuales de selección local. No aplican modificaciones al juego, no inyectan código, no alteran memoria y no evaden sistemas antitrampas. La pantalla Account tampoco inventa una verificación de servidor: indica que no hay backend conectado. El sistema de keys de Fuego External no se copia ni se incluye.

## Cómo compilar desde iPhone usando GitHub
1. Crea o abre tu repositorio de GitHub.
2. Sube el contenido de esta carpeta a la raíz del repositorio (deben quedar `YeuriExternal1.xcodeproj` y `.github` en la raíz).
3. Abre la pestaña **Actions** del repositorio.
4. Selecciona **Build YEURI EXTERNAL iOS** y pulsa **Run workflow**, o espera a que termine el flujo automático tras subir cambios.
5. En la ejecución completada, descarga el artefacto `YEURI-EXTERNAL-1.0-unsigned-ipa`.

## Sobre la IPA generada
El workflow actual genera una IPA **sin firma** para comprobar la compilación y empaquetado. Una IPA sin firma no se puede instalar directamente en un iPhone. Para instalarla se necesita firmar con un certificado y un perfil de aprovisionamiento válidos para esa app. No subas certificados privados ni contraseñas al repositorio; la firma debe configurarse mediante secretos protegidos de GitHub y un perfil compatible.

## Identificador
`com.yeuri.external.one`

## Estado
Proyecto inicial reconstruido a partir de las pantallas de referencia. No es el código fuente original de Fuego External y todavía debe compilarse y probarse en Xcode/GitHub Actions.
