pragma Singleton

//  El tema, traducido al de Omarchy.
//
//  El editor viene de k4, que tiene su propia paleta. En vez de repintar tres
//  mil líneas de vistas, este fichero es el adaptador: los mismos nombres que
//  esperan las vistas, pero los valores salen de `Color` y `Style`, que es de
//  donde los saca el resto de la shell. Así el editor cambia de color cuando el
//  usuario cambia de tema de Omarchy, sin que ninguna vista se entere.
//
//  Los cinco de acento —verde, rojo, azul, naranja, amarillo— no están en la
//  paleta de Omarchy, que solo define fondo, texto, acento y urgente. Se
//  quedan fijos: son semáforos (satura / va justo / respira, grabando, la capa
//  elegida) y un tema que los reasignara los volvería indistinguibles, que es
//  justo lo que no puede pasar en un editor.

import QtQuick
import qs.Commons

QtObject {
    id: tema

    readonly property string uiFont: Style.font.family
    //  Omarchy usa una Nerd Font como fuente de la shell, así que los glifos
    //  salen con la misma que el texto y siguen al tema del usuario.
    readonly property string iconFont: Style.font.family

    readonly property color islandBg: Color.popups.background
    readonly property color ink: Color.popups.text
    readonly property color muted: Qt.rgba(ink.r, ink.g, ink.b, 0.60)
    readonly property color dim: Qt.rgba(ink.r, ink.g, ink.b, 0.32)

    //  Las tres superficies del editor, sacadas del fondo del tema: el panel,
    //  lo que se levanta sobre él y el canal de un deslizador.
    readonly property color surface: Qt.rgba(ink.r, ink.g, ink.b, 0.06)
    readonly property color surfaceHi: Qt.rgba(ink.r, ink.g, ink.b, 0.12)
    readonly property color track: Qt.rgba(ink.r, ink.g, ink.b, 0.18)

    //  El azul es el «esto está puesto» de toda la interfaz, así que ese sí
    //  sigue al acento del tema: es color de estado, no de semáforo.
    readonly property color blue: Color.accent
    readonly property color red: "#ff453a"
    readonly property color green: "#30d158"
    readonly property color orange: "#ff9f0a"
    readonly property color yellow: "#ffd60a"

    readonly property int maxIslandHeight: 880

    //  Los glifos que las vistas piden por nombre. Solo tres, que son los que
    //  usan de verdad; el resto de iconos van escritos donde se usan.
    //
    //  Con `String.fromCodePoint` y no con el carácter escrito: un glifo de
    //  Nerd Font pegado en el fuente se corrompe en cuanto alguien abre el
    //  fichero con otra codificación, y el fallo no se ve hasta que se mira la
    //  pantalla. El número no se estropea.
    readonly property var ico: ({
        play: String.fromCodePoint(0xF040A),
        pause: String.fromCodePoint(0xF03E4),
        close: String.fromCodePoint(0xF0156)
    })
}
