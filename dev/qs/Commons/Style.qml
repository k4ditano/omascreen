pragma Singleton
//  Lo mismo que Color.qml: la forma real de `Style`, con lo que usa el plugin.
import QtQuick
QtObject {
    property int cornerRadius: 12
    property int gapsOut: 5
    function space(px) { return px }
    readonly property QtObject font: QtObject {
        property string family: "Adwaita Sans"
        property int caption: 10
        property int bodySmall: 11
        property int body: 12
        property int subtitle: 13
        property int title: 14
        property int heading: 16
    }
    readonly property QtObject spacing: QtObject {
        property int md: 8
        property int panelPadding: 12
    }
}
