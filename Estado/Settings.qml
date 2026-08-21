pragma Singleton

//  Lo que el usuario deja elegido, y solo eso.
//
//  El original de k4 tenía sesenta ajustes de toda la barra. Aquí quedan los
//  catorce que tocan a grabar y a editar: un plugin no tiene por qué guardar
//  las preferencias de nadie más. El fichero vive junto al estado de Omarchy y
//  no en una carpeta propia, que es donde uno espera encontrarlo.
//
//  Se escribe entero cada vez y no clave a clave: son catorce líneas, cabe de
//  sobra en una escritura, y así no hay dos versiones del fichero conviviendo.

import QtQuick
import Quickshell
import Quickshell.Io

QtObject {
    id: ajustes

    readonly property string carpeta: Rutas.estado
    readonly property string ruta: carpeta + "/ajustes.json"

    // ── la captura ────────────────────────────────────────────────
    property string capturaDestino: "ambos"      // fichero · portapapeles · ambos
    property bool capturaCursor: false           // ¿sale el puntero en la foto?

    // ── la grabación ──────────────────────────────────────────────
    property string grabarAudio: "ambos"         // ninguno · sistema · micro · ambos
    property string grabarMicro: "auto"
    property string grabarSalida: "auto"
    property string grabarCodec: "h264"          // h264 · hevc
    property int grabarFps: 60
    property bool grabarCamara: false
    property string camaraDispositivo: ""

    // ── el editor ─────────────────────────────────────────────────
    property bool zoomAuto: true                 // ¿propone momentos al grabar?
    property real zoomNivel: 2.5                 // cuánto amplía como máximo
    property string editorCodec: "h264"          // con qué se renderiza
    property bool editorSonoridad: false         // −14 LUFS, lo que espera YouTube

    readonly property var claves: [
        "capturaDestino", "capturaCursor",
        "grabarAudio", "grabarMicro", "grabarSalida", "grabarCodec",
        "grabarFps", "grabarCamara", "camaraDispositivo",
        "zoomAuto", "zoomNivel", "editorCodec", "editorSonoridad"
    ]

    property bool cargado: false

    function poner(id, valor) {
        if (claves.indexOf(id) < 0)
            return
        ajustes[id] = valor
        guardar()
    }

    function guardar() {
        //  Antes de cargar no se guarda: se escribirían los valores de fábrica
        //  encima de los del usuario mientras el fichero está de camino.
        if (!cargado)
            return
        const d = {}
        for (let i = 0; i < claves.length; ++i)
            d[claves[i]] = ajustes[claves[i]]
        vista.setText(JSON.stringify(d, null, 1))
    }

    function cargar() {
        const bruto = vista.text()
        if (bruto && bruto.length > 0) {
            try {
                const d = JSON.parse(bruto)
                for (let i = 0; i < claves.length; ++i)
                    if (d[claves[i]] !== undefined)
                        ajustes[claves[i]] = d[claves[i]]
            } catch (e) { }
        }
        cargado = true
    }

    property FileView vista: FileView { path: ajustes.ruta; blockLoading: true }

    //  La carpeta puede no existir la primera vez, y `FileView` no la crea.
    property Process _carpeta: Process {
        command: ["mkdir", "-p", ajustes.carpeta]
        running: true
        onExited: ajustes.cargar()
    }
}
