import QtQuick 2.15
import QtQuick.Controls 2.15
Row{property var settings;property string identity;property string sessionName;spacing:12
 Text{visible:settings.flag("HudIdentity",true);text:identity;color:settings.textColor}
 Text{visible:settings.flag("HudSession",true);text:sessionName;color:settings.textColor}
 Button{visible:settings.flag("HudPowerMenu",true)&&sddm.canReboot;text:"REBOOT";onClicked:rebootDialog.open()
 Dialog{id:rebootDialog;title:"Reboot?";standardButtons:Dialog.Yes|Dialog.No;onAccepted:sddm.reboot()}}
 Button{visible:settings.flag("HudPowerMenu",true)&&sddm.canPowerOff;text:"OFF";onClicked:offDialog.open()
 Dialog{id:offDialog;title:"Power off?";standardButtons:Dialog.Yes|Dialog.No;onAccepted:sddm.powerOff()}}
}