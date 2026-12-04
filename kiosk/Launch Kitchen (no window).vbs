' Runs start-kitchen.cmd completely silently - no black console
' window flashes up, just the kitchen screen opens.
Set fso = CreateObject("Scripting.FileSystemObject")
scriptDir = fso.GetParentFolderName(WScript.ScriptFullName)
cmdPath = scriptDir & "\start-kitchen.cmd"
Set shell = CreateObject("WScript.Shell")
shell.Run """" & cmdPath & """", 0, False
