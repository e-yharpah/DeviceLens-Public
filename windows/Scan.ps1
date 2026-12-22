param([ValidateSet('system','full')][string]$Scope='system',[switch]$McpConfirmed)
$ErrorActionPreference='Stop'
if(!$McpConfirmed){
 Write-Host 'DeviceLens | One local report. Nothing is uploaded.'
 Write-Host '1  Windows build, connection category or interface types, firewall status or settings'
 Write-Host '2  Also desktop apps and running services (registered services if status unavailable)'
 $choice=Read-Host 'Choose 1 or 2. Enter cancels'
 if($choice -notin '1','2'){return}
 if((Read-Host 'Type YES to save this report locally') -cne 'YES'){return}
 $Scope=if($choice -eq '2'){'full'}else{'system'}
}else{[Console]::OutputEncoding=[Text.UTF8Encoding]::new($false)}
$warnings=New-Object System.Collections.ArrayList
$failed=New-Object System.Collections.ArrayList
$r=[ordered]@{schema='DeviceLens1';scope=$Scope;utc=[datetime]::UtcNow.ToString('o');failed=$failed;warnings=$warnings}
function WarnLens($msg){[void]$warnings.Add($msg)}
function MissLens($key){[void]$failed.Add($key)}
$machine=[Microsoft.Win32.Registry]::LocalMachine
try{
 $v=[Environment]::OSVersion.Version
 $r.os=[ordered]@{Caption='Windows';Version=$v.ToString();BuildNumber=[string]$v.Build}
 $k=$machine.OpenSubKey('SOFTWARE\Microsoft\Windows NT\CurrentVersion')
 if($k){try{
 $build=$k.GetValue('CurrentBuildNumber');if($build){$r.os.BuildNumber=[string]$build;$r.os.Version=$v.Major.ToString()+'.'+$v.Minor+'.'+$build+'.'+$k.GetValue('UBR',0)}
 $r.os.Release=$k.GetValue('DisplayVersion')
 }finally{$k.Close()}}
}catch{if(!$r.os){MissLens 'OS'}else{WarnLens 'OS revision unavailable'}}
try{
 $r.network=@(Get-NetConnectionProfile -ErrorAction Stop | Select-Object @{n='profile';e={[string]$_.NetworkCategory}},@{n='ipv4';e={[string]$_.IPv4Connectivity}},@{n='ipv6';e={[string]$_.IPv6Connectivity}})
 if(!$r.network.Count){throw 'empty'}
}catch{
 WarnLens 'Network profile unavailable. Interface types do not establish internet access.'
 try{$r.interfaces=@([Net.NetworkInformation.NetworkInterface]::GetAllNetworkInterfaces() | Where-Object {$_.OperationalStatus -eq 'Up' -and $_.NetworkInterfaceType -ne 'Loopback'} | ForEach-Object {$_.NetworkInterfaceType.ToString()} | Group-Object | Select-Object Name,Count)}catch{MissLens 'Network'}
}
try{
 $r.firewall=@(Get-NetFirewallProfile -PolicyStore ActiveStore -ErrorAction Stop | Select-Object Name,@{n='enabled';e={[string]$_.Enabled}})
 if(!$r.firewall.Count){throw 'empty'}
}catch{
 WarnLens 'Effective firewall unknown. Local configuration may be overridden.'
 $r.firewallSettings=@(foreach($n in 'DomainProfile','StandardProfile','PublicProfile'){
 try{$k=$machine.OpenSubKey('SYSTEM\CurrentControlSet\Services\SharedAccess\Parameters\FirewallPolicy\'+$n)
 if($k){try{$flag=$k.GetValue('EnableFirewall');if($null -ne $flag){[pscustomobject]@{profile=$n;configured=[bool]$flag}}}finally{$k.Close()}}}catch{}
 })
 if(!$r.firewallSettings.Count){MissLens 'Firewall'}
}
if($Scope -eq 'full'){
 $skipped=0
 $apps=foreach($hive in $machine,[Microsoft.Win32.Registry]::CurrentUser){
 foreach($prefix in 'SOFTWARE','SOFTWARE\WOW6432Node'){
 try{$base=$hive.OpenSubKey($prefix+'\Microsoft\Windows\CurrentVersion\Uninstall')
 if(!$base){continue}
 try{foreach($name in $base.GetSubKeyNames()){
 try{$item=$base.OpenSubKey($name);if(!$item){$skipped++;continue}
 try{$label=$item.GetValue('DisplayName');if($label){[pscustomobject]@{DisplayName=[string]$label;DisplayVersion=[string]$item.GetValue('DisplayVersion')}}}finally{$item.Close()}
 }catch{$skipped++}
 }}finally{$base.Close()}}catch{$skipped++}
 }}
 $r.apps=@($apps|Sort-Object DisplayName,DisplayVersion -Unique)
 if($skipped){WarnLens "Unreadable application keys: $skipped"}
 if(!$r.apps.Count){MissLens 'Programs'}
 try{$r.services=@(Get-Service -ErrorAction Stop|Where-Object Status -eq Running|Select-Object -ExpandProperty Name)
 if(!$r.services.Count){throw 'empty'}
 }catch{
 WarnLens 'Running status unknown. Registered services may be stopped.'
 try{$base=$machine.OpenSubKey('SYSTEM\CurrentControlSet\Services')
 $skipped=0
 try{$r.registeredServices=@(foreach($n in $base.GetSubKeyNames()){
 try{$k=$base.OpenSubKey($n);if(!$k){$skipped++;continue}
 try{if(([int]$k.GetValue('Type',0) -band 48) -ne 0){$n}}finally{$k.Close()}}catch{$skipped++}
 })}finally{$base.Close()}
 if($skipped){WarnLens "Unreadable service keys: $skipped"}
 if(!$r.registeredServices.Count){MissLens 'Services'}
 }catch{MissLens 'Services'}
 }
}
$r.coverage=if($failed.Count -or $warnings.Count){'partial'}else{'complete'}
if($McpConfirmed){$r|ConvertTo-Json -Depth 6 -Compress;return}
$dir=Join-Path $PSScriptRoot 'reports'
[IO.Directory]::CreateDirectory($dir)|Out-Null
$file=Join-Path $dir ('DeviceLens-'+[datetime]::UtcNow.ToString('yyyyMMdd-HHmmss')+'-'+[guid]::NewGuid().ToString('N').Substring(0,6)+'.json')
$r|ConvertTo-Json -Depth 6|Set-Content -LiteralPath $file -Encoding UTF8
Write-Host "Coverage: $($r.coverage). Review before sharing: $file"
foreach($msg in $warnings){Write-Warning $msg}
if($failed.Count){Write-Warning ('Unavailable: '+($failed -join ', '))}

