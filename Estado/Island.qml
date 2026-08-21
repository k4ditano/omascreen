pragma Singleton

//  La barra de k4 se apartaba sola para no salir en las capturas y avisaba de
//  cuándo había un diálogo del sistema abierto. Aquí la barra es de Omarchy y
//  no es nuestra, así que `escondida` solo la lee el propio editor —para no
//  taparse a sí mismo al hacer una foto— y lo demás son avisos que nadie
//  escucha todavía.

import QtQuick

QtObject {
    //  El overlay se aparta mientras se dispara una captura.
    property bool escondida: false
    //  Sin barra propia no hay ratón encima de ella que valga.
    readonly property bool hovered: false
    function abrirDialogo() {}
    function cerrarDialogo() {}
}
