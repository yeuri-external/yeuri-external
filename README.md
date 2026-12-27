# YEURI EXTERNAL 1.0 — Proyecto iOS

Proyecto SwiftUI básico con interfaz negro/morado, selector Free Fire / Free Fire MAX, importación de archivos y pantalla de ajustes.

## Compilación con GitHub Actions
1. Sube el contenido de este ZIP al repositorio conservando las carpetas.
2. En GitHub abre **Actions**.
3. Selecciona **Build Yeuri External iOS** y pulsa **Run workflow** (o haz un commit para dispararlo).
4. Cuando termine, abre la ejecución y descarga el artefacto `YeuriExternal1-app-build`.

## Importante
El artefacto `.app` generado sin firma es solo un resultado de compilación; no se instala directamente en el iPhone. Para crear una IPA instalable hace falta firmar con certificado y perfil de aprovisionamiento adecuados.

Esta versión es una base de interfaz y organización de archivos. No incluye inyección, trampas, modificación de memoria del juego ni evasión de anti-cheat.
