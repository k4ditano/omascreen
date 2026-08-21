pragma Singleton

//  Dónde está todo, contado desde el propio plugin.
//
//  El editor venía de una shell donde `Quickshell.shellPath()` apuntaba a la
//  raíz del proyecto. Aquí la shell es Omarchy, así que eso apuntaría a SU
//  carpeta y los guiones no aparecerían. La raíz se deduce de dónde está este
//  fichero, que es lo único que un plugin sabe de sí mismo con certeza.

import QtQuick
import Quickshell

QtObject {
    id: rutas

    //  Este fichero vive en <plugin>/Estado/, así que la raíz es su padre.
    readonly property string raiz: {
        const u = String(Qt.resolvedUrl(".")).replace(/\/+$/, "")
        return u.substring(0, u.lastIndexOf("/")).replace(/^file:\/\//, "")
    }

    function guion(nombre) { return raiz + "/tools/" + nombre }

    readonly property string hogar: Quickshell.env("HOME") || ""

    //  El estado del usuario, donde lo espera Omarchy: junto al del resto de
    //  la shell y no en una carpeta suelta con el nombre del plugin.
    readonly property string estado: hogar + "/.local/state/omarchy/omascreen"
}
