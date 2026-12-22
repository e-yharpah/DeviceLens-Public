@echo off
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -File "%~dp0Scan.ps1"
if errorlevel 1 echo Check Windows PowerShell permissions. Do not bypass policy.
pause
