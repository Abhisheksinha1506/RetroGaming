Option Explicit

Dim fso, WshShell, scriptFolder, fusionFolder, fusionExe, romFile, srmFile, cmd, file, isExeMode

Set fso = CreateObject("Scripting.FileSystemObject")
Set WshShell = CreateObject("WScript.Shell")

' Detect if running as compiled EXE (Vbs2Exe sets a special environment variable)
On Error Resume Next
isExeMode = (WshShell.Environment("Process")("Vbs2Exe") <> "")
On Error GoTo 0

' Get folder where script or EXE is located
If isExeMode Then
    ' Vbs2Exe sets the current directory to the EXE location
    scriptFolder = fso.GetAbsolutePathName(".")
Else
    scriptFolder = fso.GetParentFolderName(WScript.ScriptFullName)
End If

fusionFolder = fso.BuildPath(scriptFolder, "Fusion364")

If Not fso.FolderExists(fusionFolder) Then
    MsgBox "Fusion folder not found at: " & fusionFolder, vbCritical, "Error"
    WScript.Quit
End If

fusionExe = ""
For Each file In fso.GetFolder(fusionFolder).Files
    If LCase(fso.GetExtensionName(file.Name)) = "exe" And InStr(LCase(file.Name), "fusion") > 0 Then
        fusionExe = file.Path
        Exit For
    End If
Next

If fusionExe = "" Then
    MsgBox "Fusion executable not found in: " & fusionFolder, vbCritical, "Error"
    WScript.Quit
End If

romFile = ""
For Each file In fso.GetFolder(fusionFolder).Files
    If LCase(fso.GetExtensionName(file.Name)) = "smd" Or LCase(fso.GetExtensionName(file.Name)) = "bin" Then
        romFile = file.Path
        Exit For
    End If
Next

If romFile = "" Then
    MsgBox "No ROM file (.smd or .bin) found in: " & fusionFolder, vbCritical, "Error"
    WScript.Quit
End If

srmFile = fso.BuildPath(fusionFolder, fso.GetBaseName(romFile) & ".srm")
If Not fso.FileExists(srmFile) Then
    srmFile = "" ' Optional: could log this
End If

cmd = """" & fusionExe & """ """ & romFile & """"
WshShell.Run cmd, 1, False

Set fso = Nothing
Set WshShell = Nothing