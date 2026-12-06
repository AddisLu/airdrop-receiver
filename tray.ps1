# 傳到電腦 system tray, run through PowerShell instead of AirDropReceiver.exe.
# Windows 11 Smart App Control blocks a locally compiled, unsigned exe, but lets the signed
# powershell.exe compile Tray.cs in memory (the same way server.ps1 loads Receiver.cs).
#   powershell -WindowStyle Hidden -File tray.ps1            tray icon (Startup folder shortcut)
#   powershell -WindowStyle Hidden -File tray.ps1 --send ... Explorer's 傳送到 → iPhone
$ErrorActionPreference = 'Stop'
$AppDir = $PSScriptRoot
try {
    Add-Type -ReferencedAssemblies System.Windows.Forms, System.Drawing, System.Web.Extensions, `
        System.IO.Compression, System.IO.Compression.FileSystem `
        -TypeDefinition ([IO.File]::ReadAllText((Join-Path $AppDir 'Tray.cs')))
    [Program]::AppDir = $AppDir.TrimEnd('\') + '\'
    [Program]::Main([string[]]$args)
} catch {
    Add-Type -AssemblyName System.Windows.Forms
    [System.Windows.Forms.MessageBox]::Show("傳到電腦的系統匣程式無法啟動：`n$($_.Exception.Message)", '傳到電腦') | Out-Null
    exit 1
}
