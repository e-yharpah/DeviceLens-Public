'use strict';
const {execFile}=require('node:child_process');
const readline=require('node:readline');
const path=require('node:path'),fs=require('node:fs');
function inventory(scope){
 if(process.platform!=='win32')throw Error('Windows required');
 const ps=(process.env.PATH||'').split(';').filter(p=>path.isAbsolute(p))
 .map(p=>path.join(p,'pwsh.exe')).find(p=>fs.existsSync(p))
 ||path.join(process.env.SystemRoot,'System32','WindowsPowerShell','v1.0','powershell.exe');
 return new Promise((resolve,reject)=>execFile(ps,['-NoLogo','-NoProfile','-NonInteractive','-File',path.join(__dirname,'Scan.ps1'),'-Scope',scope,'-McpConfirmed'],{windowsHide:true,timeout:90000,maxBuffer:4194304},(err,out)=>{
 try{if(err)throw err;const report=JSON.parse(out.replace(/^\uFEFF/,''));if(report.schema!=='DeviceLens1'||report.scope!==scope)throw Error();resolve(report)}catch{reject(Error('Local inventory unavailable'))}
 }));
}

const tool={name:'inventory_windows',description:'One-time local Windows inventory. Get explicit user consent for the scope first. system returns OS build, network profile and firewall, or interface types and configured settings if unavailable. full also returns desktop program names/versions and running service names or registered names if status unavailable. Data enters the chat.',inputSchema:{type:'object',properties:{scope:{type:'string',enum:['system','full']},consent:{type:'boolean',const:true}},required:['scope','consent'],additionalProperties:false},annotations:{readOnlyHint:true,destructiveHint:false,openWorldHint:false}};
async function handle(q,read=inventory){
const reply={jsonrpc:'2.0',id:q.id},p=q.params||{};
if(q.id===undefined)return;
if(q.method==='initialize')reply.result={protocolVersion:['2025-11-25','2025-06-18','2025-03-26','2024-11-05'].includes(p.protocolVersion)?p.protocolVersion:'2025-06-18',capabilities:{tools:{}},serverInfo:{name:'device-lens-windows',version:'2.2.0'}};
else if(q.method==='ping')reply.result={};
else if(q.method==='tools/list')reply.result={tools:[tool]};
else if(q.method==='tools/call'){
const a=p.arguments||{};
if(p.name!==tool.name||a.consent!==true||!['system','full'].includes(a.scope)||Object.keys(a).length!==2)reply.error={code:-32602,message:'Explicit consent and valid scope required'};
else try{reply.result={content:[{type:'text',text:JSON.stringify(await read(a.scope))}]}}catch{reply.result={isError:true,content:[{type:'text',text:'Inventory failed. Check local Windows permissions.'}]}}
}else reply.error={code:-32601,message:'Unknown method'};
return reply}
module.exports={handle};
if(require.main===module)readline.createInterface({input:process.stdin}).on('line',async line=>{try{const r=await handle(JSON.parse(line));if(r)console.log(JSON.stringify(r))}catch{console.log(JSON.stringify({jsonrpc:'2.0',id:null,error:{code:-32700,message:'Invalid JSON'}}))}});

