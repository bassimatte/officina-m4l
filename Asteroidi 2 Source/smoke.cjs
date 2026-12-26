// Isolate the Max runtime check from any open Live set.
const fs=require("fs"),dir=process.argv[2]
if(!/^\/private\/tmp\/asteroidi-test\.\w+$/.test(dir))throw Error('Use an empty temporary test directory')
const patch=JSON.parse(fs.readFileSync(__dirname+'/../Asteroidi 2.0.amxd').subarray(32,-1))
const p=patch.patcher
delete p.project
const b=p.boxes.map(x=>x.box),core=b.find(x=>x.code)
p.lines=p.lines.filter(x=>x.patchline.destination[0]!=='obj-45')
core.code+='\nfunction probe(){try{factory(2);render();for(let i=0;i<500;i++)advance(i/100);writeFile("'+dir+'/result.txt",JSON.stringify({motion:s.motion,name:names[chosen],notes:recorded.length}));stopNotes();const folder="'+dir+'/";writepreset(folder+"sample.json");readpreset(folder+"sample.json");queuedFile=phrase(1);writemidi(folder+"sample.mid");render()}catch(e){post(String(e))}}'
let last='obj-5'
for(const [id,maxclass,text] of [['probe','message','probe'],['delay','newobj','delay 1500'],['start','newobj','loadbang']]){
 p.boxes.push({box:{id,maxclass,text,numinlets:1,numoutlets:1,patching_rect:[0,0,90,20]}})
 p.lines.push({patchline:{source:[id,0],destination:[last,0]}});last=id
}

fs.writeFileSync(dir+'/test.maxpat',JSON.stringify(patch))
