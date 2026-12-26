#Requires AutoHotkey v2.0
#SingleInstance Force
#Include Misc\funcs.ahk
#Include Misc\ui.ahk
#Include Misc\AHKv2-Gdip-master\Gdip_All.ahk

;LoadSettings()
ActivateRoblox()
F1:: {
    ActivateRoblox()
    Sleep(300)
;    PlayFunction()
}
Paused := false
F2:: {
    PauseMacro()
}
F3:: ExitApp()
F4:: Reload
F5:: {
    StatusText("Selecting Mode")
    Sleep(500)
    StatusText("Selecting Story")
    Sleep(500)
    StatusText("Selecting Raid")
    Sleep(500)
    StatusText("Selecting Dimensional Trial")
}