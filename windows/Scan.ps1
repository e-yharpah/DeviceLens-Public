$ErrorActionPreference='Stop'
Write-Host 'DeviceLens | Optional one-time inventory. Local JSON only.'
Write-Host '1  Windows build, connection category and firewall status'
Write-Host '2  All of 1 plus registered desktop programs and running services'
$choice=Read-Host 'Choose 1 or 2. Enter cancels'
if($choice -notin '1','2'){return}
if((Read-Host 'Type YES to save this inventory in the reports folder') -cne 'YES'){return}

$ErrorActionPreference='Stop'

$warnings=New-Object System.Collections.ArrayList
function ReadLocal($key,$fn){try{& $fn}catch{[void]$warnings.Add($key)}}
$r=[ordered]@{schema='DeviceLens1';utc=[datetime]::UtcNow.ToString('o');failed=$warnings}
$r.os=ReadLocal OS {Get-CimInstance Win32_OperatingSystem | Select-Object Caption,Version,BuildNumber}
$r.network=@(ReadLocal Network {Get-NetConnectionProfile | Select-Object @{n='profile';e={[string]$_.NetworkCategory}},@{n='ipv4';e={[string]$_.IPv4Connectivity}},@{n='ipv6';e={[string]$_.IPv6Connectivity}}})
$r.firewall=@(ReadLocal Firewall {Get-NetFirewallProfile -PolicyStore ActiveStore | Select-Object Name,@{n='enabled';e={[string]$_.Enabled}}})

if($choice -eq '2'){

$r.apps=@(ReadLocal Programs {
foreach($root in 'HKLM:\SOFTWARE','HKLM:\SOFTWARE\WOW6432Node','HKCU:\SOFTWARE'){
$p="$root\Microsoft\Windows\CurrentVersion\Uninstall"
if(Test-Path $p){Get-ItemProperty "$p\*" | Where-Object DisplayName | Select-Object DisplayName,DisplayVersion}
}} | Sort-Object DisplayName,DisplayVersion -Unique)
$r.services=@(ReadLocal Services {Get-Service | Where-Object Status -eq Running | Select-Object -ExpandProperty Name})

}

$dir=Join-Path $PSScriptRoot 'reports'
[IO.Directory]::CreateDirectory($dir) | Out-Null
$file=Join-Path $dir ('DeviceLens-'+[datetime]::UtcNow.ToString('yyyyMMdd-HHmmss')+'-'+[guid]::NewGuid().ToString('N').Substring(0,6)+'.json')
$r | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath $file -Encoding UTF8
Write-Host "Review and redact before sharing: $file"
if($warnings.Count){Write-Warning ($warnings -join ', ')}
