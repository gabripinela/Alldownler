# Alldownler

Atajo de iOS gratuito y de código abierto para descargar videos y GIF desde Instagram, X/Twitter, TikTok, YouTube, Reddit, Facebook y más de mil sitios, directo a la app Fotos del iPhone.

**Instalación rápida:** instalá [a-Shell](https://apps.apple.com/app/a-shell/id1473805438), pegá en a-Shell las dos líneas de la [instalación](#1-a-shell-y-el-script-una-sola-vez) y agregá el atajo desde **[este enlace](https://www.icloud.com/shortcuts/1715a04df90840a38be9201bee7ae776)**.

Sin suscripciones, sin cuentas y sin servidores: todo pasa en el teléfono.

## Cómo funciona

1. Compartís una publicación desde cualquier app y elegís **Alldownler**.
2. El atajo le pasa el enlace a [a-Shell](https://github.com/holzschu/a-shell), una terminal gratuita y de código abierto para iOS, con su acción **Ejecutar comando**, que corre **en segundo plano**: no cambia de app.
3. El script [`alldownler.sh`](alldownler.sh) descarga el video con [yt-dlp](https://github.com/yt-dlp/yt-dlp).
4. El atajo toma el archivo y lo guarda en Fotos, como video o como GIF. Todo sin salir de la app en la que estabas.

## Instalación

### 1. a-Shell y el script (una sola vez)

1. Instalá **a-Shell** desde el App Store (la versión completa, no "a-Shell mini").
2. Abrila, pegá esta línea y tocá Intro:

   ```
   curl -L -o ~/Documents/alldownler.sh https://raw.githubusercontent.com/gabripinela/alldownler/main/alldownler.sh
   ```

3. Instalá yt-dlp: escribí `pip install yt-dlp` y tocá Intro.

### 2. El atajo

**Opción rápida:** abrí el enlace de iCloud y tocá "Agregar atajo".

> **[Instalar Alldownler](https://www.icloud.com/shortcuts/1715a04df90840a38be9201bee7ae776)**

Si al usarlo iOS pide permisos (acceder a la carpeta de a-Shell, guardar en Fotos), aceptalos.

**Opción manual:** creá un atajo llamado "Alldownler" con estas acciones, en este orden:

1. **Detalles del atajo** (botón ⓘ): activá "Mostrar en la hoja de compartir". En el bloque "Recibir … de Hoja de compartir", dejá **URL** y **Texto**, y en "Si no hay entrada" elegí **Obtener portapapeles**.
2. **Obtener direcciones URL de** *Entrada del atajo*.
3. **Texto:** `sh ~/Documents/alldownler.sh "` + la variable *Direcciones URL* + `"` (la variable entre comillas, sin espacios).
4. **Ejecutar comando** (acción de a-Shell) con *Texto*:
   - "¿Abrir la app para ejecutar los comandos?": la opción que **no** abre la app.
   - "Continuar en caso de error": desactivado.
   - "Mostrar al ejecutar": desactivado.
5. **Obtener archivo de la carpeta:** carpeta *En mi iPhone → a-Shell → descargas*, ruta `descarga.mp4`, con "Error si no se encuentra" activado. La primera vez iOS pide permiso para esa carpeta.
6. **Seleccionar del menú** "¿Cómo lo guardo?" con dos opciones:
   - **Video:** Guardar *Archivo* en Recientes.
   - **GIF:** Crear GIF a partir de *Archivo* y después Guardar *GIF* en Recientes.

Las variables *Archivo* tienen que apuntar a la acción 5 (en azul firme); si quedan apagadas, el atajo no guarda nada.

Si la acción **Ejecutar comando** no aparece en Atajos, abrí a-Shell una vez, cerrá Atajos del todo y volvé a buscarla como "Ejecutar" o "Execute". Si sigue sin aparecer, usá el modo alternativo de más abajo.

### Modo alternativo (con salto de app)

Para cuando la acción Ejecutar comando no está disponible. a-Shell se abre, descarga y vuelve sola a Atajos. Cambian las acciones 3 y 4:

- **Copiar** *Direcciones URL* **al portapapeles**.
- **Texto:** `sh ~/Documents/alldownler.sh` (sin enlace: el script lo lee del portapapeles).
- **Codificar URL** *Texto*.
- **Abrir** `ashell:` seguido de la variable *Texto codificado de URL* (sin espacios).
- **Esperar a regresar.**

Las acciones 5 y 6 quedan igual.

### Por qué está armado así

- **Segundo plano:** la acción Ejecutar comando corre yt-dlp sin abrir a-Shell. En ese modo a-Shell no puede leer el portapapeles, por eso el enlace llega como argumento del script.
- **Modo alternativo:** el enlace `ashell:` siempre abre la app. El enlace del video no puede ir dentro del comando, porque Atajos lo detecta y lo abre en Safari; por eso pasa por el portapapeles. Además, por enlace a-Shell ejecuta un solo comando y no encadena con `;` ni `&&`, por eso los pasos están en un script.
- **Nombre fijo `descarga.mp4`:** el atajo siempre busca el mismo archivo. Cada descarga borra la anterior; la copia que queda es la de Fotos.

### Qué hace el script

| Línea | Para qué sirve |
|---|---|
| `mkdir -p ~/Documents/descargas` | Crea la carpeta de descargas si no existe. |
| `rm -f .../descarga.mp4` | Borra la descarga anterior. |
| `pip install -q ... yt-dlp` | Instala yt-dlp si falta; si ya está, no hace nada. |
| `if [ -n "$1" ] ...` | Guarda el enlace recibido o, si no recibió ninguno, el del portapapeles. |
| `yt-dlp ... -a .../enlace.txt` | Descarga en H.264 hasta 1080p, en MP4, que Fotos acepta sin problemas. |
| `if [ -z "$1" ]; then open shortcuts://; fi` | Solo en el modo alternativo: vuelve a Atajos. |

## Uso

En cualquier app: **Compartir → Alldownler → Video o GIF**. El archivo queda en Fotos.

## Si algo deja de funcionar

- Los sitios cambian seguido y yt-dlp se actualiza rápido. En a-Shell escribí `pip install -U yt-dlp`.
- Para actualizar el script, repetí la línea `curl` de la instalación.
- Algunas cuentas privadas o historias piden haber iniciado sesión. Por ahora el atajo no lo resuelve.
- Si una acción no aparece con el mismo nombre, puede cambiar según la versión de iOS. Abrí un *issue* con una captura del error.

## Uso responsable

Descargá contenido propio, contenido que tengas permiso para guardar o para uso personal. Respetá los términos de cada plataforma y los derechos de autor.

## Licencia

Creado por [gabripinela](https://github.com/gabripinela).

[MIT](LICENSE): es gratis y cualquiera puede usarlo, copiarlo, cambiarlo y compartirlo, siempre que mantenga el aviso de autoría. yt-dlp y a-Shell tienen sus propias licencias de código abierto.
