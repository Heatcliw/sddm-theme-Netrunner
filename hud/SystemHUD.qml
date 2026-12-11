import QtQuick 2.15
import QtQuick.Controls 2.15
Row {
    property var settings
    property string identity
    property string sessionName
    spacing:10
    Button {
        id:rebootButton
        visible:settings.flag("HudPowerMenu",true)&&sddm.canReboot
        text:"REBOOT"
        contentItem:Text{text:rebootButton.text;color:settings.accentColor;horizontalAlignment:Text.AlignHCenter;verticalAlignment:Text.AlignVCenter}
        background:Rectangle{implicitWidth:90;implicitHeight:32;color:settings.backgroundColor;border.color:rebootButton.activeFocus?settings.accentColor:settings.borderColor}
        onClicked:rebootDialog.open()
        Dialog{id:rebootDialog;title:"Reboot?";standardButtons:Dialog.Yes|Dialog.No;onAccepted:sddm.reboot()}
    }
    Button {
        id:offButton
        visible:settings.flag("HudPowerMenu",true)&&sddm.canPowerOff
        text:"OFF"
        contentItem:Text{text:offButton.text;color:settings.accentColor;horizontalAlignment:Text.AlignHCenter;verticalAlignment:Text.AlignVCenter}
        background:Rectangle{implicitWidth:90;implicitHeight:32;color:settings.backgroundColor;border.color:offButton.activeFocus?settings.accentColor:settings.borderColor}
        onClicked:offDialog.open()
        Dialog{id:offDialog;title:"Power off?";standardButtons:Dialog.Yes|Dialog.No;onAccepted:sddm.powerOff()}
    }
}