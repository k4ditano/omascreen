pragma Singleton

//  El editor está escrito en español, que es el idioma en el que nació.
//
//  En vez de reescribir tres mil líneas, se traduce al vuelo: la clave de cada
//  texto ES el texto en español, así que un idioma es un JSON de español a lo
//  que toque. Lo que no esté traducido sale en español y no rompe nada, que es
//  mejor que salir vacío.
//
//  De fábrica va en inglés, que es lo que espera quien instala esto desde el
//  directorio de plugins. Con LANG en español no se traduce nada —ya lo está— y
//  hay ruso porque venía hecho.

import QtQuick
import Quickshell
import Quickshell.Io

QtObject {
    id: idioma

    readonly property string origen: "es"

    //  Del entorno, y si no dice nada, inglés: este plugin se publica fuera.
    readonly property string delSistema: {
        const l = Quickshell.env("LC_ALL") || Quickshell.env("LC_MESSAGES")
                || Quickshell.env("LANG") || ""
        return l.length > 0 ? l.split(".")[0].split("_")[0] : "en"
    }

    readonly property var idiomas: ["en", "ru"]

    readonly property string codigo: idiomas.indexOf(delSistema) >= 0
        ? delSistema : (delSistema === origen ? origen : "en")

    readonly property bool traduciendo: codigo !== origen

    property var tabla: ({})

    function t(texto) {
        if (!traduciendo || !texto)
            return texto
        const v = tabla[texto]
        return (v === undefined || v === "") ? texto : v
    }

    //  Con sustitución, para los textos que llevan un número dentro.
    function f(texto, a, b) {
        let s = t(texto)
        if (a !== undefined) s = String(s).replace("%1", a)
        if (b !== undefined) s = String(s).replace("%2", b)
        return s
    }

    property FileView _fichero: FileView {
        path: idioma.traduciendo
            ? Qt.resolvedUrl("textos-" + idioma.codigo + ".json").toString()
                .replace(/^file:\/\//, "")
            : ""
        //  A propósito bloqueante: si el diccionario llega tarde, la primera
        //  pantalla sale en español y luego cambia sola delante del usuario.
        blockLoading: true
        onLoaded: {
            try {
                const d = JSON.parse(text())
                delete d._meta
                idioma.tabla = d
            } catch (e) {
                idioma.tabla = ({})
            }
        }
        onLoadFailed: idioma.tabla = ({})
    }
}
