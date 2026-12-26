#Requires AutoHotkey v2.0

roblox := "ahk_exe RobloxPlayerBeta.exe"

ActivateRoblox() {
    if !WinExist(roblox) {
;        MsgBox("Roblox Not Found!", "Error!", "4096")
    } else {
        WinActivate(roblox)
        WinGetPos(&x, &y, &w, &h, UImain)
        WinMove(x, y + 10, 800, 600, roblox)
    }
}

AttachRoblox() {
    global paused
    PostMessage(0xA1, 2)
    Sleep 1
    if (!paused && WinExist(roblox)) {
        WinGetPos(&x, &y, &w, &h, UImain)
        WinActivate(roblox)
        WinMove(X, Y + 10, 800, 600, roblox)
    }
}

PauseMacro(*) {
    if !WinExist(roblox) {
        return
    }
    static paused := false
    paused := !paused
    Pause paused
;    StatusText.Text := paused ? "> Paused" : "> Resumed"
}

Wiggle1(x, y) {
    MouseMove(x, y)
    Sleep(300)
    MouseMove(1, 1, 5, "R")
    Sleep(300)
    MouseMove(-1, -1, 5, "R")
    Sleep(300)
    Click
}

ClickV2(x, y) {
    MouseMove(x, y)
    Sleep(400)
    Click()
}

ClickV3(x, y, wait) {
    Sleep(wait)
    MouseMove(x, y)
    Sleep(400)
    Click()
}

PixelSearch5(color, x1, y1, x2, y2, variation) {
    global foundX, foundY
    if PixelSearch(&foundX, &foundY, x1, y1, x2, y2, color, variation) {
        return [foundX, foundY]
    }
    return false
}