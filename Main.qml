import QtQuick 2.15
import "config"
import "core"

Rectangle {
    id: root

    width: 1920
    height: 1080

    focus: true

    // Configuration

    color: settings.backgroundColor

    readonly property color accentColor:
        settings.accentColor

    readonly property color textColor:
        settings.textColor

    readonly property color borderColor:
        settings.borderColor

    ConfigManager {
        id: settings
        source: config
    }

    // State Manager

    StateManager {
        id: stateManager

        onTransitioned: function(from, to) {
            console.log("[STATE]", from, "->", to);
        }

        onTransitionRejected: function(from, to) {
            console.warn(
                "[STATE] Invalid transition:",
                from, "->", to
            );
        }
    }

    // Initialization

    Component.onCompleted: {
        stateManager.transition(StateManager.Standby);
        root.forceActiveFocus();
    }

    // Temporary keyboard controller

    Keys.onReturnPressed: {
        switch (stateManager.currentState) {
        case StateManager.Standby:
            stateManager.transition(
                settings.breachEnabled
                    ? StateManager.Breach
                    : StateManager.Authentication
            );
            break;

        case StateManager.Breach:
            stateManager.transition(
                StateManager.Authentication
            );
            break;
        }
    }

    Keys.onEscapePressed: {
        switch (stateManager.currentState) {
        case StateManager.Breach:
        case StateManager.Authentication:
        case StateManager.Recovery:
            stateManager.transition(
                StateManager.Standby
            );
            break;
        }
    }

    // Interface

    Column {
        anchors.centerIn: parent
        spacing: 16

        Text {
            anchors.horizontalCenter:
                parent.horizontalCenter

            text: "NETRUNNER"
            color: root.accentColor

            font.pixelSize: 64
            font.bold: true
        }

        Text {
            anchors.horizontalCenter:
                parent.horizontalCenter

            text: "侵入プロトコル"
            color: root.textColor

            font.pixelSize: 24
        }

        Rectangle {
            width: 400
            height: 1

            color: root.borderColor
        }

        Text {
            anchors.horizontalCenter:
                parent.horizontalCenter

            color: root.accentColor

            font.family: "monospace"
            font.pixelSize: 16

            text: {
                switch (stateManager.currentState) {
                case StateManager.Booting:
                    return "SYSTEM INITIALIZING_";

                case StateManager.Standby:
                    return "AWAITING INPUT_";

                case StateManager.Breach:
                    return "BREACH PROTOCOL ACTIVE_";

                case StateManager.Authentication:
                    return "AUTHENTICATION REQUIRED_";

                case StateManager.Verifying:
                    return "VERIFYING IDENTITY_";

                case StateManager.Recovery:
                    return "RECOVERY MODE_";

                case StateManager.SessionStart:
                    return "ACCESS GRANTED_";

                default:
                    return "UNKNOWN STATE_";
                }
            }
        }
    }
}
