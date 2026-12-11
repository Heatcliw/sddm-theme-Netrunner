import QtQuick 2.15
import "MatrixGenerator.js" as G
Item {
 id:e
 property var settings
 property var puzzle:null
 property var selected:[]
 property var buffer:[]
 property int row:0
 property int column:0
 property int remaining:0
 property double deadline:0
 property bool active:false
 signal solved()
 signal failed(string reason)
 signal engineError()
 function stop(){active=false;timer.stop()}
 function start(){stop();selected=[];buffer=[];row=0;column=0;remaining=settings.seconds;try{puzzle=G.generate(settings.rows,settings.columns,settings.length)}catch(err){puzzle=null}if(!puzzle){engineError();return}active=true}
 function allowed(r,c){if(!puzzle||r<0||c<0||r>=settings.rows||c>=settings.columns||selected.some(function(p){return p.row===r&&p.column===c}))return false;if(!selected.length)return r===0;var p=selected[selected.length-1];return selected.length%2?c===p.column:r===p.row}
 function move(dr,dc){if(!active)return;var v=selected.length%2===1,d=v?dr:dc,n=v?settings.rows:settings.columns,r=row,c=column;if(!d)return;for(var i=0;i<n;i++){if(v)r=(r+d+n)%n;else c=(c+d+n)%n;if(allowed(r,c)){row=r;column=c;return}}}
 function lose(reason){stop();failed(reason);start()}
 function choose(){if(!active||!allowed(row,column))return;if(!selected.length&&settings.flag("BreachTimerEnabled",true)){deadline=Date.now()+settings.seconds*1000;timer.start()}selected=selected.concat([{row:row,column:column}]);buffer=buffer.concat([puzzle.matrix[row][column]]);var t=puzzle.sequence;if(buffer.slice(-t.length).join(",")===t.join(",")){stop();solved();return}if(buffer.length>=settings.bufferSize){lose("BUFFER OVERFLOW");return}for(var r=0;r<settings.rows;r++)for(var c=0;c<settings.columns;c++)if(allowed(r,c)){row=r;column=c;return}lose("NO MOVES")}
 Timer{id:timer;interval:100;repeat:true;onTriggered:{e.remaining=Math.max(0,Math.ceil((e.deadline-Date.now())/1000));if(!e.remaining)e.lose("TIMEOUT")}}
}