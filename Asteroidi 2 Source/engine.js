const clamp=(x,l,h)=>Math.max(l,Math.min(h,x)),copy=x=>JSON.parse(JSON.stringify(x))
const defaults=Object.fromEntries(fields.map(k=>[k,schema[k][3]]))
const intervals=[0,1,2,4,8,16],walls=['Left','Right','Top','Bottom']
const planet=(x=.5,y=.5)=>[x,y,1,100,12,0,4]
let s=copy(defaults),world=[planet()],particles=[],locks=new Set(),stars=new Set()
let chosen=0,selected=0,grab=-1,dirty=true,history=[],future=[],A=null,B=null
let previous=null,position=null,playing=false,beat=0,tick=0,clock=0,age=0,lastHit=0,lastPitch=-1
let meterNumerator=4,meterDenominator=4,bar=4,tempo=120,freeze=false,burst=0,pull=0
let state=12345,serial=0,scatterAt=0,mutateAt=0,lastChord=[],lastTempo=0,lastFrame=0,lastPoll=0
let pending=[],recorded=[],queuedFile=null,held=new Map(),active=new Map(),flash=[0,0,0,0]
const rng=()=>((state=(Math.imul(state,1664525)+1013904223)>>>0)/4294967296)
function make(){
 const angle=rng()*2*Math.PI
 return {x:rng(),y:rng(),u:Math.cos(angle),v:Math.sin(angle),speed:2**((rng()-rng())*.8),reg:rng()-rng(),accent:rng(),glow:0}
}
function rebuild(seed){
 state=seed>>>0;particles=Array.from({length:32},make);lastPitch=-1;lastChord=[]
 age=lastHit=0;scatterAt=mutateAt=0;dirty=true
}
rebuild(s.pattern_seed)
function status(text){outlet(6,'capture_status','set',text);outlet(8,'notice',text)}
function preferences(...values){
 if(values.length!==names.length+fields.length)return
 stars=new Set(names.map((_,i)=>i).filter(i=>values[i]))
 locks=new Set(fields.filter((k,i)=>values[names.length+i]));dirty=true
}
function prefs(){outlet(10,[...names.map((_,i)=>+stars.has(i)),...fields.map(k=>+locks.has(k))]);dirty=true}
function layoutdata(n,...data){
 if(n<0||n>12||!Number.isInteger(n)||data.length!==n*7||!data.every(Number.isFinite))return
 world=Array.from({length:n},(_,i)=>data.slice(i*7,i*7+7));selected=clamp(selected,0,n-1);dirty=true
}
function saveLayout(){outlet(5,[world.length,...world.flat()]);dirty=true}
function spot(p){
 const t=age*2*Math.PI/(bar*Math.max(1,p[6])),r=p[5]/100
 return [clamp(p[0]+r*Math.cos(t),0,1),clamp(p[1]+r*Math.sin(t),0,1)]
}
function near(x,y){
 let id=-1,d=11
 world.forEach((p,i)=>{let [a,b]=spot(p),l=Math.hypot(x-13-a*218,y-9-b*77);if(l<d){id=i;d=l}})
 return id
}
function planet_grab(x,y){
 if(x<12||x>232||y<8||y>87)return
 remember();grab=s.planet?near(x,y):-1
 if(grab<0){
  if(!s.planet)world=[]
  if(world.length>=12)return
  grab=world.push(planet())-1;put('planet',1);planet_move(x,y)
 }
 selected=grab;dirty=true
}
function planet_move(x,y){
 if(!world[grab])return
 const p=world[grab];p[0]=clamp((x-13)/218,0,1);p[1]=clamp((y-9)/77,0,1);dirty=true
}
function planet_release(){grab=-1;saveLayout()}
function planet_remove(x,y){
 const i=near(x,y);if(i<0||!s.planet)return
 remember();world.splice(i,1);selected=0;grab=-1;if(!world.length)put('planet',0);saveLayout()
}
function orbit(i,k,v){
 if(!world[i])return
 if(k<0){selected=i;dirty=true;return}
 const a=[0,0,0,0,2,0,1],b=[1,1,4,200,40,45,32]
 if(k>6)return
 world[i][k]=clamp(v,a[k],b[k]);saveLayout()
}
function mask(){
 return s.scale===scales.length?s.custom_scale_mask||1:scales[s.scale].reduce((a,b)=>a|(1<<b),0)
}
function showScale(){
 outlet(6,'keyboard',s.root,mask());outlet(6,'picker','set',scalePicker.indexOf(s.scale))
}
function pick_scale(i){if(scalePicker[i]>=0)put('scale',scalePicker[i]);else showScale()}
function toggle_scale_note(n){
 let m=mask()^(1<<((n-s.root+12)%12));if(m){put('custom_scale_mask',m);put('scale',scales.length)}
}
function put(k,v){changeval(k,v);outlet(7,k,s[k])}
function changeval(k,v){
 if(!schema[k]||!Number.isFinite(v))return
 let old=s[k];s[k]=clamp(Math.round(v),schema[k][1],schema[k][2]);dirty=true
 if(k==='root'||k==='scale'||k==='custom_scale_mask')showScale()
 if(k==='planet'&&s.planet&&!world.length){world=[planet()];saveLayout()}
 if(old===s[k])return
 if(k==='spread'&&particles.length)for(const p of particles)p.y=clamp(.5+(p.y-.5)*(s.spread+8)/(old+8),.001,.999)
 if(['keys','grid','voice_mode','motion','clockMode'].includes(k))stopNotes()
 if(k==='clockMode'){previous=null;lastTempo=0}
 if(k==='pattern_seed'||(k==='pattern_lock'&&s.pattern_lock))restart_pattern()
 if(k==='autoMut')mutateAt=age
 if(k==='auto_scatter')scatterAt=age
}
function snapshot(){
 return copy({s,world,particles,chosen,state,serial,age,lastHit,lastPitch,lastChord,scatterAt,mutateAt,phase:tick-beat})
}
function remember(){history.push(snapshot());if(history.length>32)history.shift();future=[]}
function sync(){
 for(const k of fields)outlet(7,k,s[k])
 outlet(7,'preset_menu',chosen);showScale();saveLayout()
}
function recall(x,exact=false){
 stopNotes()
 let old=s;s={...defaults,...x.s}
 s.motion=old.motion
 if(!exact){
  for(const k of ['clockMode','bpm','bars','full',...locks])s[k]=old[k]
 }
 if(old.clockMode!==s.clockMode){previous=null;lastTempo=0}
 chosen=x.chosen||0;world=copy(x.world||[planet()]);selected=0;grab=-1
 if(exact&&x.particles){
  particles=copy(x.particles);state=x.state;age=x.age;lastHit=x.lastHit;serial=x.serial
  lastPitch=x.lastPitch;lastChord=copy(x.lastChord);scatterAt=x.scatterAt;mutateAt=x.mutateAt
  tick=beat+x.phase
 }else{serial=0;rebuild(s.pattern_seed);tick=beat}
 sync()
}
function factory(i){
 if(!bank[i])return
 remember()
 let {bodies,...values}=bank[i]
 recall({s:values,world:bodies,chosen:i});status(names[i])
}
function morph(v){
 if(!A||!B)return status('Store A and B')
 const r=clamp(v/100,0,1)
 for(const k of fields)if(!locks.has(k)&&!['motion','clockMode','bpm','bars','full'].includes(k)){
  const a=A.s[k],b=B.s[k],val=schema[k][4]||k==='pattern_seed'||k==='custom_scale_mask'?(r<.5?a:b):Math.round(a+r*(b-a))
  if(val!==s[k])put(k,val)
 }
 world=copy(r<.5?A.world:B.world);selected=clamp(selected,0,Math.max(0,world.length-1))
 world.forEach((p,i)=>{if(A.world[i]&&B.world[i])for(let j of [0,1,3,4,5,6])p[j]=A.world[i][j]+r*(B.world[i][j]-A.world[i][j])})
 saveLayout()
}
function restart_pattern(){stopNotes();serial=0;rebuild(s.pattern_seed);tick=beat}
function scatter(){
 remember();pending=[]
 let seed=s.pattern_lock?(s.pattern_seed+3571*(++serial))%65536:Math.floor(Math.random()*65536)
 if(!s.pattern_lock){s.pattern_seed=seed;outlet(7,'pattern_seed',seed)}
 rebuild(seed)
}
function mutate(){
 remember();const n=s.density,start=Math.floor(rng()*n)
 for(let i=0;i<Math.ceil(n*s.mutation/100);i++)particles[(start+i)%n]=make()
 mutateAt=age
}
function act(cmd,arg){
 if(cmd==='mark'){remember();dirty=true}
 if(cmd==='mutate')mutate()
 if(cmd==='scatter')scatter()
 if(cmd==='restart')restart_pattern()
 if(cmd==='reverse'){remember();for(const p of particles){p.u*=-1;p.v*=-1}}
 if(cmd==='freeze'){freeze=!freeze;stopNotes();status(freeze?'Frozen':'Resumed')}
 if(cmd==='burst')burst=age+1
 if(cmd==='pull')pull=age+1
 if(cmd==='transport'){
  freeze=false
  if(s.motion){stopNotes();held.clear();put('motion',0);status('Stopped')}
  else{put('motion',1);status(s.clockMode||playing?'Playing':'Waiting for Live')}
 }
 if(cmd==='undo'&&history.length){future.push(snapshot());recall(history.pop(),true)}
 if(cmd==='redo'&&future.length){history.push(snapshot());recall(future.pop(),true)}
 if(cmd==='storeA'){A=snapshot();status('Stored A')}
 if(cmd==='storeB'){B=snapshot();status('Stored B')}
 if(cmd==='A'||cmd==='B'){let x=cmd==='A'?A:B;if(x){remember();recall(x,true)}}
 if(cmd==='lock'){const k=fields[arg];locks.has(k)?locks.delete(k):locks.add(k);prefs()}
 if(cmd==='star'&&chosen){stars.has(chosen)?stars.delete(chosen):stars.add(chosen);prefs()}
 if(cmd==='clip')capture_phrase(1<<s.bars)
 if(cmd==='drag'){
  const q=phrase(1<<s.bars)
  if(q){
   const data=encodeMidi(q)
   status('Preparing MIDI')
   outlet(12,'clear')
   for(let i=0;i<data.length;i+=200)outlet(12,'bytes',...data.slice(i,i+200))
   outlet(12,'show')
  }
 }
 if(cmd==='save'||cmd==='load')outlet(9,cmd,'bang')
 if(cmd==='midi'){queuedFile=phrase(1<<s.bars);if(queuedFile)outlet(9,'midi','bang')}
 dirty=true;render()
}
function key(n,v){
 held.delete(n);if(v>0)held.set(n,v)
 if((s.keys===2&&!held.size)||s.keys===3)stopNotes()
}
function yPos(p){return s.walls||s.planet||s.collision?p.y:.5-p.reg*s.spread/96}
function choices(){
 const keys=Array.from(held.keys()),middle=clamp(s.pitch+(s.keys===1||s.keys===2?(keys.at(-1)??60)-60:0),0,127)
 const chord=keys.map(n=>n%12),allowed=[]
 for(let n=Math.max(0,middle-s.spread);n<=Math.min(127,middle+s.spread);n++){
  let pc=(n-s.root+120)%12
  if((s.keys===3?chord.includes(n%12):mask()&(1<<pc))&&s['weight'+pc])allowed.push(n)
 }
 if(!allowed.length&&s.keys!==3&&!s.spread)allowed.push(middle)
 return {middle,allowed}
}
function selectNotes(p,location,offset){
 const {middle,allowed}=choices()
 if(!allowed.length)return []
 if(s.pitch_source===2&&rng()*100<s.evolution)p.reg=clamp(p.reg+(rng()<.5?-1:1)*2/Math.max(1,s.spread),-1,1)
 let target=s.pitch_source===1?allowed[Math.min(allowed.length-1,Math.floor(location*allowed.length))]:middle+Math.round(p.reg*s.spread)
 if(s.octave&&rng()*100<s.octave)target+=rng()<.5?-12:12
 let candidates=allowed.filter(n=>lastPitch<0||(!s.maxLeap||Math.abs(n+offset-lastPitch)<=s.maxLeap))
 if(s.repeat&&candidates.length>1)candidates=candidates.filter(n=>n+offset!==lastPitch)
 if(!candidates.length)return []
 const weight=n=>s['weight'+((n-s.root+120)%12)]
 const score=n=>Math.abs(n-target)+(s.leading&&lastPitch>=0?.4*Math.abs(n+offset-lastPitch):0)+(100-weight(n))*.08
 let pitch=candidates.reduce((a,b)=>score(a)<=score(b)?a:b)
 if(weight(pitch)<100&&rng()*100>=weight(pitch)){
  const sum=candidates.reduce((a,n)=>a+weight(n),0)
  let r=rng()*sum
  pitch=candidates.find(n=>(r-=weight(n))<0)??pitch
 }
 const idx=allowed.indexOf(pitch),steps=[[0],[0,2],[0,4],[0],[0,2,4],[0,2,4,6]][s.voice_mode?0:s.chord]
 let result=steps.map(i=>allowed[idx+i]).filter(Number.isFinite)
 if(!s.voice_mode&&s.chord===3&&allowed.includes(pitch+12))result.push(pitch+12)
 if(s.leading)for(let j=1;j<result.length&&j<lastChord.length;j++){
  const alternatives=allowed.filter(n=>n%12===result[j]%12&&n>result[j-1])
  if(alternatives.length)result[j]=alternatives.reduce((a,b)=>Math.abs(a+offset-lastChord[j])<=Math.abs(b+offset-lastChord[j])?a:b)
 }
 result=[...new Set(result.map(n=>n+offset).filter(n=>n>=0&&n<=127))]
 if(result.length){lastPitch=result[0];lastChord=result}
 return result
}
function hit(p,id,wall,impact,when){
 const w=walls[wall]
 p.glow=.3
 if(pending.length>1000||rng()*10000>=s.hit_chance*s[w+'chance'])return
 let grid=s.grid<8?beatGrids[s.grid]:(s.grid-7)*bar,at=when
 if(grid){
  const n=Math.ceil((when-1e-8)/grid)
  at+=(n*grid-when)*s.amount/100
  if(grid<1&&Math.abs(n%2)===1)at+=grid*(s.swing-50)/50
 }
 if(s.human)at+=rng()*s.human*tempo/60000
 const notes=selectNotes(p,wall<2?1-yPos(p):p.x,s[w+'st'])
 let power=[p.accent,impact,rng(),.5][s.dynamics]
 let vel=clamp(Math.round((Math.min(s.low,s.high)+power*Math.abs(s.high-s.low))*s[w+'velocity']/100),1,127)
 let duration=s.gateMode===1?s.length/100:lengths[s.gate]
 if(s.gateMode===2)duration*=.3+1.7*impact
 if(s.gateMode>=3)duration=bar*4
 duration*=s[w+'gate']/100*(1+(rng()*2-1)*s.variation/100)
 for(let pitch of notes)pending.push({at,pitch,vel,duration,wall,id,ch:s[w+'channel']})
}
function off(k){
 let e=active.get(k);if(!e)return
 outlet(0,[e.pitch,0,e.ch]);active.delete(k)
 if(clock>e.start)recorded.push({...e,end:clock})
}
function release(){for(const k of active.keys())off(k)}
function stopNotes(){release();pending=[];previous=null;dirty=true}
function notifydeleted(){stopNotes()}
function dispatch(now){
 for(let [k,e] of active)if(e.end<=clock+1e-8)off(k)
 if(!pending.length)return
 const due=pending.filter(e=>e.at<=now+1e-8)
 if(!due.length)return
 pending=pending.filter(e=>e.at>now+1e-8)
 const winners=new Map()
 for(let e of due){
  const k=s.voice_mode?0:e.pitch+128*e.ch
  if(!winners.has(k)||winners.get(k).vel<e.vel)winners.set(k,e)
 }
 if(s.gateMode===3)for(let [k,e] of active)if(due.some(n=>n.id===e.id))off(k)
 const sounding=[]
 for(let e of winners.values()){
  const k=e.pitch+128*e.ch
  if(s.voice_mode)release()
  if(active.has(k)&&s.gateMode===4){active.get(k).end=clock+e.duration;continue}
  off(k);outlet(0,[e.pitch,e.vel,e.ch])
  active.set(k,{...e,start:clock,end:clock+e.duration})
  lastHit=age;particles[e.id].glow=1;flash[e.wall]=.22;sounding.push(e.pitch)
 }
 if(sounding.length)outlet(3,'set',sounding.slice(0,4).map(noteName).join(' '))
}
function noteName(n){return ['C','C#','D','D#','E','F','F#','G','G#','A','A#','B'][n%12]+(Math.floor(n/12)-2)}
const DT=1/480,aspect=77/218
function step(t){
 const auto=intervals[s.auto_scatter]*bar,mut=intervals[s.autoMut]*bar
 if(auto&&age-scatterAt>=auto)scatter()
 if(mut&&age-mutateAt>=mut)mutate()
 if(s.minimum&&age-lastHit>=intervals[s.minimum]*bar&&s.density){
  const p=particles[0];p.u=p.x>.5?1:-1;p.v=0;p.x=p.u>0?.998:.002;lastHit=age
 }
 const rate=.03*2**(s.speed*.055)*(age<burst?s.boost:1)
 const planets=s.planet?world.map(p=>[...spot(p),...p.slice(2)]):[]
 const vertical=s.walls||s.planet||s.collision
 for(let i=0;i<s.density;i++){
  const p=particles[i]
  let ax=0,ay=0
  for(let [x,y,mode,strength,radius] of planets){
   if(!mode)continue
   let dx=x-p.x,dy=(y-p.y)*aspect,a=strength*.01/(.13*(12/radius)+dx*dx+dy*dy)
   if(mode===2)a=-a
   if(mode===3)[dx,dy]=[-dy+.25*dx,dx+.25*dy]
   if(mode===4)a*=1+Math.sin(age*2*Math.PI)
   ax+=dx*a;ay+=dy*a
  }
  if(ax||ay){
   let a=DT*1.8*s.gravity*.01*(age<pull?3:1)/Math.max(1,Math.hypot(ax,ay)/2)
   p.u+=ax*a;p.v+=ay*a;let d=Math.hypot(p.u,p.v)||1;p.u/=d;p.v/=d
  }
  let distance=rate*p.speed*DT
  p.x+=distance*(vertical?p.u:p.u<0?-1:1)
  if(vertical)p.y+=distance*p.v/aspect
  const side=p.x<0||p.x>1,end=p.y<0||p.y>1
  if(side){p.u=-p.u;p.x=p.x<0?-p.x:2-p.x;hit(p,i,p.u>0?0:1,vertical?Math.abs(p.u):1,t)}
  if(end){p.v=-p.v;p.y=p.y<0?-p.y:2-p.y;if(s.walls&&!side)hit(p,i,p.v>0?2:3,Math.abs(p.v),t)}
  if(s.collision)for(let j=0;j<i;j++){
   const q=particles[j],dx=p.x-q.x,dy=(p.y-q.y)*aspect
   if(dx*dx+dy*dy>.00042||dx*(p.u-q.u)+dy*(p.v-q.v)>=0)continue
   if(s.collision===2){[p.reg,q.reg]=[q.reg,p.reg];[p.accent,q.accent]=[q.accent,p.accent]}
   if(s.collision===3)hit(p,i,0,.7,t)
   ;[p.u,q.u]=[q.u,p.u];[p.v,q.v]=[q.v,p.v]
  }
  p.glow=Math.max(0,p.glow-DT*3)
 }
 age+=DT
}
function set_meter(n,d){if(n>0&&d>0){meterNumerator=n;meterDenominator=d;bar=n*4/d}}
function msg_int(v){msg_float(v)}
function msg_float(v){
 if(inlet===1)position=v
 if(inlet===2){
  if(s.clockMode){playing=!!v;return}
  if(playing&&!v){stopNotes();held.clear()}
  if(!playing&&v&&s.pattern_lock)restart_pattern()
  playing=!!v
 }
}
function advance(now){
 if(previous===null||now<previous-1e-6||now-previous>.5){
  if(previous!==null){stopNotes();if(s.pattern_lock)restart_pattern()}
  beat=tick=previous=now;return
 }
 const elapsed=now-previous
 previous=now;beat=now
 if(elapsed<=0)return
 if(freeze||!s.motion||((s.keys===2||s.keys===3)&&!held.size)){tick=now;return}
 clock+=elapsed
 while(tick+DT<=now+1e-9){tick+=DT;step(tick)}
 dispatch(now)
 for(let i=0;i<4;i++)flash[i]=Math.max(0,flash[i]-elapsed)
 while(recorded.length&&(recorded.length>8192||recorded[0].end<clock-Math.max(256,16*bar)))recorded.shift()
}
function initialize(){showScale();dirty=true;render()}
function bang(){
 if(inlet!==0)return
 const now=Date.now()
 if(!s.clockMode&&now-lastTempo>1000&&typeof LiveAPI!=='undefined'){
  lastTempo=now
  try{const t=Number(new LiveAPI('live_set').get('tempo'));if(t>0)tempo=t}catch(e){}
 }
 if(s.clockMode){tempo=s.bpm;advance(beat+Math.min(100,now-(lastPoll||now))*tempo/60000)}
 else if(playing&&position!==null)advance(position)
 lastPoll=now
 if(now-lastFrame>=33){
  if(!lastFrame){showScale();scalePicker.forEach((v,i)=>{if(v<0)outlet(6,'picker','enableitem',i,0)})}
  if(dirty||playing||s.clockMode)render()
  lastFrame=now
 }
}
function phrase(bars){
 const length=bars*bar,end=s.full?clock-((beat%bar+bar)%bar):clock,start=end-length
 if(s.full&&start<-.00001){status('Need more bars');return}
 const notes=[...recorded,...active.values()].filter(e=>e.start<end&&e.end>start).map(e=>{
  let t=Math.max(e.start,start)
  return {pitch:e.pitch,velocity:e.vel,ch:e.ch,start_time:t-start,duration:Math.min(e.end,end)-t}
 }).filter(n=>n.duration>1e-6).sort((a,b)=>a.start_time-b.start_time)
 if(!notes.length){status('No notes yet');return}
 return {notes,length,tempo,meterNumerator,meterDenominator}
}
function capture_phrase(bars){
 let q=phrase(bars);if(!q)return
 try{savePhraseClip(bars,q.length,q.notes.map(({ch,...n})=>n))}
 catch(err){status(String(err.message||err))}
}
function encodeMidi(q){
 const events=[],bytes=[],ppq=960
 const time=Math.round(60000000/q.tempo)
 events.push([0,255,81,3,time>>16&255,time>>8&255,time&255],[0,255,88,4,q.meterNumerator,Math.round(Math.log2(q.meterDenominator)),24,8])
 for(let e of q.notes){
  const start=Math.round(e.start_time*ppq),end=Math.max(start+1,Math.round((e.start_time+e.duration)*ppq))
  events.push([start,143+e.ch,e.pitch,e.velocity],[end,127+e.ch,e.pitch,0])
 }
 events.sort((a,b)=>a[0]-b[0]||(a[1]===255?-1:b[1]===255?1:a[1]-b[1]))
 events.push([Math.max(Math.round(q.length*ppq),events.at(-1)[0]),255,47,0])
 let prev=0
 for(let [t,...data] of events){
  let x=t-prev,d=[x&127];while(x>>=7)d.unshift(128|(x&127))
  bytes.push(...d,...data);prev=t
 }
 let n=bytes.length
 return [77,84,104,100,0,0,0,6,0,0,0,1,3,192,77,84,114,107,n>>>24,n>>>16&255,n>>>8&255,n&255,...bytes]
}
function writeFile(path,data){
 const file=new File(path,'write')
 if(!file.isopen)return status('Cannot write file')
 try{
  file.position=0;file.eof=0
  if(typeof data==='string')file.writestring(data)
  else for(let i=0;i<data.length;i+=512)file.writebytes(data.slice(i,i+512))
  status('Saved')
 }finally{file.close()}
}
function dragged(ok){status(ok?"Drag the floating tile":"Export failed")}
function writemidi(path){if(queuedFile)writeFile(path,encodeMidi(queuedFile))}
function writepreset(path){writeFile(path,JSON.stringify({version:2,s,world,chosen}))}
function readpreset(path){
 let file=new File(path,'read')
 try{
  if(!file.isopen||file.eof>64000)throw Error()
  const x=JSON.parse(file.readstring(file.eof))
  if(x.version!==2||!Array.isArray(x.world)||x.world.length>12||!x.world.every(a=>Array.isArray(a)&&a.length===7&&a.every((v,i)=>Number.isFinite(v)&&v>=[0,0,0,0,2,0,1][i]&&v<=[1,1,4,200,40,45,32][i]))||!Number.isInteger(x.chosen)||x.chosen<0||x.chosen>=names.length)throw Error()
  for(let k of fields)if(!Number.isInteger(x.s[k])||x.s[k]<schema[k][1]||x.s[k]>schema[k][2])throw Error()
  remember();recall(x);status('Loaded')
 }catch(e){status('Invalid preset')}finally{if(file.isopen)file.close()}
}
function render(){
 let bits=0
 for(let e of active.values())bits|=1<<(e.pitch%12)
 const coords=s.planet?world.flatMap(spot):[],pts=[]
 for(let p of particles.slice(0,s.density))pts.push(p.x,yPos(p),p.glow)
 if(dirty)outlet(8,'settings',chosen,selected,+freeze,...fields.map(k=>s[k]),...fields.map(k=>+locks.has(k)),...names.map((_,i)=>+stars.has(i)),...world.flat())
 const roll=[]
 for(let e of [...recorded.slice(-80),...active.values()])if(e.end>=clock-8)roll.push(e.pitch,e.start-clock,Math.min(0,e.end-clock),e.vel,+active.has(e.pitch+128*e.ch))
 outlet(8,'roll',bits,mask(),...roll)
 outlet(8,'frame',clock,tempo,+playing,active.size,history.length,...flash,coords.length,...coords,...pts)
 dirty=false
}
