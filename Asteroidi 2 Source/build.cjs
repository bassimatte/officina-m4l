const fs=require('fs'),path=require('path')
process.chdir(__dirname)
const raw=fs.readFileSync('../Asteroidi.amxd')
const {patcher:p}=JSON.parse(raw.subarray(32,-1))
const boxes=p.boxes,lines=p.lines
const box=n=>boxes.find(x=>x.box.id==='obj-'+n).box
const core=box(5), original=core.code
const val=n=>box(n).saved_attribute_attributes.valueof
const labels=n=>val(n).parameter_enum
const clone=x=>JSON.parse(JSON.stringify(x))
let id=200
function add(x){x.id='obj-'+(++id);boxes.push({box:x});return id}
function obj(text,outs=1){return add({maxclass:'newobj',text,numinlets:1,numoutlets:outs,outlettype:Array(outs).fill(''),patching_rect:[30+id%10*155,1110+Math.floor((id-200)/10)*30,148,22]})}
function link(a,i,b,j=0){lines.push({patchline:{source:['obj-'+a,i],destination:['obj-'+b,j]}})}
function via(a,i,text,b=5){let n=obj(text);link(a,i,n);link(n,0,b);return n}
function cut(a,b){for(let i=lines.length-1;i>=0;i--){let l=lines[i].patchline;if(l.source[0]==='obj-'+a&&l.destination[0]==='obj-'+b)lines.splice(i,1)}}
labels(25).push('Chord Follow');val(25).parameter_mmax=3
labels(124).push('Evolving');val(124).parameter_mmax=2
const schema={}, ids={}
const basics=[6,8,10,12,14,16,19,22,25,28,31,58,60,62,103,91,98,105,108,119,124]
for(let n of basics){
 const v=val(n),k=box(n).varname
 ids[k]=n
 schema[k]=[v.parameter_shortname,v.parameter_mmin,v.parameter_mmax,v.parameter_initial[0],v.parameter_enum||null]
}
function ctrl(k,name,min,max,d,options){
 schema[k]=[name,min,max,d,options||null]
 const x=clone(box(108))
 delete x.presentation_rect;delete x.presentation
 x.varname=k;x.annotation=name;x.patching_rect=[30+id%10*155,1110+Math.floor((id-200)/10)*30,100,18]
 const n=ids[k]=add(x)
 Object.assign(val(n),{parameter_longname:name,parameter_shortname:name,parameter_initial:[d],parameter_mmin:min,parameter_mmax:max})
 p.parameters[x.id]=[name,name,0]
 via(n,0,'prepend changeval '+k)
}
function choice(k,name,options,d=0){ctrl(k,name,0,options.length-1,d,options)}
const intervals=labels(91)
choice('dynamics','Dynamics',['Particle','Impact','Random','Fixed'])
choice('collision','Collisions',['Off','Bounce','Exchange','Trigger'])
choice('chord','Chord',['Single','Third','Fifth','Octave','Triad','Seventh'])
choice('leading','Voice leading',['Off','On'])
choice('repeat','Avoid repeats',['Off','On'])
choice('autoMut','Auto mutate',intervals)
choice('minimum','Rescue after',intervals)
choice('bars','Capture bars',['1','2','4','8','16'],2)
choice('full','Full bars',['Off','On'])
choice('motion','Motion',['Off','On'],1)
choice('gateMode','Length mode',['Grid','Beats','Impact','Travel','Legato'])
choice('clockMode','Clock',['Live','Internal'])
for(let row of [
 ['bpm','Internal BPM',40,220,120],['variation','Length var %',0,90,0],['length','Beats x100',5,800,50],
 ['evolution','Evolution %',0,100,25],['maxLeap','Max leap st',0,48,0],['mutation','Mutation %',1,100,25],
 ['swing','Swing %',50,75,50],['human','Human ms',0,30,0],['amount','Quantize %',0,100,100],
 ['trail','Trail length',0,20,8],['octave','Octave %',0,100,0],['boost','Burst speed',2,8,3]
])ctrl(...row)
const walls=['Left','Right','Top','Bottom']
for(let w of walls)for(let [n,a,b,d] of [['st',-24,24,0],['chance',0,100,100],['velocity',0,200,100],['gate',10,400,100],['channel',1,16,1]])ctrl(w+n,w+' '+n,a,b,d)
for(let i=0;i<12;i++)ctrl('weight'+i,'Degree +'+i,0,100,100)
const presets=[null],menu=['Factory Presets…']
let group=''
function append(g,name,data){
 if(g!==group){group=g;presets.push(null);menu.push('── '+g+' ──')}
 presets.push(data);menu.push(name)
}
const selected=box(47).text.split(' ').slice(1)
selected.forEach((v,i)=>{
 const n=lines.find(x=>x.patchline.source.join()==='obj-47,'+i).patchline.destination[0].slice(4)
 const nums=box(n).text.split(' ').map(Number)
 append('Classic '+(i<11?'Sparse':i<14?'Bass':i<19?'Rhythm':'Dense'),labels(46)[v],
 Object.fromEntries(nums.map((x,j)=>[box(basics[j]).varname,x])))
})
for(const x of require('./bank.json')){
 const s={density:x.count,pitch:x.pitch,root:x.pitch%12,speed:Math.round(Math.log2(x.speed/.06)/.055),spread:x.spread,
 low:x.low,high:x.high,scale:[4,1,2,5,7,35,36,20,8,28,19,0][x.scale],keys:x.keys===1?3:x.keys===2?1:0,
 grid:[0,4,6,3,5,2,1,7,8,9,10,11][x.grid],gateMode:1,length:Math.round(x.gate*100),walls:x.four,
 planet:+!!(x.force||x.second),gravity:100,hit_chance:x.chance,voice_mode:x.mono,pattern_seed:x.seed,pitch_source:x.source,
 evolution:x.evolve,swing:x.swing,human:x.human,variation:x.vary,collision:x.collision,mutation:x.mutate,autoMut:x.autoBars,
 dynamics:[1,2,0][x.velocity],bodies:[[x.x,x.y,x.force,Math.round(100*x.gravity),12,Math.round(x.drift*100),4]]}
 if(x.second)s.bodies.push([x.px,x.py,x.second,Math.round(x.gx*100),12,0,4])
 for(let w of walls)for(let [a,b,f] of [['st','st',1],['chance','Chance',1],['velocity','vel',100],['gate','gate',100],['channel','ch',1]])s[w+a]=Math.round(x[w+b]*f)
 append(x.group,x.name,s)
}
Object.assign(val(46),{parameter_enum:menu,parameter_mmax:menu.length-1})
cut(46,47);via(46,0,'prepend factory')
const dead=new Set([47,48,49,50,66,...Array.from({length:23},(_,i)=>68+i)].map(n=>'obj-'+n))

for(let i=lines.length-1;i>=0;i--)if(['source','destination'].some(k=>dead.has(lines[i].patchline[k][0])))lines.splice(i,1)
for(let i=boxes.length-1;i>=0;i--)if(dead.has(boxes[i].box.id))boxes.splice(i,1)
for(let n of basics){
 const dest=lines.find(x=>x.patchline.source[0]===box(n).id).patchline.destination[0].slice(4)
 box(dest).text='prepend changeval '+box(n).varname
}
const keys=Object.keys(schema)
const shared='const schema='+JSON.stringify(schema)+', names='+JSON.stringify(menu)+', fields=Object.keys(schema);\n'
const read=f=>fs.readFileSync(f,'utf8')
const slice=(a,b)=>original.slice(original.indexOf(a),original.indexOf(b,original.indexOf(a)))
core.code='inlets=3; outlets=13;\n'+shared+'const bank='+JSON.stringify(presets)+';\n'+slice('const scales','let density')+
 slice('const scalePicker','function scaleMask')+slice('function savePhraseClip','function showNote')+read('engine.js')
core.numoutlets=13;core.outlettype=Array(13).fill('')
const router=obj('route '+keys.join(' ')+' preset_menu',keys.length+2)
link(5,7,router)
keys.forEach((k,i)=>via(router,i,'prepend set',ids[k]))
via(router,keys.length,'prepend set',46)
box(44).text='unpack 0 0 0';box(44).outlettype=['int','int','int'];box(44).numoutlets=3;link(44,2,45,2)
box(36).text='qmetro 5'
const init=obj('loadmess initialize');link(init,0,5)
box(116).text='prepend layoutdata'
box(115).restore=[1,.5,.5,1,100,12,0,4]
let meta=clone(box(115));meta.text='pattr library_options';meta.varname='library_options';meta.restore=[0]
let mid=add(meta);Object.assign(val(mid),{parameter_longname:'Library options',parameter_shortname:'Library'})
p.parameters[meta.id]=['Library options','Library',0]
link(5,10,mid);via(mid,0,'prepend preferences')
const drag=obj('asteroidi.drag');link(5,12,drag);via(drag,0,'prepend dragged')
p.dependency_cache=[{name:'asteroidi.drag.mxo',type:'mxo',implicit:1}]
const dialogs=obj('route save load midi',4);link(5,9,dialogs)
;['savedialog','opendialog','savedialog'].forEach((text,i)=>{
 const n=obj(text,3);link(dialogs,i,n);via(n,0,'prepend '+['writepreset','readpreset','writemidi'][i])
})
// Retain the original Live parameters and automation IDs behind the tab surface.
for(const {box:b} of boxes){delete b.presentation;delete b.presentation_rect}
function present(id,rect){
 const b=box(id);b.presentation=1;b.presentation_rect=rect
 return b
}
const ui=present(4,[0,0,992,167])
ui.patching_rect=[30,2370,992,167]
ui.annotation='Drag values vertically. Shift-click to lock. Click a wall or planet to edit it.'
ui.textfile.text=shared+read('editor.js')
boxes.push(...boxes.splice(boxes.findIndex(x=>x.box===ui),1))
cut(5,4);link(5,8,4)
present(46,[122,6,130,20])
present(117,[864,141,120,20])
present(108,[770,141,55,20])
via(121,4,'prepend clipstatus',4)
p.devicewidth=p.openrect[2]=992
p.description=p.digest='Asteroidi 2.0 • MIDI particle generator by bassimat'
p.rect[2]=1800;p.rect[3]=2300
const body=Buffer.from(JSON.stringify({patcher:p},null,2)+'\n\0'),header=Buffer.from(raw.subarray(0,32))
header.writeUInt32LE(body.length,28)
fs.writeFileSync('../Asteroidi 2.0.amxd',Buffer.concat([header,body]))
