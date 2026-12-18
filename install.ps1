param(
    [string]$InstallDir = "$env:LOCALAPPDATA\Programs\AutoHotkey"
)
$ErrorActionPreference = 'Stop'
$RepoDir    = $PSScriptRoot
$MainScript = Join-Path $RepoDir 'main.ahk'
$AhkExe     = Join-Path $InstallDir 'AutoHotkey64.exe'
$ZipUrl     = 'https://www.autohotkey.com/download/ahk-v2.zip'

# Stops our running AHK so its files can be replaced
function Stop-RunningAhk {
    Get-Process AutoHotkey64 -ErrorAction SilentlyContinue |
        Where-Object { $_.Path -eq $AhkExe } | Stop-Process -Force
}

# Downloads the portable zip and extracts it into $InstallDir
function Install-PortableAhk {
    New-Item -ItemType Directory -Force $InstallDir | Out-Null
    $zip = Join-Path $InstallDir 'ahk-v2.zip'
    Invoke-WebRequest $ZipUrl -OutFile $zip
    Expand-Archive $zip -DestinationPath $InstallDir -Force
    Remove-Item $zip
}

# Adds $InstallDir to the user PATH if missing
function Add-ToUserPath {
    $path = [Environment]::GetEnvironmentVariable('Path', 'User')
    if (($path -split ';') -notcontains $InstallDir) {
        [Environment]::SetEnvironmentVariable('Path', "$path;$InstallDir", 'User')
    }
}

# Creates a Startup shortcut: AutoHotkey64.exe "<repo>\main.ahk"
function New-StartupShortcut {
    $startup = [Environment]::GetFolderPath('Startup')
    $lnk = (New-Object -ComObject WScript.Shell).CreateShortcut("$startup\AHK Scripts.lnk")
    $lnk.TargetPath       = $AhkExe
    $lnk.Arguments        = "`"$MainScript`""
    $lnk.WorkingDirectory = $RepoDir
    $lnk.Save()
}

# Creates config.local.ahk from the example if it does not exist
function New-LocalConfig {
    $local = Join-Path $RepoDir 'config.local.ahk'
    if (-not (Test-Path $local)) {
        Copy-Item (Join-Path $RepoDir 'config.local.example.ahk') $local
    }
}

Stop-RunningAhk
Install-PortableAhk
Add-ToUserPath
New-LocalConfig
New-StartupShortcut
Write-Host "AutoHotkey $((Get-Item $AhkExe).VersionInfo.FileVersion) ready at $InstallDir"
Start-Process $AhkExe "`"$MainScript`""
