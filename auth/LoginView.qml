import QtQuick 2.15
import QtQuick.Controls 2.15
Column {
 id:view
 property bool busy:false
 property alias username:user.text
 property alias sessionIndex:sessions.currentIndex
 property string sessionName:sessions.currentText
 signal submitted(string username,string password,int session)
 spacing:10
 function activate(){if(user.text.length)password.forceActiveFocus();else user.forceActiveFocus()}
 function clearPassword(){password.clear()}
 function submit(){if(busy||!user.text.length||sessions.currentIndex<0)return;var secret=password.text;password.clear();submitted(user.text,secret,sessions.currentIndex)}
 TextField{id:user;width:view.width;text:userModel.lastUser||"";placeholderText:"Username";enabled:!view.busy;onAccepted:password.forceActiveFocus()}
 TextField{id:password;width:view.width;placeholderText:"Password";echoMode:TextInput.Password;enabled:!view.busy;onAccepted:view.submit()}
 ComboBox{id:sessions;width:view.width;model:sessionModel;textRole:"name";currentIndex:sessionModel.lastIndex>=0?sessionModel.lastIndex:0;enabled:!view.busy}
 Button{text:view.busy?"VERIFYING":"LOGIN";enabled:!view.busy;onClicked:view.submit()}
}