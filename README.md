# Alldownler

Atajo de iOS gratuito y de código abierto para descargar videos y GIF desde Instagram, X/Twitter, TikTok, YouTube, Reddit, Facebook y más de mil sitios, directo a la app Fotos del iPhone.

Sin suscripciones, sin cuentas y sin servidores: todo pasa en el teléfono.

## Cómo funciona

1. Compartís una publicación desde cualquier app y elegís **Alldownler**.
2. El atajo copia el enlace al portapapeles y abre [a-Shell](https://github.com/holzschu/a-shell), una terminal gratuita y de código abierto para iOS, con el enlace `ashell:sh ~/Documents/alldownler.sh`.
3. El script [`alldownler.sh`](alldownler.sh) lee el enlace con `pbpaste` y lo descarga con [yt-dlp](https://github.com/yt-dlp/yt-dlp). Al terminar vuelve solo a Atajos.
4. El atajo toma el archivo y lo guarda en Fotos, como video o como GIF.

## Instalación

### 1. a-Shell y el script (una sola vez)

1. Instalá **a-Shell** desde el App Store (la versión completa, no "a-Shell mini").
2. Abrila, pegá esta línea y tocá Intro:

   ```
   curl -L -o ~/Documents/alldownler.sh https://raw.githubusercontent.com/gabripinela/alldownler/main/alldownler.sh
   ```

yt-dlp se instala solo la primera vez que usás el atajo; esa primera descarga tarda un poco más.

### 2. El atajo

**Opción rápida:** abrí el enlace de iCloud y tocá "Agregar atajo".

> Enlace de iCloud: _pendiente_

**Opción manual:** creá un atajo llamado "Alldownler" con estas acciones, en este orden:

1. **Detalles del atajo** (botón ⓘ): activá "Mostrar en la hoja de compartir". En el bloque "Recibir … de Hoja de compartir", dejá **URL** y **Texto**, y en "Si no hay entrada" elegí **Obtener portapapeles**.
2. **Obtener direcciones URL de** *Entrada del atajo*.
3. **Copiar** *Direcciones URL* **al portapapeles**.
4. **Texto:** `sh ~/Documents/alldownler.sh`
5. **Codificar URL** *Texto*.
6. **Abrir** `ashell:` seguido de la variable *Texto codificado de URL* (sin espacios).
7. **Esperar a regresar.**
8. **Obtener archivo de la carpeta:** carpeta *En mi iPhone → a-Shell → descargas*, ruta `descarga.mp4`, con "Error si no se encuentra" activado. La primera vez iOS pide permiso para esa carpeta.
9. **Seleccionar del menú** "¿Cómo lo guardo?" con dos opciones:
   - **Video:** Guardar *Archivo* en Recientes.
   - **GIF:** Crear GIF a partir de *Archivo* y después Guardar *GIF* en Recientes.

Las variables *Archivo* tienen que apuntar a la acción 8 (en azul firme); si quedan apagadas, el atajo no guarda nada.

### Por qué está armado así

- **El enlace no viaja dentro de `ashell:`:** si el enlace del video va dentro del comando, Atajos lo detecta y lo abre en Safari en lugar de abrir a-Shell. Por eso pasa por el portapapeles.
- **Un script en vez de un comando largo:** por enlace, a-Shell ejecuta un solo comando y no encadena con `;` ni `&&`. El script tiene un comando por línea.
- **Nombre fijo `descarga.mp4`:** el atajo siempre busca el mismo archivo. Cada descarga borra la anterior; la copia que queda es la de Fotos.

### Qué hace el script

| Línea | Para qué sirve |
|---|---|
| `mkdir -p ~/Documents/descargas` | Crea la carpeta de descargas si no existe. |
| `rm -f .../descarga.mp4` | Borra la descarga anterior. |
| `pip install -q ... yt-dlp` | Instala yt-dlp si falta; si ya está, no hace nada. |
| `pbpaste > .../enlace.txt` | Guarda el enlace copiado en un archivo. |
| `yt-dlp ... -a .../enlace.txt` | Descarga en H.264 hasta 1080p, en MP4, que Fotos acepta sin problemas. |
| `open shortcuts://` | Vuelve a Atajos. |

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
