import QtQuick 2.15
Column{id:clock;property var settings;property date now:new Date()
 Timer{interval:1000;running:true;repeat:true;onTriggered:clock.now=new Date()}
 Text{text:Qt.formatTime(clock.now,"HH:mm");color:settings.accentColor;font.pixelSize:48;font.family:settings.str("HeadingFont","sans-serif")}
 Text{text:Qt.formatDate(clock.now,"yyyy-MM-dd");color:settings.textColor}
}