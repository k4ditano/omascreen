//  La etiqueta de toda la interfaz.
//
//  `textFormat: Text.PlainText` NO es una preferencia de estilo: es lo que
//  impide que el texto se ejecute.
//
//  Un `Text` de QML usa `AutoText`, que husmea la cadena y, si le parece
//  marcado, la INTERPRETA. Y por aquí pasa texto que escribe cualquiera: el
//  nombre de un fichero, el título de un proyecto, un rótulo, lo que devuelva
//  la transcripción. Un fichero llamado `<img src="http://…">.mp4` no se leería
//  como un nombre: QML montaría la imagen y saldría a pedirla.
//
//  Medido, no supuesto: con `AutoText`, `<img src="x.png" width=400 height=60>`
//  mide 475×60 —la caja de la imagen— y en `PlainText` mide 440×19, que es el
//  texto tal cual. Nadie en este plugin quiere texto rico, así que se apaga en
//  la raíz y no sitio por sitio: lo que se olvida no es lo que se escribe, es
//  lo que se añade después.

import QtQuick

Text {
    color: Theme.ink
    font.family: Theme.uiFont
    font.pixelSize: 12
    textFormat: Text.PlainText
}
