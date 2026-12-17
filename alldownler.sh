# Alldownler: descarga el enlace copiado en el portapapeles con yt-dlp.
# Lo ejecuta a-Shell; un comando por línea, porque a-Shell no siempre encadena con ; o &&.
mkdir -p ~/Documents/descargas
rm -f ~/Documents/descargas/descarga.mp4
pip install -q --disable-pip-version-check yt-dlp
pbpaste > ~/Documents/descargas/enlace.txt
yt-dlp --no-playlist -S vcodec:h264,res:1080,acodec:m4a --merge-output-format mp4 -P ~/Documents/descargas -o "descarga.%(ext)s" -a ~/Documents/descargas/enlace.txt
open shortcuts://
