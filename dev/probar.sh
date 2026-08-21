#!/usr/bin/env bash
#  Ejecuta el plugin FUERA de Omarchy, para poder desarrollarlo en cualquier
#  sitio con Quickshell.
#
#  `qs/Commons` de al lado es una copia mínima de la paleta de Omarchy —los
#  mismos nombres, los valores del tema por defecto— solo para que
#  `import qs.Commons` resuelva. Dentro de Omarchy manda la suya y esto no se
#  usa. La raíz de la configuración tiene que ser la del plugin: Quickshell no
#  carga ficheros de fuera de ella.
#
#      dev/probar.sh            # en tu idioma
#      LANG=en_US.UTF-8 dev/probar.sh
set -e
raiz="$(cd "$(dirname "$0")/.." && pwd)"
cd "$raiz"
QML_IMPORT_PATH="$raiz/dev" exec quickshell -p dev-shell.qml "$@"
