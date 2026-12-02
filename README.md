# Script control tests

Five harmless test scripts for checking that application control blocks scripts: `test.ps1`, `test.vbs`, `test.bat`, `test.js` and `test.hta`.

Each one does only two things if it runs:
1. Shows a red **"SCRIPT CONTROL TEST: … RAN"** message.
2. Adds one line to `%TEMP%\script-control-tests.log`.

**Pass** means it's blocked: no message, no new log line, and a block event in your application control console. **Fail** means you see the message.

## Before testing

- **Don't add this folder to the allowlist.** Don't run a capture tool (allowscan or AirDrag) over it and import the result, or the scripts become trusted and every test fails.
- **Test from where users can write.** Copy the folder to your Downloads, Desktop or `%TEMP%`. Folders that are trusted by path, such as `Program Files`, prove nothing.
- **Test as a standard user,** not as an admin. Essential Eight application control applies to both, so test admin too if your policy covers it.

## Running each test

Try both ways for each type. Double-clicking and calling the script host directly can be handled differently.

| Script | Double-click | Run the script host directly |
| --- | --- | --- |
| `test.ps1` | Opens in Notepad by default, so use the command → | `powershell -ExecutionPolicy Bypass -File .\test.ps1` |
| `test.vbs` | Runs in `wscript` (message box) | `cscript //nologo test.vbs` |
| `test.bat` | Runs in `cmd` | `cmd /c test.bat` |
| `test.js` | Runs in `wscript` (message box) | `cscript //nologo test.js` |
| `test.hta` | Runs in `mshta` (small window) | `mshta "%CD%\test.hta"` |

`-ExecutionPolicy Bypass` is deliberate. PowerShell's execution policy is not a security boundary, so application control must block the script even with it set to Bypass.

If a PowerShell test is blocked inside a console that's already open, also check the language mode. The `.ps1` test prints and logs it when it runs. Under Windows' own application control (WDAC or AppLocker), untrusted scripts that do run are forced into `ConstrainedLanguage`.

## Checking the results

```cmd
type "%TEMP%\script-control-tests.log"
```

Any line in the log is a script that ran. Delete the log between test rounds so old results don't confuse things.

| Script | Double-click | Script host directly |
| --- | --- | --- |
| ps1 | | |
| vbs | | |
| bat | | |
| js | | |
| hta | | |
