const fs=require('fs');
const f=process.argv[2];
const lines=fs.readFileSync(f,'utf8').split('\n').filter(Boolean);
function trunc(s,n=420){s=String(s).replace(/\s+/g,' ');return s.length>n?s.slice(0,n)+'...<+'+s.length+'>':s;}
let pendingUse=null;
for(const l of lines){
  let e; try{e=JSON.parse(l)}catch(err){console.log('NONJSON '+trunc(l,200));continue;}
  if(e.type==='system'&&e.subtype==='init'){console.log('INIT permMode='+e.permissionMode+' hasNotebookEdit='+(e.tools||[]).includes('NotebookEdit')+' hasPowerShell='+(e.tools||[]).includes('PowerShell')+' nTools='+(e.tools||[]).length);}
  else if(e.type==='assistant'){
    const c=(e.message&&e.message.content)||[];
    let anyTool=false;
    for(const b of c){
      if(b.type==='tool_use'){anyTool=true; console.log('CALL '+b.name+' '+trunc(JSON.stringify(b.input||{}),400));}
      else if(b.type==='text' && !anyTool) console.log('TEXT '+trunc(b.text||'',200));
    }
  }
  else if(e.type==='user'){
    const c=(e.message&&e.message.content)||[];
    if(typeof c==='string') console.log('USER '+trunc(c,200));
    else for(const b of c){
      if(b.type==='tool_result'){let cc=b.content; if(Array.isArray(cc)) cc=cc.map(x=>x.text||JSON.stringify(x)).join(' '); console.log('RESULT err='+!!b.is_error+' '+trunc(cc,420));}
    }
  }
  else if(e.type==='result'){console.log('FINAL subtype='+e.subtype+' is_error='+e.is_error+' result='+trunc(e.result,300));}
}
