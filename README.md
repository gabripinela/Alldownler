# Alldownler

Atajo de iOS gratuito y de código abierto para descargar videos y GIF desde Instagram, X/Twitter, TikTok, YouTube, Reddit, Facebook y más de mil sitios, directo a la app Fotos del iPhone.

Sin suscripciones, sin cuentas y sin servidores: todo pasa en el teléfono.

## Cómo funciona

1. Compartís un enlace desde cualquier app.
2. El atajo le pasa el enlace a [a-Shell](https://github.com/holzschu/a-shell), una terminal gratuita y de código abierto para iOS.
3. a-Shell lo descarga con [yt-dlp](https://github.com/yt-dlp/yt-dlp).
4. El atajo guarda el resultado en Fotos, como video o como GIF.

## Instalación

### 1. Herramientas (una sola vez)

1. Instalá **a-Shell** desde el App Store (la versión completa, no "a-Shell mini").
2. Listo. La primera vez que uses el atajo, instala yt-dlp solo; esa primera descarga tarda un poco más.

   Si preferís instalarlo antes, abrí a-Shell y escribí `pip install yt-dlp`.

### 2. El atajo

**Opción rápida:** abrí el enlace de iCloud y tocá "Agregar atajo".

> Enlace de iCloud: _pendiente_

**Opción manual:** creá un atajo nuevo llamado "Alldownler" con estas acciones en orden:

1. **Detalles del atajo:** activá "Mostrar en la hoja para compartir" y elegí que reciba URL y texto.
2. **Obtener URL de la entrada**, a partir de "Entrada del atajo".
3. **Ejecutar comando** (acción de a-Shell), con "Abrir a-Shell" activado. Pegá el contenido de [`comando.txt`](comando.txt) y reemplazá `URL` por la variable de la acción 2.
4. **Esperar a volver.**
5. **Obtener archivo de la carpeta:** carpeta `a-Shell/descargas`, archivo `descarga.mp4`. La primera vez iOS pide permiso para acceder a esa carpeta.
6. **Elegir del menú** con dos opciones:
   - **Video:** "Guardar en el álbum de fotos".
   - **GIF:** "Crear GIF" y después "Guardar en el álbum de fotos".

#### Qué hace el comando

| Parte | Para qué sirve |
|---|---|
| `mkdir -p ~/Documents/descargas && cd ...` | Usa una carpeta propia dentro de a-Shell. |
| `rm -f *` | Borra la descarga anterior para no mezclar archivos. |
| `pip install -q yt-dlp` | Instala yt-dlp si falta; si ya está, no hace nada. |
| `--no-playlist` | Baja solo el video del enlace, no la lista entera. |
| `-S "vcodec:h264,res:1080,acodec:m4a"` | Prefiere H.264 hasta 1080p, que Fotos acepta sin problemas. |
| `--merge-output-format mp4` | Une video y audio en un MP4. |
| `-o "descarga.%(ext)s"` | Le pone siempre el mismo nombre al archivo, para que el atajo lo encuentre. |
| `open shortcuts://` | Vuelve a Atajos cuando termina. |

### GIF directos

Si el enlace ya termina en `.gif`, no hace falta a-Shell: alcanza con "Obtener contenido de URL" y "Guardar en el álbum de fotos".

## Uso

En cualquier app: **Compartir → Alldownler → Video o GIF**. El archivo queda en Fotos.

## Si algo deja de funcionar

- Los sitios cambian seguido y yt-dlp se actualiza rápido. Abrí a-Shell y escribí:

  ```
  pip install -U yt-dlp
  ```

- Algunas cuentas privadas o historias piden haber iniciado sesión. Por ahora el atajo no lo resuelve.
- Si una acción no aparece con el mismo nombre, puede cambiar según la versión de iOS. Abrí un *issue* con el mensaje de error.

## Uso responsable

Descargá contenido propio, contenido que tengas permiso para guardar o para uso personal. Respetá los términos de cada plataforma y los derechos de autor.

## Licencia

Creado por [gabripinela](https://github.com/gabripinela).

[MIT](LICENSE): es gratis y cualquiera puede usarlo, copiarlo, cambiarlo y compartirlo, siempre que mantenga el aviso de autoría. yt-dlp y a-Shell tienen sus propias licencias de código abierto.
