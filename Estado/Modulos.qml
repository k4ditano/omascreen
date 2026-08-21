pragma Singleton

//  En k4 esto apartaba el editor a una píldora de la barra para seguir
//  trabajando sin cerrarlo. Omarchy no tiene ese sitio —un overlay se muestra
//  o no se muestra— así que aquí no hay nada que minimizar: cerrar el overlay
//  ya lo deja tal cual, y volver a invocarlo lo devuelve donde estaba.
//
//  Se queda el shim, y no se borran las llamadas, porque el día que exista un
//  sitio donde apartarlo esto es lo único que hay que rellenar.

import QtQuick

QtObject {
    //  La señal existe aunque nadie la emita todavía: el editor la escucha
    //  para volver a asomarse cuando lo restauras. Un `Connections` con un
    //  handler que no casa con ninguna señal NO da error —solo un aviso que se
    //  pierde entre otros— y deja media vista muerta sin decir por qué.
    signal restaurado(string id)

    function minimizar(id, titulo, sub, glifo) {}
    function quitar(id) {}
}
