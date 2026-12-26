const fs=require('fs'),vm=require('vm'),assert=require('node:assert/strict')
const raw=fs.readFileSync(__dirname+'/../Asteroidi 2.0.amxd')
assert.equal(raw.readUInt32LE(28),raw.length-32)
const p=JSON.parse(raw.subarray(32,-1)).patcher
function check(p){
 const boxes=new Map(p.boxes.map(x=>[x.box.id,x.box]))
 assert.equal(boxes.size,p.boxes.length)
 for(let {patchline:l} of p.lines){
  for(let k of ['source','destination']){
   let [id,n]=l[k];assert(boxes.has(id),id)
   assert(n<boxes.get(id)[k==='source'?'numoutlets':'numinlets'],JSON.stringify(l))
  }
 }
 for(let x of boxes.values())if(x.patcher)check(x.patcher)
}
check(p)
let b=p.boxes.map(x=>x.box),core=b.find(x=>x.code).code,view=b.find(x=>x.id==='obj-4').textfile.text
const events=[],screens=[],ui={mgraphics:new Proxy({},{get:()=>()=>[20,10]}),outlet:(...a)=>screens.push(a)}
const ctx={inlet:0,assert,events,console,outlet:(i,...args)=>{
 if(i===0)events.push(args[0])
 if(i===8&&typeof ui[args[0]]==='function')ui[args[0]](...args.slice(1))
}}
vm.createContext(ui);vm.createContext(ctx)
vm.runInContext(view,ui)
vm.runInContext(core,ctx)
vm.runInContext(`
render()
assert.equal(bank.filter(Boolean).length,86)
const silent=[]
for(let i=0;i<bank.length;i++)if(bank[i]){
 factory(i);for(let k of fields)assert(Number.isInteger(s[k])&&s[k]>=schema[k][1]&&s[k]<=schema[k][2],names[i]+k);events.length=0;key(60,90);key(64,90);key(67,90)
 for(let n=0;n<3201;n++)advance(n/100)
 stopNotes();held.clear()
 let now=new Set()
 for(let [n,v,c] of events){
  assert(Number.isInteger(n)&&n>=0&&n<128&&v>=0&&v<=127&&c>0&&c<=16)
  let id=c*128+n;assert.equal(now.has(id),!v)
  if(v)now.add(id);else now.delete(id)
 }
 assert.equal(now.size,0)
 if(!events.length)silent.push(names[i])
}
console.log('86 presets, silent:',silent)
assert(!silent.length)
for(let i=0;i<=43;i++){put('scale',i);assert(mask())}
factory(2);put('walls',1);put('planet',1);put('pattern_lock',1)
function play(){
 restart_pattern();events.length=0
 for(let n=0;n<=2000;n++)advance(n/100)
 return JSON.stringify(events)
}
assert.equal(play(),play())
const before=JSON.stringify(particles)
mutate();assert.notEqual(before,JSON.stringify(particles));act('undo');assert.equal(before,JSON.stringify(particles))
act('freeze');advance(1);advance(1.1);assert.equal(before,JSON.stringify(particles));act('freeze')
act('storeA');put('pitch',88);act('storeB');morph(50);assert.equal(s.pitch,77)
for(let i=1;i<12;i++){planet_grab(20+i*17,20);planet_release()}
assert.equal(world.length,12)
put('collision',3);put('density',32);put('chord',5);put('dynamics',1)
for(let n=0;n<1200;n++)advance(n/100)
const q=phrase(2);assert(q.notes.length);assert.equal(encodeMidi(q)[0],77)
for(let n of q.notes)assert(n.start_time>=0&&n.start_time+n.duration<=q.length+1e-8)
inlet=2;msg_float(1);put('clockMode',1);put('bpm',79);factory(2);assert.equal(s.bpm,79);assert.equal(s.clockMode,1);msg_float(0);assert(!playing)
put('clockMode',0);assert.equal(previous,null)
put('clockMode',1);msg_float(1);put('clockMode',0);assert(playing)
inlet=0;put('motion',1);act('transport');assert(!active.size&&!pending.length&&!s.motion)
act('undo');assert(!s.motion);act('redo');assert(!s.motion)
const stopped=JSON.stringify(particles)
advance(14);advance(14.1);assert.equal(JSON.stringify(particles),stopped)
act('transport');assert(s.motion);advance(14.2);advance(14.3);assert.notEqual(JSON.stringify(particles),stopped);render()
`,ctx)
assert(!b.some(x=>['OPEN EDITOR','Panic','pcontrol','p Asteroidi_editor'].includes(x.text)))
for(const n of [4,46,108,117])assert(b.find(x=>x.id==='obj-'+n).presentation)
ui.assert=assert
vm.runInContext(`
function clickAt(x,y){onpointerdown({clientX:x,clientY:y,buttons:1});onpointerup();paint()}
for(zoom of [80,100,120]){
 const x=360+(zoom-100)*1.6
 paint()
 for(let i=0;i<9;i++){
  clickAt(x+(986-x)*(i+.5)/9,15)
  assert.equal(page,i)
  for(const a of touch)assert(a.x>=0&&a.y>=0&&a.x+a.w<=992&&a.y+a.h<=167)
 }
}
zoom=100;paint()
clickAt(8,78);assert.equal(page,6);assert.equal(wall,0)
clickAt(150,80);assert.equal(page,5)
clickAt(390,14);assert.equal(page,0)
clickAt(610,91);assert.equal(popup.name,'MIDI Input')
clickAt(951,39);assert(!popup)
clickAt(950,15)
clickAt(890,81)
clickAt(958,81)
clickAt(332,150)
`,ui)
assert.deepEqual(screens.slice(-3,-1),[[0,'capture_phrase',4],[0,'capture_phrase',8]])
assert.deepEqual(screens.at(-1),[0,'act','transport'])
console.log('Patch connections, seeds, MIDI balance, snapshots, capture, Stop/Play, tab clicks and layout bounds OK')
