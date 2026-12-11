.pragma library
function shuffle(a){for(var i=a.length-1;i>0;i--){var j=Math.floor(Math.random()*(i+1)),t=a[i];a[i]=a[j];a[j]=t}return a}
function generate(rows,cols,length){
 if(rows<3||cols<3||length<2||length>rows+cols-1)return null
 var codes=["1C","55","7A","BD","E9","FF"],matrix=[],path=[],sequence=[],rs=[],cs=[],budget=20000
 for(var r=0;r<rows;r++){rs.push(r);var line=[];for(var c=0;c<cols;c++)line.push(codes[Math.floor(Math.random()*codes.length)]);matrix.push(line)}
 for(c=0;c<cols;c++)cs.push(c)
 function walk(r,c){
  if(--budget<0)return false
  path.push({row:r,column:c})
  if(path.length===length)return true
  var vertical=path.length%2===1, choices=shuffle((vertical?rs:cs).slice())
  for(var i=0;i<choices.length&&budget>0;i++){var nr=vertical?choices[i]:r,nc=vertical?c:choices[i];if(!path.some(function(p){return p.row===nr&&p.column===nc})&&walk(nr,nc))return true}
  path.pop();return false
 }
 shuffle(cs)
 for(var k=0;k<cs.length&&budget>0;k++)if(walk(0,cs[k])){for(var n=0;n<path.length;n++)sequence.push(matrix[path[n].row][path[n].column]);return {matrix:matrix,sequence:sequence,solution:path}}
 return null
}