//  Omascreen — grabar la pantalla y montarla, sin salir de la shell.
//
//  Este fichero es la costura, y hace muy poco a propósito: Omarchy pide un
//  `Item` con `open()`, `close()` y `opened`, y el editor —que viene de la
//  barra k4— pide una superficie donde dibujarse y que le digan cuándo. Aquí
//  solo se traduce lo uno a lo otro.
//
//  Lo que NO hace es tan importante como lo que hace. No decide nada del
//  montaje: eso vive en Estado/, que sigue vivo con el overlay cerrado porque
//  el manifiesto pide `keepLoaded`. Grabar dura minutos y casi siempre con esto
//  escondido; si el estado se fuera al cerrar, la grabación se iría con él.

import QtQuick
import Quickshell
import Quickshell.Wayland
import qs.Commons
import "Ui"
import "Estado"
import "Vistas"

Item {
    id: root

    //  Los inyecta la shell al cargar el plugin.
    property var shell: null
    property var manifest: null

    property bool opened: false

    //  El editor de k4, entero y sin tocar.
    CapturaPlugin { id: montaje }

    // ── lo que pide Omarchy ───────────────────────────────────────
    function open(payloadJson) {
        //  El payload permite abrir directo en un vídeo:
        //      omarchy-shell shell summon <id> '{"video":"/ruta/x.mp4"}'
        let p = null
        try { p = payloadJson ? JSON.parse(payloadJson) : null } catch (e) { }
        if (p && p.video)
            montaje.abrirVideo(String(p.video))
        else if (!montaje.open)
            montaje.abrir()
        root.opened = true
        Qt.callLater(function () { lienzo.forceActiveFocus() })
    }

    function close() {
        root.opened = false
    }

    function dismiss() {
        root.close()
        if (root.shell && typeof root.shell.hide === "function")
            root.shell.hide(root.manifest ? root.manifest.id : "")
    }

    //  Cerrar la vista del editor cierra el overlay: son la misma cosa para
    //  quien lo está usando.
    //
    //  Pero «la vista está cerrada» NO siempre quiere decir que la haya cerrado
    //  alguien. Abrir un vídeo la cierra un momento a propósito —el plan lo
    //  trae python y el editor no aparece hasta que llega— y también hay tres
    //  segundos de cuenta atrás antes de grabar en los que no se enseña nada.
    //  Cerrar el overlay ahí era cerrárselo en la cara al que acababa de
    //  abrirlo; pasó a la primera.
    readonly property bool ocupado: Editor.estado.length > 0
        || Captura.estado.length > 0 || Captura.grabando

    Connections {
        target: montaje
        function onOpenChanged() {
            if (!montaje.open && root.opened && !root.ocupado)
                root.dismiss()
        }
    }

    //  Y si estaba ocupado, se decide cuando deje de estarlo.
    onOcupadoChanged: {
        if (!ocupado && opened && !montaje.open)
            dismiss()
    }

    // ── la superficie ─────────────────────────────────────────────
    PanelWindow {
        id: panel
        visible: root.opened
        anchors { top: true; bottom: true; left: true; right: true }
        color: "transparent"

        WlrLayershell.namespace: "omascreen"
        WlrLayershell.layer: WlrLayer.Overlay
        //  Exclusivo porque aquí se escribe: rótulos, nombres de proyecto y
        //  la búsqueda de vídeos. Con foco «a demanda» habría que pinchar la
        //  superficie antes de que llegara una tecla.
        WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
        exclusionMode: ExclusionMode.Ignore

        //  El velo. Pulsarlo cierra, que es lo que uno intenta.
        Rectangle {
            anchors.fill: parent
            color: Qt.rgba(Color.background.r, Color.background.g,
                           Color.background.b, 0.55)
            MouseArea { anchors.fill: parent; onClicked: root.dismiss() }
        }

        FocusScope {
            id: lienzo
            anchors.centerIn: parent
            width: Math.min(montaje.islandWidth, panel.width - 40)
            height: Math.min(montaje.islandHeight, panel.height - 40)
            focus: root.opened

            Keys.onEscapePressed: function (ev) {
                montaje.close()
                ev.accepted = true
            }

            Rectangle {
                anchors.fill: parent
                radius: Style.cornerRadius > 0 ? Style.cornerRadius : 14
                color: Theme.islandBg
                border.width: 1
                border.color: Color.popups.border
                clip: true

                Loader {
                    anchors.fill: parent
                    sourceComponent: montaje.view
                    active: root.opened
                }
            }
        }
    }
}
