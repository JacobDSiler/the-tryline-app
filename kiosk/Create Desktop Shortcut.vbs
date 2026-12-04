' Double-click this once to put a single, properly-branded shortcut on the
' Desktop for the Staff Till screen - no manual "Change Icon" fiddling.
' Safe to run again later (e.g. after moving this folder) to recreate it.
Set fso = CreateObject("Scripting.FileSystemObject")
scriptDir = fso.GetParentFolderName(WScript.ScriptFullName)
appDir = fso.GetParentFolderName(scriptDir)

Set WshShell = CreateObject("WScript.Shell")
desktop = WshShell.SpecialFolders("Desktop")

Set lnk = WshShell.CreateShortcut(desktop & "\The Tryline Till.lnk")
lnk.TargetPath = scriptDir & "\Launch Till (no window).vbs"
lnk.WorkingDirectory = scriptDir
lnk.IconLocation = appDir & "\icons\tryline.ico"
lnk.Description = "The Tryline - Staff Till (silent kiosk printing)"
lnk.Save

MsgBox "Done - ""The Tryline Till"" shortcut is now on the Desktop, with the proper icon." & vbCrLf & vbCrLf & "You can drag that shortcut onto the taskbar or into shell:startup. Just don't delete or move this kiosk folder afterwards - the shortcut points into it, so if you want everything tucked away, move this whole project folder (kiosk included) somewhere quieter FIRST, then run this script again from its new location.", 64, "The Tryline"
