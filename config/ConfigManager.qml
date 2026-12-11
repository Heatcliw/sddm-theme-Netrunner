import QtQuick 2.15
import "ConfigValidator.js" as V
QtObject {
 property var source
 function read(k){return source ? source[k] : undefined}
 function flag(k,d){return V.boolean(read(k),d)}
 function num(k,d,a,b){return V.integer(read(k),d,a,b)}
 function str(k,d){return V.string(read(k),d)}
 readonly property color backgroundColor: V.color(read("BackgroundColor"),"#0D080A")
 readonly property color accentColor: V.color(read("AccentColor"),"#FF304F")
 readonly property color textColor: V.color(read("TextColor"),"#D9D9D9")
 readonly property color borderColor: V.color(read("BorderColor"),"#702030")
 readonly property int rows:num("BreachRows",5,3,10)
 readonly property int columns:num("BreachColumns",5,3,10)
 readonly property int bufferSize:num("BreachBufferSize",6,2,rows*columns)
 readonly property int length:num("BreachSequenceLength",Math.min(4,bufferSize),2,Math.min(bufferSize,rows+columns-1))
 readonly property int seconds:num("BreachTimeLimit",30,5,300)
 readonly property string recovery:V.enumeration(read("RecoveryMode"),"Hybrid",["Strict","Manual","Automatic","Hybrid"])
}