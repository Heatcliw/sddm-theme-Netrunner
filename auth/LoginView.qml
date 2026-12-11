import QtQuick 2.15
import QtQuick.Controls 2.15
Column {
    id: view
    property var settings
    property bool busy: false
    property bool editingUser: !userModel.lastUser
    property alias username: user.text
    property alias sessionIndex: sessions.currentIndex
    property string sessionName: sessions.currentText
    signal submitted(string username,string password,int session)
    spacing: 14
    function activate() { if(editingUser || !user.text.length) user.forceActiveFocus(); else password.forceActiveFocus() }
    function clearPassword() { password.clear() }
    function submit() {
        if(busy || !user.text.length || sessions.currentIndex<0) return
        var secret=password.text
        password.clear()
        submitted(user.text,secret,sessions.currentIndex)
    }
    Text { color:settings.accentColor; font.family:settings.str("MonoFont","monospace"); font.pixelSize:12; text: "01 // IDENTITY VERIFICATION" }
    Text { visible:!view.editingUser; text:"OPERATOR / "+view.username; color:settings.textColor; font.pixelSize:22; font.family:settings.str("MonoFont","monospace") }
    TextField {
        id:user
        visible:view.editingUser
        width:view.width
        text:userModel.lastUser || ""
        placeholderText:"OPERATOR ID"
        color:settings.textColor
        placeholderTextColor:settings.borderColor
        font.family:settings.str("MonoFont","monospace")
        enabled:!view.busy
        background:Rectangle{color:settings.backgroundColor;border.color:user.activeFocus?settings.accentColor:settings.borderColor}
        onAccepted:{if(text.length){view.editingUser=false;password.forceActiveFocus()}}
    }
    Rectangle {
        width:view.width;height:62;color:settings.backgroundColor
        border.color:password.activeFocus?settings.accentColor:settings.borderColor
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
            enabled:!view.busy
            background:Item{}
            onAccepted:view.submit()
            Keys.onPressed:function(event){if(event.key===Qt.Key_F2){view.editingUser=true;user.forceActiveFocus();event.accepted=true}}
        }
    }
    ComboBox {
        id:sessions
        width:view.width
        model:sessionModel;textRole:"name"
        currentIndex:sessionModel.lastIndex>=0?sessionModel.lastIndex:0
        enabled:!view.busy
        contentItem:Text{text:"SESSION / "+sessions.currentText;color:settings.textColor;verticalAlignment:Text.AlignVCenter;leftPadding:12;font.family:settings.str("MonoFont","monospace")}
        background:Rectangle{implicitHeight:38;color:settings.backgroundColor;border.color:sessions.activeFocus?settings.accentColor:settings.borderColor}
    }
    Button {
        id:submitButton
        width:view.width
        text:view.busy?"VERIFYING...":"EXECUTE AUTHENTICATION  >"
        enabled:!view.busy
        contentItem:Text{text:submitButton.text;color:settings.backgroundColor;horizontalAlignment:Text.AlignHCenter;verticalAlignment:Text.AlignVCenter;font.bold:true;font.family:settings.str("MonoFont","monospace")}
        background:Rectangle{implicitHeight:44;color:settings.accentColor;opacity:submitButton.enabled?1:0.5;border.color:settings.textColor;border.width:submitButton.activeFocus?2:0}
        onClicked:view.submit()
    }
    Text{text:"ENTER // AUTHENTICATE     F2 // CHANGE OPERATOR";color:settings.textColor;font.pixelSize:12;font.family:settings.str("MonoFont","monospace")}
}