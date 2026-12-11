import QtQuick 2.15
import QtQuick.Controls 2.15
Column {
    id: view
    property var settings
    property bool busy: false
    readonly property string username: settings.str("AuthUser","").trim()
    property alias sessionIndex: sessions.currentIndex
    property string sessionName: sessions.currentText
    signal submitted(string username,string password,int session)
    spacing: 14
    function activate() { if (visible && !busy) password.forceActiveFocus() }
    onVisibleChanged: if (visible) Qt.callLater(function(){view.activate()})
    onBusyChanged: if (!busy && visible) Qt.callLater(function(){view.activate()})
    readonly property bool canSubmit: !busy && username.length > 0 && sessions.currentIndex >= 0
    function clearPassword() { password.clear() }
    function submit() {
        if(!canSubmit) return
        var secret=password.text
        password.clear()
        submitted(username,secret,sessions.currentIndex)
    }
    Text { color:settings.accentColor; font.family:settings.str("MonoFont","monospace"); font.pixelSize:12; text: "01 // IDENTITY VERIFICATION" }
    Text { text:view.username.length ? "OPERATOR / "+view.username : "CONFIG ERROR // SET AuthUser"; color:settings.textColor; font.pixelSize:22 }
    Rectangle {
        width:view.width;height:62;color:settings.backgroundColor
        border.color:password.activeFocus?settings.accentColor:settings.borderColor
        Behavior on border.color{ColorAnimation{duration:settings.flag("AnimationEnabled",true)?settings.num("AnimationDuration",200,0,1000):0}}
        Rectangle{width:4;height:parent.height;color:settings.accentColor}
        TextField {
            id:password
            anchors.fill:parent;anchors.leftMargin:18;anchors.rightMargin:12
            placeholderText:"ACCESS KEY"
            placeholderTextColor:settings.borderColor
            color:settings.textColor
            selectionColor:settings.accentColor
            selectedTextColor:settings.backgroundColor
            font.family:settings.str("MonoFont","monospace");font.pixelSize:23
            echoMode:TextInput.Password
            enabled:!view.busy && view.username.length>0
            background:Item{}
            onAccepted:view.submit()
        }
    }
    Row {
        visible: settings.flag("HudKeyboard",true)
        spacing: 16
        Text {
            color: settings.accentColor
            font.family: settings.str("MonoFont","monospace")
            font.pixelSize: 13
            text: {
                var layouts = keyboard.layouts
                var index = keyboard.currentLayout
                if (!layouts || index < 0 || index >= layouts.length) return "LAYOUT // UNKNOWN"
                return "LAYOUT // " + String(layouts[index].shortName || layouts[index].longName || "?").toUpperCase()
            }
        }
        Text {
            visible: keyboard.capsLock === true
            color: settings.accentColor
            font.bold: true
            font.pixelSize: 13
            text: "CAPS LOCK // ON"
        }
    }
    ComboBox {
        id:sessions
        width:view.width
        model:sessionModel;textRole:"name"
        currentIndex:sessionModel.lastIndex>=0 && sessionModel.lastIndex<count?sessionModel.lastIndex:(count>0?0:-1)
        enabled:!view.busy
        contentItem:Text{text:"SESSION / "+sessions.currentText;color:settings.textColor;verticalAlignment:Text.AlignVCenter;leftPadding:12;font.family:settings.str("MonoFont","monospace")}
        background:Rectangle{implicitHeight:38;color:settings.backgroundColor;border.color:sessions.activeFocus?settings.accentColor:settings.borderColor}
    }
    Button {
        id:submitButton
        width:view.width
        text:view.busy?"VERIFYING...":"EXECUTE AUTHENTICATION  >"
        enabled:view.canSubmit
        contentItem:Text{text:submitButton.text;color:settings.backgroundColor;horizontalAlignment:Text.AlignHCenter;verticalAlignment:Text.AlignVCenter;font.bold:true;font.family:settings.str("MonoFont","monospace")}
        background:Rectangle{implicitHeight:44;color:settings.accentColor;opacity:submitButton.enabled?1:0.5;border.color:settings.textColor;border.width:submitButton.activeFocus?2:0}
        onClicked:view.submit()
    }
    Text{text:"ENTER // AUTHENTICATE";color:settings.textColor;font.pixelSize:12;font.family:settings.str("MonoFont","monospace")}
}