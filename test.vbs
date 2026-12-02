' Script control test: VBScript (.vbs)
' Harmless. If it runs, it shows a message and adds one line to %TEMP%\script-control-tests.log.
' If application control is working, it is blocked before any of this happens.
Function Pad(n)
    Pad = Right("0" & n, 2)
End Function
Dim t, stamp, sh, fso, logPath, f
t = Now
stamp = Year(t) & "-" & Pad(Month(t)) & "-" & Pad(Day(t)) & "T" & Pad(Hour(t)) & ":" & Pad(Minute(t)) & ":" & Pad(Second(t))
Set sh = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
logPath = sh.ExpandEnvironmentStrings("%TEMP%") & "\script-control-tests.log"
Set f = fso.OpenTextFile(logPath, 8, True)
f.WriteLine stamp & "  VBS  RAN  (host: " & WScript.FullName & ")"
f.Close
WScript.Echo "SCRIPT CONTROL TEST: VBS RAN - application control did NOT block this script." & vbCrLf & "Logged to " & logPath
