' Runs start-till.cmd completely silently - no black console window
' flashes up, just the till screen opens. Double-click this instead
' of the .cmd file if you want a cleaner launch (e.g. for a desktop
' icon or a shortcut in the Startup folder).
Set fso = CreateObject("Scripting.FileSystemObject")
scriptDir = fso.GetParentFolderName(WScript.ScriptFullName)
cmdPath = scriptDir & "\start-till.cmd"
Set shell = CreateObject("WScript.Shell")
shell.Run """" & cmdPath & """", 0, False
