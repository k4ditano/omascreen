pragma Singleton
//  Copia mínima de la paleta de Omarchy, SOLO para poder ejecutar el plugin
//  fuera de Omarchy. Los nombres y la forma son los de verdad; los valores son
//  los del tema por defecto. En Omarchy manda el suyo y este fichero no existe.
import QtQuick
QtObject {
    property color foreground: "#cacccc"
    property color background: "#101315"
    property color accent: "#7aa2f7"
    property color urgent: "#a55555"
    property color muted: "#707880"
    readonly property QtObject popups: QtObject {
        property color background: "#16191c"
        property color text: "#cacccc"
        property color border: "#2a2f35"
    }
    readonly property QtObject menu: QtObject {
        property color background: "#16191c"
        property color text: "#cacccc"
        property color border: "#2a2f35"
        property color scrim: "#88101315"
    }
}
