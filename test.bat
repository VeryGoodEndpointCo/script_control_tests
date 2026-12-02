@echo off
rem Script control test: batch file (.bat)
rem Harmless. If it runs, it prints a message and adds one line to %TEMP%\script-control-tests.log.
rem If application control is working, it is blocked before any of this happens.
set "LOG=%TEMP%\script-control-tests.log"
>>"%LOG%" echo %DATE% %TIME%  BAT  RAN  (host: %COMSPEC%)
echo SCRIPT CONTROL TEST: BAT RAN - application control did NOT block this script.
echo Logged to %LOG%
pause
