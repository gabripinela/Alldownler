# Alldownler: descarga un video con yt-dlp dentro de a-Shell.
# Uso:
#   sh ~/Documents/alldownler.sh "ENLACE"   -> segundo plano (acción "Ejecutar comando"): usa el enlace recibido y no cambia de app.
#   sh ~/Documents/alldownler.sh            -> modo con salto (enlace ashell:): lee el enlace del portapapeles y vuelve a Atajos.
# Un comando por línea, porque a-Shell no siempre encadena con ; o &&.
mkdir -p ~/Documents/descargas
rm -f ~/Documents/descargas/descarga.mp4
pip install -q --disable-pip-version-check yt-dlp
if [ -n "$1" ]; then printf '%s\n' "$1" > ~/Documents/descargas/enlace.txt; else pbpaste > ~/Documents/descargas/enlace.txt; fi
yt-dlp --no-playlist -S vcodec:h264,res:1080,acodec:m4a --merge-output-format mp4 -P ~/Documents/descargas -o "descarga.%(ext)s" -a ~/Documents/descargas/enlace.txt
if [ -z "$1" ]; then open shortcuts://; fi
