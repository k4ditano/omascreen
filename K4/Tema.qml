pragma Singleton

//  El tema, con los nombres que usa la API de K4.
//
//  En k4 esto llegaba por un puente desde la barra. Aquí no hay barra nuestra,
//  así que apunta directo a `Ui/Theme`, que es quien traduce la paleta de
//  Omarchy. Un solo sitio decide los colores; esto solo les pone el otro
//  nombre, que es el que esperan los componentes que vinieron con la API.

import QtQuick
import "../Ui"

QtObject {
    readonly property color fondo: Theme.islandBg
    readonly property color tinta: Theme.ink
    readonly property color apagado: Theme.muted
    readonly property color tenue: Theme.dim
    readonly property color superficie: Theme.surface
    readonly property color superficieAlta: Theme.surfaceHi
    readonly property color carril: Theme.track
    readonly property color verde: Theme.green
    readonly property color rojo: Theme.red
    readonly property color azul: Theme.blue
    readonly property color amarillo: Theme.yellow
    readonly property string fuente: Theme.uiFont
    readonly property string fuenteIconos: Theme.iconFont
    readonly property int altoPlegado: 34
    readonly property int altoMaximo: Theme.maxIslandHeight
}
