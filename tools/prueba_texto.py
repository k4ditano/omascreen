#!/usr/bin/env python3
"""Que ningún texto de la interfaz pueda ejecutarse.

Un `Text` de QML usa `AutoText` de fábrica: husmea la cadena y, si le parece
marcado, la INTERPRETA. Por la interfaz de esto pasan nombres de fichero,
títulos de proyecto, rótulos y transcripciones — cadenas que escribe cualquiera.
Un fichero llamado `<img src="http://…">.mp4` no se leería como un nombre: QML
montaría la imagen y saldría a la red a por ella.

Medido: `<img src="x.png" width=400 height=60>` mide 475x60 con AutoText —la
caja de la imagen— y 440x19 con PlainText, que es el texto tal cual.

Esta prueba falla si aparece un sumidero de texto sin `textFormat`. Existe
porque el arreglo es de una línea y el olvido no avisa: nada se rompe, solo deja
de ser literal.
"""

import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CARPETAS = ["Ui", "Vistas", "Estado", "K4"]

#  Los tipos que heredan de Text y por tanto husmean el marcado. `TextInput`
#  no: siempre es plano. `TextEdit` tiene su propio defecto y aquí no se usa.
ABRE = re.compile(r'(?<![A-Za-z_])(Text|TextEdit)\s*\{')


def bloque(texto, i):
    """El cuerpo del bloque que abre en `i`, contando llaves."""
    hondo, j = 0, i
    while j < len(texto):
        if texto[j] == "{":
            hondo += 1
        elif texto[j] == "}":
            hondo -= 1
            if hondo == 0:
                return texto[i:j]
        j += 1
    return texto[i:]


def main():
    fallos = []
    mirados = 0
    for carpeta in CARPETAS:
        d = os.path.join(RAIZ, carpeta)
        if not os.path.isdir(d):
            continue
        for nombre in sorted(os.listdir(d)):
            if not nombre.endswith(".qml"):
                continue
            ruta = os.path.join(d, nombre)
            texto = open(ruta, encoding="utf-8").read()
            #  Sin comentarios: un `Text {` citado en una explicación no cuenta.
            limpio = re.sub(r'//[^\n]*', '', texto)
            for m in ABRE.finditer(limpio):
                mirados += 1
                if "textFormat" not in bloque(limpio, m.end() - 1):
                    linea = limpio[:m.start()].count("\n") + 1
                    fallos.append("%s/%s:%d" % (carpeta, nombre, linea))

    if fallos:
        print("%d sumideros de texto sin `textFormat`:\n" % len(fallos))
        for f in fallos:
            print("  " + f)
        print("\nPonles `textFormat: Text.PlainText`.")
        return 1
    print("%d sumideros de texto revisados, todos literales." % mirados)
    return 0


if __name__ == "__main__":
    sys.exit(main())
