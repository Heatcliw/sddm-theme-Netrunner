import QtQuick 2.15
import "config"
import "core"
import "breach"
import "auth"
import "hud"
import "ui"
Rectangle{
 id:root
 width:1920;height:1080;color:cfg.backgroundColor;focus:true
 property string status:"AWAITING INPUT"
 readonly property int motion:cfg.flag("AnimationEnabled",true)?cfg.num("AnimationDuration",200,0,1000):0
 property real errorFlash:0
 function flashError(){if(motion>0)errorPulse.restart()}
 SequentialAnimation{id:errorPulse;NumberAnimation{target:root;property:"errorFlash";to:0.20;duration:root.motion/2}NumberAnimation{target:root;property:"errorFlash";to:0;duration:root.motion}}
 ConfigManager{id:cfg;source:config}
 StateManager{id:states}
 BreachEngine{id:game;settings:cfg;onSolved:root.authenticate();onFailed:function(reason){root.status=reason+" // RETRY"};onEngineError:{root.status="ENGINE FAILURE";states.transition(StateManager.Recovery);if(cfg.flag("RecoveryFallbackOnError",true)&&(cfg.recovery==="Hybrid"||cfg.recovery==="Automatic"))root.authenticate()}}
 function authenticate(){game.stop();if(states.transition(StateManager.Authentication)){status="ENTER SYSTEM PASSWORD";Qt.callLater(function(){login.activate()})}}
 function standby(){game.stop();login.clearPassword();if(states.transition(StateManager.Standby)){status="AWAITING INPUT";forceActiveFocus()}}
 function begin(){if(cfg.flag("BreachEnabled",true)){if(states.transition(StateManager.Breach)){status="SELECT CODE";game.start();forceActiveFocus()}}else authenticate()}
 Component.onCompleted:{states.transition(StateManager.Standby);forceActiveFocus()}
 Keys.onPressed:function(event){
 if(event.key===Qt.Key_Escape&&(event.modifiers&Qt.ControlModifier)&&(event.modifiers&Qt.ShiftModifier)&&cfg.flag("RecoveryShortcutEnabled",true)&&(cfg.recovery==="Hybrid"||cfg.recovery==="Manual")&&states.currentState!==StateManager.Verifying&&states.currentState!==StateManager.SessionStart){if(states.currentState!==StateManager.Recovery)states.transition(StateManager.Recovery);authenticate();event.accepted=true;return}
 if(states.currentState===StateManager.Standby&&(event.key===Qt.Key_Return||event.key===Qt.Key_Enter||event.key===Qt.Key_Space)){begin();event.accepted=true}
 else if(states.currentState===StateManager.Breach){switch(event.key){case Qt.Key_Left:game.move(0,-1);break;case Qt.Key_Right:game.move(0,1);break;case Qt.Key_Up:game.move(-1,0);break;case Qt.Key_Down:game.move(1,0);break;case Qt.Key_Return:case Qt.Key_Enter:case Qt.Key_Space:game.choose();break;case Qt.Key_R:if(event.modifiers&Qt.ControlModifier)game.start();else return;break;case Qt.Key_Escape:standby();break;default:return}event.accepted=true}
 else if(event.key===Qt.Key_Escape&&(states.currentState===StateManager.Authentication||states.currentState===StateManager.Recovery)){standby();event.accepted=true}
 }
 Connections{target:sddm
 function onLoginFailed(){if(states.currentState!==StateManager.Verifying)return;states.transition(StateManager.Authentication);if(cfg.flag("RecoveryResetOnAuthFailure",false)){standby();begin()}else{root.status="AUTH FAILED // RETRY";root.flashError();Qt.callLater(login.activate)}}
 function onLoginSucceeded(){if(states.transition(StateManager.SessionStart))root.status="ACCESS GRANTED"}
 }
 FrameHUD{anchors.fill:parent;settings:cfg;identity:login.username;sessionName:login.sessionName;status:root.status}
 Column{anchors.centerIn:parent;width:Math.min(parent.width-48,620);spacing:14
 Text{text:"NETRUNNER";color:cfg.accentColor;font.family:cfg.str("HeadingFont","sans-serif");font.pixelSize:48;font.bold:true}
 Text{text:"侵入プロトコル";color:cfg.textColor;font.family:cfg.str("JapaneseFont","sans-serif");font.pixelSize:20}
 Rectangle{width:parent.width;height:1;color:cfg.borderColor}
 Clock{settings:cfg;visible:cfg.flag("HudClock",true)&&states.currentState===StateManager.Standby&&root.width<1100}
 BreachView{width:parent.width;settings:cfg;engine:game;visible:opacity>0;opacity:states.currentState===StateManager.Breach?1:0;scale:states.currentState===StateManager.Breach?1:0.96;height:visible?implicitHeight:0;Behavior on opacity{NumberAnimation{duration:root.motion}}Behavior on scale{NumberAnimation{duration:root.motion;easing.type:Easing.OutCubic}}}
 LoginView{id:login;settings:cfg;width:parent.width;visible:states.currentState===StateManager.Authentication||states.currentState===StateManager.Verifying;opacity:visible?1:0;height:visible?implicitHeight:0;Behavior on opacity{NumberAnimation{duration:root.motion}} busy:states.currentState===StateManager.Verifying;onSubmitted:function(username,password,session){if(states.transition(StateManager.Verifying)){root.status="VERIFYING";sddm.login(username,password,session)}}}
 Text{text:root.status+"_";color:cfg.accentColor;font.family:cfg.str("MonoFont","monospace");font.pixelSize:18}
 Text{visible:cfg.flag("HudControls",true);text:states.currentState===StateManager.Standby?"ENTER // START":states.currentState===StateManager.Breach?"ARROWS // MOVE   ENTER // SELECT   CTRL+R // RESET   ESC // BACK":"";color:cfg.textColor;font.pixelSize:13}
 }
 SystemHUD{anchors.bottom:parent.bottom;anchors.right:parent.right;anchors.margins:48;settings:cfg;identity:login.username;sessionName:login.sessionName}
 Rectangle{anchors.fill:parent;color:cfg.accentColor;opacity:root.errorFlash;z:10}
}