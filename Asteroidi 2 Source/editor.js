mgraphics.init()
mgraphics.relative_coords=0
mgraphics.autofill=0
const g=mgraphics,mint=[.47,.85,.75],paper=[.87,.93,.93],muted=[.57,.67,.71],gold=[1,.77,.43],purple=[.74,.57,.91],coral=[1,.54,.48],ink=[.065,.10,.125],slate=[.14,.20,.23]
let page=0,chosen=0,sel=0,frozen=false,world=[],locks=[],stars=[],dots=[],paths=[],planets=[],notes=[],touch=[],grab=null
let msg='',tempo=120,clock=0,live=0,voices=0,depth=0,bits=0,flash=[],morphValue=0,bankPage=0,favourites=false,wall=0
const s=Object.fromEntries(fields.map(k=>[k,schema[k][3]]))
const groups=['Play','Harmony','Weights','Timing','Motion','Planets','Walls','Library','Capture']
const wallNames=['Left','Right','Top','Bottom']
const send=(...a)=>outlet(0,...a),act=(...a)=>send('act',...a)
const clamp=(x,a,b)=>Math.max(a,Math.min(x,b))
const label=n=>['C','C#','D','D#','E','F','F#','G','G#','A','A#','B'][n%12]+(Math.floor(n/12)-2)
function settings(i,j,f,...a){
 chosen=i;sel=j;frozen=f
 fields.forEach((k,n)=>s[k]=a[n])
 locks=a.slice(fields.length,2*fields.length);stars=a.slice(2*fields.length,2*fields.length+names.length)
 world=a.slice(2*fields.length+names.length);g.redraw()
}
function frame(t,b,r,v,h,...a){
 clock=t;tempo=b;live=r;voices=v;depth=h;flash=a.slice(0,4)
 planets=a.slice(5,5+a[4]);dots=a.slice(5+a[4])
 if(s.motion&&!frozen&&(live||s.clockMode)){
  paths.push(dots);if(paths.length>20)paths.shift()
 }
 g.redraw()
}
let scaleMask=0,zoom=100,popup=null,noticeUntil=0,planetDrag=false
const bg=[.095,.128,.145],line=[.19,.25,.27]
function roll(b,m,...a){bits=b;scaleMask=m;notes=a}
function clipstatus(prefix,...a){notice(a.join(' '))}
function notice(v){msg=String(v);noticeUntil=Date.now()+3200;g.redraw()}
function rect(x,y,w,h,c,a=1){g.set_source_rgba(...c,a);g.rectangle(x,y,w,h);g.fill()}
function dot(x,y,r,c,a=1){g.set_source_rgba(...c,a);g.ellipse(x-r,y-r,2*r,2*r);g.fill()}
function text(v,x,y,c=paper,size=11,center=false){
 g.set_source_rgba(...c,1);g.set_font_size(size)
 if(center)x-=g.text_measure(String(v))[0]/2
 g.move_to(x,y);g.show_text(String(v))
}
function hot(x,y,w,h,fn,drag){touch.push({x,y,w,h,fn,drag})}
function button(v,x,y,w,fn,active=false,h=21,c=mint){
 rect(x,y,w,h,active?c:slate)
 text(v,x+w/2,y+h/2+3.7,active?ink:paper,w<44&&v.length>=6?10:11,true)
 hot(x,y,w,h,fn)
}
function control(name,value,x,y,w,min,max,set,options,locked=false,lock=null,format=null,dial=false){
 const h=dial?47:page===0?26:33,t=(value-min)/(max-min),color=locked?gold:mint
 const valueText=format?format(value):options?options[value]:Math.round(value)
 if(dial){
  const cx=x+w/2,cy=y+31
  text((locked?'* ':'')+name,cx,y+10,locked?gold:paper,10.5,true)
  for(const [amount,c] of [[1,line],[t,color]]){
   g.set_source_rgba(...c,1);g.set_line_width(2.2);g.arc(cx,cy,14,2.4,2.4+4.62*amount);g.stroke()
  }
  text(valueText,cx,cy+4,paper,String(valueText).length>=4?9:10.5,true)
 }else{
  rect(x,y,w,h,slate,.75)
  if(!options)rect(x,y+h-2,w*t,2,color)
  text((locked?'* ':'')+name,x+6,y+(page===0?10:11),locked?gold:muted,10)
  text(valueText,x+6,y+(page===0?22:26),paper,String(valueText).length>12?10:11)
  if(options)text('⌄',x+w-11,y+12,color,11,true)
 }
 hot(x,y,w,h,e=>{
  if(e.shiftKey&&lock){lock();return false}
  if(options&&options.length>2){popup={name,options,value,set};return false}
  act('mark')
  if(options){set(value?0:1);return false}
 },dy=>set(clamp(Math.round(value+dy*Math.max(.2,(max-min)/135)),min,max)))
}
function param(k,x,y,w,dial=false){
 const [name,min,max,d,options]=schema[k],idx=fields.indexOf(k)
 let title=k.startsWith('weight')?label(60+(s.root+Number(k.slice(6)))%12).slice(0,-1)+'  %':name
 let format=k==='pitch'?label:k==='length'?v=>(v/100).toFixed(2)+' beats':k==='spread'?v=>'±'+v:
 ['gravity','hit_chance'].includes(k)?v=>v+'%':null
 if(k==='spread')title='Spread ± st'
 if(k==='length')title='Note length'
 control(title,s[k],x,y,w,min,max,v=>send('put',k,v),options,locks[idx],()=>act('lock',idx),format,dial)
}
function field(w){
 const x=8,y=33,h=98
 rect(x,y,w,h,ink)
 for(let i=1;i<12;i++)rect(x+w*i/12,y,1,h,line,.63)
 for(let i=1;i<5;i++)rect(x,y+h*i/5,w,1,line,.63)
 ;[[x,y,1,h],[x+w-1,y,1,h],[x,y,w,1],[x,y+h-1,w,1]].forEach((a,i)=>rect(...a,flash[i]>0?gold:mint,i<2||s.walls?.73:.18))
 for(let i=0;i<planets.length;i+=2){
  let a=x+w*planets[i],b=y+h*planets[i+1],idx=i/2,c=world[7*idx+2]===2?coral:purple
  dot(a,b,(world[7*idx+4]||12)*.72,c,.2);dot(a,b,idx===sel?7:5,c)
  text(idx+1,a,b+3,ink,9,true)
 }
 for(let i=0;i<dots.length;i+=3){
  let a=x+w*dots[i],b=y+h*dots[i+1]
  for(let j=1;j<=s.trail&&j<=paths.length;j++){
   let old=paths[paths.length-j];if(i>=old.length)break
   let ox=x+w*old[i],oy=y+h*old[i+1]
   if(Math.hypot(a-ox,b-oy)>90)break
   dot(ox,oy,1.3,mint,.5*(1-j/(s.trail+1)))
  }
  dot(a,b,2.8,dots[i+2]>.4?gold:mint)
 }
 function point(e){return [13+(e.clientX-x)*218/w,9+(e.clientY-y)*77/h]}
 hot(x-3,y-3,w+6,h+6,e=>{
  const [a,b]=point(e)
  popup=null
  if(e.contextModifier||e.buttons&2){send('planet_remove',a,b);return false}
  const onPlanet=planets.some((v,i)=>i%2===0&&Math.hypot((a-13)-218*v,(b-9)-77*planets[i+1])<10)
  if(!onPlanet&&(a<16||a>228||b<12||b>83)){page=6;wall=a<16?0:a>228?1:b<12?2:3;return false}
  page=5;planetDrag=true;send('planet_grab',a,b)
 },(_,e)=>send('planet_move',...point(e)))
}
function keyboard(x,y,w,h,all=false){
 const count=all?128:12,bw=w/(all?75:7)
 let n=0
 for(let black=0;black<2;black++){
  n=0
  for(let i=0;i<count;i++){
   const pc=i%12,isBlack=(0x54a>>pc)&1
   if(isBlack===black){
    const a=x+bw*(n-(black?.31:0)),b=bw*(black?.62:1),height=black?h*.61:h
    const lit=all?notes.some((p,j)=>j%5===0&&p===i&&notes[j+4]):bits&(1<<pc)
    const on=!all&&(scaleMask&(1<<((pc-s.root+12)%12)))
    rect(a,y,b-1,height,lit?gold:on?black?[.25,.55,.49]:mint:black?ink:muted)
    if(!all)hot(a,y,b,height,()=>{act('mark');send('toggle_scale_note',pc)})
   }
   if(!isBlack)n++
  }
 }
}
function piano(x,w){
 rect(x,33,w,73,ink)
 for(let i=1;i<8;i++)rect(x+i*w/8,33,1,73,line)
 for(let i=0;i<notes.length;i+=5){
  const [pitch,start,end,v,on]=notes.slice(i,i+5)
  let a=clamp(1+start/8,0,1),b=clamp(1+end/8,0,1)
  rect(x+w*a,clamp(69+(s.pitch-pitch)*1.5,33,103),Math.max(2,w*(b-a)),3,on?gold:mint,.35+v/200)
 }
 keyboard(x,109,w,22,true)
}
function paint(){
 g.select_font_face('Arial');touch=[]
 const X=360+(zoom-100)*1.6,W=984-X,F=X-18
 rect(0,0,992,167,bg)
 text('ASTEROIDI',8,17,mint,16);text('2.0   /   by bassimat',9,27,muted,9)
 button(stars[chosen]?'★':'☆',256,6,22,()=>act('star'),!!stars[chosen],20,gold)
 button(zoom+'%',281,6,X-291,()=>zoom=zoom===120?80:zoom+20,false,20)
 field(F)
 const perf=['Scatter','Restart','Mutate','Reverse',frozen?'Resume':'Freeze','Burst','Undo',s.motion?'Stop':'Play']
 const actions=['scatter','restart','mutate','reverse','freeze','burst','undo','transport']
 let px=8
 const widths=[46,45,46,49,46,36,36,36]
 perf.forEach((v,i)=>{
  let w=widths[i]*(F+2)/340
  button(v,px,139,w-2,()=>act(actions[i]),i===7||i===4&&frozen,22,i===7&&s.motion?gold:mint)
  px+=w
 })
 const col=(W+4)/6,row=(keys,y,n=keys.length)=>keys.forEach((k,i)=>param(k,X+i*(W+4)/n,y,(W+4)/n-4))
 groups.forEach((n,i)=>{
  const w=(W+2)/groups.length,x=X+w*i
  button(n,x,5,w-2,()=>{page=i;popup=null},page===i,21)
 })
 if(popup){
  let {options,name,value,set}=popup
  text(name,X+3,45,mint)
  button('Cancel',X+W-63,30,63,()=>popup=null,false,19)
  const n=Math.ceil(options.length/3),cw=(W+3)/n
  options.forEach((v,i)=>button(v,X+i%n*cw,53+Math.floor(i/n)*27,cw-3,()=>{act('mark');set(i);popup=null},value===i,24))
 }else if(page===0){
  ;['density','pitch','speed','spread','low','high','hit_chance','gravity'].forEach((k,i)=>param(k,X+i*W/8,30,W/8,true))
  row(['walls','root','keys','planet','voice_mode','pitch_source'],79)
  row(['grid','gate','auto_scatter','pattern_lock','collision','chord'],107)
 }else if(page===1){
  row(['root','keys','pitch_source','evolution','voice_mode','chord'],31)
  row(['leading','repeat','maxLeap','octave','dynamics','spread'],66)
  keyboard(X,101,2*col-4,31)
  text('Click keys to edit the scale',X+2*col,114,muted)
  text('Shift-click a control to lock it',X+2*col,128,muted)
  button('Lock scale',X+4*col,105,col-4,()=>act('lock',fields.indexOf('scale')),!!locks[fields.indexOf('scale')])
  button('Lock seed',X+5*col,105,col-4,()=>act('lock',fields.indexOf('pattern_seed')),!!locks[fields.indexOf('pattern_seed')])
 }else if(page===2){
  for(let i=0;i<12;i++)param('weight'+i,X+i%6*col,33+Math.floor(i/6)*36,col-4)
  text('Weights follow the root. Set a note to zero to exclude it.',X,122,muted)
  button('Reset weights',X+W-105,109,105,()=>{act('mark');for(let i=0;i<12;i++)send('put','weight'+i,100)})
 }else if(page===3){
  row(['grid','amount','swing','human','clockMode','bpm'],33)
  row(['gateMode','gate','length','variation','hit_chance','dynamics'],69)
  text('Internal clock runs independently of Live. Stop and Play control this device only.',X,123,muted)
 }else if(page===4){
  row(['walls','planet','gravity','speed','density','trail'],33)
  row(['collision','minimum','mutation','autoMut','auto_scatter','boost'],69)
  text('Burst speeds up particles for one beat. Pull strengthens gravity for one beat.',X,123,muted)
  text(depth+' snapshots',X+W-85,123,mint)
 }else if(page===5){
  const n=world.length/7
  for(let i=0;i<n;i++)button(i+1,X+i*col/2,32,col/2-3,()=>send('orbit',i,-1,0),sel===i,21,purple)
  if(!n)text('Click the field to add a planet.',X,47,mint)
  if(n){
   ;['X %','Y %','Force','Strength %','Radius','Movement %','Period bars'].forEach((k,i)=>{
    const f=i<2?100:1
    control(k,Math.round(world[7*sel+i]*f),X+(i%6)*col,60+Math.floor(i/6)*37,col-4,[0,0,0,0,2,0,1][i],[100,100,4,200,40,45,32][i],
     v=>send('orbit',sel,i,v/f),i===2?['Off','Attract','Repel','Orbit','Pulse']:null)
   })
  }
  param('planet',X+col,97,col-4);param('gravity',X+2*col,97,col-4)
  text('Drag to move. Right-click to remove.',X+3*col,117,muted)
 }else if(page===6){
  wallNames.forEach((v,i)=>button(v,X+i*W/4,33,W/4-3,()=>wall=i,i===wall))
  row(['st','chance','velocity','gate','channel'].map(k=>wallNames[wall]+k).concat('walls'),62)
  text('Zero chance mutes this wall. Transpose applies after scale selection.',X,119,muted)
 }else if(page===7){
  const list=names.map((n,i)=>i).filter(i=>i&&names[i][0]!=='─'&&(!favourites||stars[i]))
  const pages=Math.max(1,Math.ceil(list.length/6))
  bankPage=clamp(bankPage,0,pages-1)
  button('<',X,32,28,()=>bankPage=(bankPage+pages-1)%pages)
  text((bankPage+1)+' / '+pages,X+55,46,paper,11,true)
  button('>',X+82,32,28,()=>bankPage=(bankPage+1)%pages)
  button('Favourites',X+116,32,98,()=>{favourites=!favourites;bankPage=0},favourites)
  button('Save preset',X+W-201,32,98,()=>act('save'))
  button('Load preset',X+W-99,32,99,()=>act('load'))
  if(!list.length)text('Star a preset beside the preset menu to add it here.',X,91,muted)
  list.slice(bankPage*6,bankPage*6+6).forEach((id,i)=>{
   let a=id;while(a>0&&names[a][0]!=='─')a--
   button((stars[id]?'★ ':'')+names[id]+'   /   '+names[a].replaceAll('─',''),X+i%2*(W+4)/2,58+Math.floor(i/2)*25,(W-4)/2,()=>send('factory',id),chosen===id,23)
  })
 }else{
  piano(X,W-223)
  const a=X+W-215
  param('bars',a,32,105);param('full',a+110,32,105)
  button('Session clip',a,70,97,()=>act('clip'))
  button('4 bars',a+101,70,55,()=>send('capture_phrase',4))
  button('8 bars',a+160,70,55,()=>send('capture_phrase',8))
  button('Export .mid',a,95,101,()=>act('midi'))
  button('Drag · macOS',a+105,95,110,()=>act('drag'))
  text('8 beats shown   /   '+clock.toFixed(1)+' recorded',a,130,muted,10)
 }
 g.set_font_size(10)
 const status=Date.now()<noticeUntil?msg:!s.motion?'Stopped':frozen?'Frozen':!live&&!s.clockMode?'Waiting for Live':Math.round(tempo)+' BPM  ·  '+voices+' active'
 let caption=String(status)
 if(Date.now()>=noticeUntil&&(live||s.clockMode)&&s.motion&&!frozen){
  const chord=notes.filter((p,j)=>j%5===0&&notes[j+4]).slice(0,3).map(label)
  if(chord.length)caption=Math.round(tempo)+' BPM  ·  '+chord.join(' ')
 }
 while(caption.length>1&&g.text_measure(caption)[0]>505-X)caption=caption.slice(0,-1)
 text(caption,X,154,muted,10)
 ;['Redo','Pull','Set A','A','B','Set B'].forEach((v,i)=>button(v,[510,550,590,633,686,710][i],141,[37,37,40,22,22,35][i],()=>act(['redo','pull','storeA','A','B','storeB'][i]),false,20))
 rect(656,149,29,3,line);dot(657+morphValue*.27,150,4,mint)
 hot(655,139,31,23,e=>{act('mark');slide(e)},(_,e)=>slide(e))
 text('Seed',747,154,muted,9);text('Scale',832,154,muted,10)
}
function slide(e){morphValue=clamp(Math.round((e.clientX-657)*100/27),0,100);send('morph',morphValue)}
function onpointerdown(raw){
 const e={clientX:raw.clientX,clientY:raw.clientY,shiftKey:raw.shiftKey,buttons:raw.buttons,contextModifier:raw.contextModifier}
 const t=touch.slice().reverse().find(t=>e.clientX>=t.x&&e.clientX<t.x+t.w&&e.clientY>=t.y&&e.clientY<t.y+t.h)
 if(!t)return
 noticeUntil=0
 const ok=t.fn(e)
 grab=ok!==false&&t.drag?{move:t.drag,y:e.clientY}:null;g.redraw()
}
function onpointermove(e){if(grab&&(e.buttons&1)){grab.move(grab.y-e.clientY,e);g.redraw()}}
function onpointerup(){grab=null;if(planetDrag){planetDrag=false;send('planet_release')}}
