import QtQuick 2.15
import "config"
import "core"

Rectangle {
    id: root

    width: 1920
    height: 1080

    color: "#0D080A"

    property color accentColor: "#FF304F"
    property color textColor: "#D9D9D9"
    property color borderColor: "#702030"

    Column {
        anchors.centerIn: parent
        spacing: 16

        Text {
            anchors.horizontalCenter: parent.horizontalCenter

            text: "NETRUNNER"
            color: root.accentColor

            font.pixelSize: 64
            font.bold: true
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter

            text: "侵入プロトコル"
            color: root.textColor

            font.pixelSize: 24
        }

        Rectangle {
            width: parent.width
            height: 1
            color: root.borderColor
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter

            text: "SYSTEM INITIALIZED_"
            color: root.accentColor

            font.family: "monospace"
            font.pixelSize: 16
        }
    }
}
