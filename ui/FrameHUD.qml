import QtQuick 2.15
Item {
    id:frame
    property var settings
    property string identity
    property string sessionName
    property string status
    readonly property int motion:settings.flag("AnimationEnabled",true)?settings.num("AnimationDuration",200,0,1000):0
    opacity:0
    Component.onCompleted:opacity=1
    Behavior on opacity{NumberAnimation{duration:frame.motion}}
    property string mono:settings.str("MonoFont","monospace")
    Rectangle{anchors.fill:parent;anchors.margins:24;color:"transparent";border.color:settings.borderColor}
    Repeater {
        model:4
        Item {
            x:index%2?frame.width-24:24
            y:index<2?24:frame.height-24
            Rectangle{x:index%2?-64:0;y:index<2?0:-3;width:64;height:3;color:settings.accentColor}
            Rectangle{x:index%2?-3:0;y:index<2?0:-64;width:3;height:64;color:settings.accentColor}
        }
    }
    Row {
        anchors.top:parent.top;anchors.left:parent.left;anchors.margins:48;spacing:12
        Rectangle{width:12;height:12;color:settings.accentColor;SequentialAnimation on opacity{running:frame.motion>0;loops:Animation.Infinite;NumberAnimation{to:0.35;duration:900}NumberAnimation{to:1;duration:900}}}
        Text{text:"NETRUNNER / LOCAL ACCESS TERMINAL";color:settings.accentColor;font.family:frame.mono;font.pixelSize:14}
    }
    Text{anchors.top:parent.top;anchors.right:parent.right;anchors.margins:48;text:"NR // 0.1.0";color:settings.textColor;font.family:frame.mono}
    Column {
        visible:frame.width>=1100
        anchors.left:parent.left;anchors.leftMargin:64;anchors.verticalCenter:parent.verticalCenter
        width:Math.min(230,(frame.width-680)/2-64);spacing:16
        Text{text:"// OPERATOR";color:settings.accentColor;font.family:frame.mono}
        Text{visible:settings.flag("HudIdentity",true);width:parent.width;elide:Text.ElideRight;text:frame.identity||"UNASSIGNED";color:settings.textColor;font.family:frame.mono;font.pixelSize:20}
        Rectangle{width:parent.width;height:1;color:settings.borderColor}
        Text{text:"// SESSION";color:settings.accentColor;font.family:frame.mono}
        Text{visible:settings.flag("HudSession",true);width:parent.width;elide:Text.ElideRight;text:frame.sessionName;color:settings.textColor;font.family:frame.mono}
        Text{text:"// AUTH CHANNEL";color:settings.accentColor;font.family:frame.mono}
        Text{text:"LOCAL / SDDM";color:settings.textColor;font.family:frame.mono}
        Row{spacing:4;Repeater{model:12;Rectangle{width:8;height:18;color:index%3===0?settings.accentColor:settings.borderColor}}}
    }
    Column {
        visible:frame.width>=1100
        anchors.right:parent.right;anchors.rightMargin:64;anchors.verticalCenter:parent.verticalCenter
        width:Math.min(230,(frame.width-680)/2-64);spacing:16
        property date now:new Date()
        Timer{interval:1000;running:true;repeat:true;onTriggered:parent.now=new Date()}
        Text{text:"// LOCAL TIME";color:settings.accentColor;font.family:frame.mono;visible:settings.flag("HudClock",true)}
        Text{text:Qt.formatTime(parent.now,"HH:mm");color:settings.textColor;font.pixelSize:36;font.family:frame.mono;visible:settings.flag("HudClock",true)}
        Text{text:Qt.formatDate(parent.now,"yyyy-MM-dd");color:settings.textColor;font.family:frame.mono;visible:settings.flag("HudClock",true)}
        Rectangle{width:parent.width;height:1;color:settings.borderColor}
        Text{text:"// PROTOCOL";color:settings.accentColor;font.family:frame.mono}
        Text{width:parent.width;wrapMode:Text.Wrap;text:frame.status;color:settings.textColor;font.family:frame.mono}
        Text{text:"KEYBOARD INTERFACE";color:settings.accentColor;font.family:frame.mono;font.pixelSize:12}
    }
    Text{anchors.bottom:parent.bottom;anchors.left:parent.left;anchors.margins:48;text:"LOCAL NODE  /  侵入プロトコル";color:settings.borderColor;font.family:frame.mono;font.pixelSize:13}
}