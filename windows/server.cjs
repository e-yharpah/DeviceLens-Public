'use strict';
const {execFile}=require('node:child_process');
const readline=require('node:readline');
const system=String.raw`
$ErrorActionPreference='Stop'
[Console]::OutputEncoding=[Text.UTF8Encoding]::new($false)
$warnings=New-Object System.Collections.ArrayList
function ReadLocal($key,$fn){try{& $fn}catch{[void]$warnings.Add($key)}}
$r=[ordered]@{schema='DeviceLens1';utc=[datetime]::UtcNow.ToString('o');failed=$warnings}
$r.os=ReadLocal OS {Get-CimInstance Win32_OperatingSystem | Select-Object Caption,Version,BuildNumber}
$r.network=@(ReadLocal Network {Get-NetConnectionProfile | Select-Object @{n='profile';e={[string]$_.NetworkCategory}},@{n='ipv4';e={[string]$_.IPv4Connectivity}},@{n='ipv6';e={[string]$_.IPv6Connectivity}}})
$r.firewall=@(ReadLocal Firewall {Get-NetFirewallProfile -PolicyStore ActiveStore | Select-Object Name,@{n='enabled';e={[string]$_.Enabled}}})
`;
const full=String.raw`
$r.apps=@(ReadLocal Programs {
foreach($root in 'HKLM:\SOFTWARE','HKLM:\SOFTWARE\WOW6432Node','HKCU:\SOFTWARE'){
$p="$root\Microsoft\Windows\CurrentVersion\Uninstall"
if(Test-Path $p){Get-ItemProperty "$p\*" | Where-Object DisplayName | Select-Object DisplayName,DisplayVersion}
}} | Sort-Object DisplayName,DisplayVersion -Unique)
$r.services=@(ReadLocal Services {Get-Service | Where-Object Status -eq Running | Select-Object -ExpandProperty Name})
`;
function inventory(scope){
if(process.platform!=='win32')throw Error('Windows required');
return new Promise((resolve,reject)=>execFile(require('node:path').win32.join(process.env.SystemRoot,'System32','WindowsPowerShell','v1.0','powershell.exe'),['-NoProfile','-NonInteractive','-Command',system+(scope==='full'?full:'')+'\n$r|ConvertTo-Json -Depth 5 -Compress'],{windowsHide:true,timeout:60000,maxBuffer:4194304},(err,out)=>{
try{if(err)throw err;resolve(JSON.parse(out.replace(/^\uFEFF/,'')))}catch{reject(Error('Local inventory unavailable'))}
}))}
const tool={name:'inventory_windows',description:'One-time local Windows inventory. Get explicit user consent for the scope first. system returns OS build, connection category and firewall status. full also returns desktop program names/versions and running service names. Data enters the chat.',inputSchema:{type:'object',properties:{scope:{type:'string',enum:['system','full']},consent:{type:'boolean',const:true}},required:['scope','consent'],additionalProperties:false},annotations:{readOnlyHint:true,destructiveHint:false,openWorldHint:false}};
async function handle(q,read=inventory){
const reply={jsonrpc:'2.0',id:q.id},p=q.params||{};
if(q.id===undefined)return;
if(q.method==='initialize')reply.result={protocolVersion:['2025-11-25','2025-06-18','2025-03-26','2024-11-05'].includes(p.protocolVersion)?p.protocolVersion:'2025-06-18',capabilities:{tools:{}},serverInfo:{name:'device-lens-windows',version:'2.1.0'}};
else if(q.method==='ping')reply.result={};
else if(q.method==='tools/list')reply.result={tools:[tool]};
else if(q.method==='tools/call'){
const a=p.arguments||{};
if(p.name!==tool.name||a.consent!==true||!['system','full'].includes(a.scope)||Object.keys(a).length!==2)reply.error={code:-32602,message:'Explicit consent and valid scope required'};
else try{reply.result={content:[{type:'text',text:JSON.stringify(await read(a.scope))}]}}catch{reply.result={isError:true,content:[{type:'text',text:'Inventory failed. Check local Windows permissions.'}]}}
}else reply.error={code:-32601,message:'Unknown method'};
return reply}
module.exports={handle,system,full};
if(require.main===module)readline.createInterface({input:process.stdin}).on('line',async line=>{try{const r=await handle(JSON.parse(line));if(r)console.log(JSON.stringify(r))}catch{console.log(JSON.stringify({jsonrpc:'2.0',id:null,error:{code:-32700,message:'Invalid JSON'}}))}});
