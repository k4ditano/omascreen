//  Banco de pruebas: ejecuta el plugin fuera de Omarchy.
//
//      dev/probar.sh                       # el menú de captura
//      OMA_VIDEO=/ruta/x.mp4 dev/probar.sh # directo al editor
//
//  Omarchy carga el plugin con un Loader y le inyecta `shell` y `manifest`;
//  aquí se hace lo mismo. Tiene que ser un Loader DENTRO de ShellRoot y no un
//  `createObject`: una ventana creada sin padre no la registra Quickshell y la
//  superficie no llega a aparecer —sin ningún error—.
import QtQuick
import Quickshell

ShellRoot {
    Loader {
        id: cargador
        source: Qt.resolvedUrl("Overlay.qml")
        onLoaded: {
            item.manifest = ({ id: "k4ditano.omascreen" })
            const v = Quickshell.env("OMA_VIDEO") || ""
            item.open(v.length > 0 ? JSON.stringify({ video: v }) : "")
        }
        onStatusChanged: if (status === Loader.Error) console.log("OMA: no carga")
    }
}
