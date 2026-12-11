import QtQuick 2.15
Column {
 id:view
 property var engine
 property var settings
 spacing:10
 Text{text:"TARGET  "+(engine.puzzle?engine.puzzle.sequence.join("  "):"");color:settings.textColor;font.pixelSize:20}
 Text{text:"BUFFER  "+engine.buffer.join("  ")+" ["+engine.buffer.length+"/"+settings.bufferSize+"]";color:settings.textColor;font.pixelSize:18}
 Text{visible:settings.flag("BreachTimerEnabled",true);text:"TIME "+engine.remaining+"s";color:settings.accentColor}
 Grid{columns:settings.columns;spacing:4
 Repeater{model:engine.puzzle?settings.rows*settings.columns:0
 delegate:Rectangle{
 property int r:Math.floor(index/settings.columns)
 property int c:index%settings.columns
 property bool cursor:engine.row===r&&engine.column===c
 width:Math.min(52,(view.width-4*(settings.columns-1))/settings.columns);height:Math.min(width,36)
 color:cursor?settings.accentColor:engine.allowed(r,c)?settings.borderColor:settings.backgroundColor
 border.color:cursor?settings.accentColor:settings.borderColor
 Behavior on color{ColorAnimation{duration:settings.flag("AnimationEnabled",true)?settings.num("AnimationDuration",200,0,1000):0}}
 Behavior on border.color{ColorAnimation{duration:settings.flag("AnimationEnabled",true)?settings.num("AnimationDuration",200,0,1000):0}}
 Text{anchors.centerIn:parent;text:engine.puzzle.matrix[parent.r][parent.c];color:parent.cursor?settings.backgroundColor:settings.textColor;opacity:engine.allowed(parent.r,parent.c)?1:0.4;font.family:settings.str("MonoFont","monospace");font.pixelSize:17}
 }}}
}