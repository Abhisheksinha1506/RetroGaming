Option Explicit

Dim shell, fso, baseFolder, batFile
Set shell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")

On Error Resume Next

' Try to get the folder where the script file is located (works in .vbs)
baseFolder = fso.GetParentFolderName(WScript.ScriptFullName)

If Err.Number <> 0 Then
    ' If that fails (in compiled EXE), get the current directory instead
    Err.Clear
    baseFolder = fso.GetAbsolutePathName(".")
End If

On Error GoTo 0

batFile = baseFolder & "\code\sonic.bat"

If Not fso.FileExists(batFile) Then
    MsgBox "Missing file: " & batFile, vbCritical, "Launch Error"
    WScript.Quit
End If

shell.CurrentDirectory = baseFolder & "\code"
shell.Run """" & batFile & """", 1, False
