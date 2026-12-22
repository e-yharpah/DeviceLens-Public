@echo off
setlocal
set "PS=%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe"
for %%P in (pwsh.exe) do if not "%%~$PATH:P"=="" set "PS=%%~$PATH:P"
"%PS%" -NoLogo -NoProfile -File "%~dp0Scan.ps1"
set "rc=%errorlevel%"
if not "%rc%"=="0" echo Scan failed. Check your PowerShell policy. Do not bypass it.
pause
exit /b %rc%
