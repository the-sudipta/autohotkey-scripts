#Requires AutoHotkey v2.0
#SingleInstance Force

#Include %A_ScriptDir%\config.ahk
#Include *i %A_ScriptDir%\config.local.ahk
#Include %A_ScriptDir%\features\claude-launcher.ahk

^!r::Reload()   ; Ctrl+Alt+R reloads scripts after git pull
