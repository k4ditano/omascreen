pragma Singleton

//  Los cuatro adornos que el selector de vídeos le pide al explorador.
//
//  En k4 esto era un explorador de ficheros entero. Aquí solo hacen falta las
//  funciones que pintan una fila —el icono, su color, dónde vive y cuánto
//  ocupa— así que viene solo eso: un plugin no debería arrastrar un servicio
//  completo por cinco llamadas.

import QtQuick
import Quickshell

QtObject {
    id: archivos

    //  Los vídeos y los proyectos son lo único que el selector enseña, así que
    //  la tabla es corta a propósito.
    readonly property var porExtension: ({
        mp4: 0xF022B, mkv: 0xF022B, mov: 0xF022B, webm: 0xF022B,
        avi: 0xF022B, m4v: 0xF022B, gif: 0xF021F,
        k4v: 0xF0386, json: 0xF0626
    })

    function glifo(r) {
        if (!r) return 0xF0214
        if (r.esCarpeta) return 0xF024B
        return porExtension[r.extension] || 0xF0214
    }

    function tono(r) {
        if (!r) return "#8e8e93"
        if (r.esCarpeta) return "#5ac8fa"
        const g = glifo(r)
        if (g === 0xF022B) return "#ff9f0a"      // vídeo
        if (g === 0xF021F) return "#bf5af2"      // imagen
        if (g === 0xF0386) return "#30d158"      // proyecto
        return "#8e8e93"
    }

    function tamaño(n) {
        if (n >= 1073741824) return (n / 1073741824).toFixed(1) + " GB"
        if (n >= 1048576) return (n / 1048576).toFixed(1) + " MB"
        if (n >= 1024) return Math.round(n / 1024) + " KB"
        return (n || 0) + " B"
    }

    function hace(cuando) {
        const s = Math.max(0, Date.now() / 1000 - cuando)
        if (s < 3600) return Math.max(1, Math.floor(s / 60)) + " min"
        const h = Math.floor(s / 3600)
        if (h < 24) return h + " h"
        return Math.floor(h / 24) + " d"
    }

    //  La carpeta, acortada con `~` como la escribiría uno.
    function dondeEsta(ruta) {
        const casa = Quickshell.env("HOME")
        let d = String(ruta || "")
        if (casa && d.indexOf(casa) === 0)
            d = "~" + d.substring(casa.length)
        return d
    }
}
