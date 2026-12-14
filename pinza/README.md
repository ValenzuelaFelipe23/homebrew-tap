<p align="center">
  <img src="banner.png" alt="Pinza: la vista previa de una captura saliendo del notch del Mac" width="100%">
</p>

<p align="center">
  <a href="https://github.com/ValenzuelaFelipe23/homebrew-tap/releases"><img src="https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fraw.githubusercontent.com%2FValenzuelaFelipe23%2Fhomebrew-tap%2Fmain%2Fversions%2Fpinza.json&query=%24.version&label=versi%C3%B3n&color=7c5cf0" alt="Versión"></a>
  <img src="https://img.shields.io/badge/macOS-14%2B-black?logo=apple" alt="macOS 14 o superior">
  <img src="https://img.shields.io/badge/Apple%20Silicon%20%2B%20Intel-universal-3b82f6" alt="Universal">
</p>

<h3 align="center">Tu portapapeles y tus capturas, en el notch del Mac.</h3>

<p align="center">
  Cada captura de pantalla aparece de inmediato junto al notch, en una vista inspirada en el Dynamic Island del iPhone.<br>
  Arrástrala a cualquier app y accede a todo lo que has copiado sin salir de lo que estás haciendo.
</p>

<p align="center"><a href="../README.md">← Todas las apps</a></p>

---

## Instalar

```bash
brew install --cask valenzuelafelipe23/tap/pinza
```

## Qué hace

| | |
|---|---|
| **Capturas al instante** | Cada captura (⌘⇧3, ⌘⇧4, ⌘⇧5) aparece en el notch con su vista previa. Arrástrala directo a Slack, Mail, Finder o cualquier app. |
| **Historial del portapapeles** | Texto, enlaces, imágenes y archivos. Pasa el mouse por el notch y ahí está todo, en tarjetas. |
| **Continuidad** | Lo que copias en tu iPhone o iPad también llega a Pinza, con un aviso de "Recibido". |
| **Fijar** | Guarda lo que usas siempre: los elementos fijados nunca se borran solos. |
| **Todo con el teclado** | Abre el historial con ⌃⌘V, muévete con las flechas y copia con Enter. |
| **Privado** | Todo queda en tu Mac: sin cuentas, sin internet, sin telemetría. Ignora las contraseñas de los gestores de claves. |

Funciona en Macs con y sin notch: en pantallas sin notch, la isla sale del centro de la barra de menús.

## Atajos

| Tecla | Acción |
|---|---|
| <kbd>⌃</kbd> <kbd>⌘</kbd> <kbd>V</kbd> | Abrir o cerrar el historial |
| <kbd>←</kbd> <kbd>→</kbd> | Elegir un elemento |
| <kbd>Enter</kbd> | Copiar el elemento elegido |
| <kbd>1</kbd> … <kbd>9</kbd> | Copiar directo uno de los primeros nueve |
| <kbd>P</kbd> | Fijar o soltar |
| <kbd>⌫</kbd> | Eliminar |
| <kbd>Esc</kbd> | Cerrar |

## Primeros pasos

1. Abre **Pinza**. Vive en la barra de menús, no en el Dock.
2. Saca una captura con <kbd>⌘</kbd> <kbd>⇧</kbd> <kbd>4</kbd>. La primera vez, macOS te pedirá permiso para que Pinza lea el Escritorio, que es donde se guardan las capturas.
3. Para que la captura aparezca sin esperar, desactiva la miniatura flotante de macOS en <kbd>⌘</kbd> <kbd>⇧</kbd> <kbd>5</kbd> → **Opciones** → **Mostrar miniatura flotante**.

Desde el ícono de la barra de menús puedes pausar la captura, elegir cuántos elementos guardar, borrar el historial automáticamente después de unos días y abrir Pinza al iniciar sesión.

## Actualizar y desinstalar

```bash
brew update && brew upgrade --cask pinza      # actualizar
brew uninstall --cask pinza                   # desinstalar
brew uninstall --zap --cask pinza             # desinstalar y borrar el historial
```

<p align="center"><sub>Requiere macOS 14 Sonoma o superior.</sub></p>
