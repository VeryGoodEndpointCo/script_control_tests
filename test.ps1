# Script control test: PowerShell (.ps1)
# Harmless. If it runs, it prints a message and adds one line to %TEMP%\script-control-tests.log.
# If application control is working, it is blocked before any of this happens.
$log = Join-Path $env:TEMP 'script-control-tests.log'
$line = '{0}  PS1  RAN  (PowerShell {1}, language mode: {2})' -f (Get-Date -Format 's'), $PSVersionTable.PSVersion, $ExecutionContext.SessionState.LanguageMode
Add-Content -Path $log -Value $line
Write-Host 'SCRIPT CONTROL TEST: PS1 RAN - application control did NOT block this script.' -ForegroundColor Red
Write-Host "Language mode: $($ExecutionContext.SessionState.LanguageMode)"
Write-Host "Logged to $log"
