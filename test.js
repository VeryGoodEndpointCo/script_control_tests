// Script control test: JScript (.js), run by Windows Script Host
// Harmless. If it runs, it shows a message and adds one line to %TEMP%\script-control-tests.log.
// If application control is working, it is blocked before any of this happens.
function pad(n) { return (n < 10 ? "0" : "") + n; }
var d = new Date();
var stamp = d.getFullYear() + "-" + pad(d.getMonth() + 1) + "-" + pad(d.getDate()) + "T" + pad(d.getHours()) + ":" + pad(d.getMinutes()) + ":" + pad(d.getSeconds());
var sh = new ActiveXObject("WScript.Shell");
var fso = new ActiveXObject("Scripting.FileSystemObject");
var logPath = sh.ExpandEnvironmentStrings("%TEMP%") + "\\script-control-tests.log";
var f = fso.OpenTextFile(logPath, 8, true);
f.WriteLine(stamp + "  JS   RAN  (host: " + WScript.FullName + ")");
f.Close();
WScript.Echo("SCRIPT CONTROL TEST: JS RAN - application control did NOT block this script.\r\nLogged to " + logPath);
