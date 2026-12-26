#Requires AutoHotkey v2.0

MacroTitle := "???"
MacroVersion := "v1.0.0"

Uibackcolor        := "0x1A1A1A"
UiDragBar          := "0x232323"
UiPanelbackcolor   := "0x232323"
UiPaneloutline     := "0x2C2C2C"
UiPanelbackcolorFF := "0xFF232323"
UiPaneloutlineFF   := "0xFF2C2C2C"
GamesCount := "6767"

UImain := Gui("+AlwaysOnTop -Caption", "SzymsX Macros")
UImain.Show("w1200 h810")

; rounded corner
WinSetRegion("0-0 w1200 h810 R20-20", UImain.Hwnd)

; roblox transparent 
UImain.Add("Progress", "x5 y40 w805 h600 -Theme c0x393319 Background0x0d1115", 100) ; | makes hole for roblox window to fit with transparent color
WinSetTransColor "0x393319 255", "SzymsX Macros" ;  

UImain.BackColor := Uibackcolor

; Title
UImain.Add("Text", "x0 y0 h40 w1200 Background" . UiDragBar)
TitleText := UImain.Add("Text", "x15 y3 h27 w500 Background" . UiDragBar, "SzymsX " MacroTitle " Macro " MacroVersion)
TitleText.SetFont("s15 w700 cwhite", "Segoe UI")

WindowDrag := UImain.Add("Text", "x0 y0 w1160 h40")
WindowDrag.OnEvent("Click",  (*) => AttachRoblox())

CloseButton := UImain.Add("Text", "x1165 y4 w60 h25 Background" . UiDragBar, "X")
CloseButton.SetFont("c0xFFFFFF s16 w700", "Segoe UI")
CloseButton.OnEvent("Click", (*) => ExitApp())

; Controls
; Starts Gdi+
If !pToken := Gdip_Startup()
{
	MsgBox "Gdiplus failed to start. Please ensure you have gdiplus on your system"
	ExitApp
}
OnExit ExitFunc

Width := 1920, Height := 1080 ; UI res

hwnd1 := WinExist(UImain) ; Get a handle to this window we have created in order to update it later

hdc := GetDC(hwnd1) ; Get the device context of the window itself, so anything we draw with Gdip+

G := Gdip_GraphicsFromHDC(hdc) ; Get a pointer to the graphics of the window's DC, for use with drawing functions

Gdip_SetSmoothingMode(G, 4) ; Set the smoothing mode to antialias = 4 to make shapes appear smother (only used for vector drawing and filling)

CreatePanel(BackColor, OutlineColor, x, y, w, h, r) {
   pBrush := Gdip_BrushCreateSolid(BackColor)
   pPen   := Gdip_CreatePen(OutlineColor, 2)

   Gdip_FillRoundedRectangle(G, pBrush, x, y, w, h, r)
   Gdip_DrawRoundedRectangle(G, pPen, x, y, w, h, r)

   Gdip_DeleteBrush(pBrush)
   Gdip_DeletePen(pPen)
}

ControlsPanel   := CreatePanel(UiPanelbackcolorFF, UiPaneloutlineFF, 15,  660, 200, 140, 20)
MapDisplayPanel := CreatePanel(UiPanelbackcolorFF, UiPaneloutlineFF, 235, 660, 200, 140, 20)
ModesPanel      := CreatePanel(UiPanelbackcolorFF, UiPaneloutlineFF, 455, 660, 200, 140, 20)
StatusPanel     := CreatePanel(UiPanelbackcolorFF, UiPaneloutlineFF, 680, 660, 240, 140, 20)
SettingsPanel   := CreatePanel(UiPanelbackcolorFF, UiPaneloutlineFF, 950, 660, 200, 140, 20)
BigLeftPanel    := CreatePanel(UiPanelbackcolorFF, UiPaneloutlineFF, 822, 51, 360, 587, 20)

ReleaseDC(hdc, hwnd1) ; Release the window's DC back to the system (GetDC's handle must be released

Gdip_DeleteGraphics(G) ; The graphics may now be deleted

ExitFunc(ExitReason, ExitCode)
{
   global
   ; gdi+ may now be shutdown on exiting the program
   Gdip_Shutdown(pToken)
}

; Controls UI controls
UImain.SetFont("c0xFFFFFF s10 w700", "Segoe UI")

UImain.Add("Text", "x80 y665 w70 h20 vControlsCaption Background" . UiPanelbackcolor, "Controls")
UImain["ControlsCaption"].SetFont("c0xFFFFFF s13 w700", "Segoe UI")
UImain.Add("Text", "x35 y690 w160 h2 Background0xFFFFFF vControlsCaptionDivider")

UImain.Add("Text", "x39  y707  Background" . UiPanelbackcolor,  "Start     F1")
UImain.Add("Text", "x39  y736  Background" . UiPanelbackcolor,  "Pause   F2")
UImain.Add("Text", "x39  y766  Background" . UiPanelbackcolor,  "Stop     F3")
UImain.Add("Text", "x124 y707  Background" . UiPanelbackcolor,  "Restart   F4")
UImain.Add("Text", "x124 y736  Background" . UiPanelbackcolor,  "Zoom     F5")

; Mode Display 
UImain.Add("Text", "x312 y665 w70 h20 vModeDisplayCaption Background" . UiPanelbackcolor, "Mode")
UImain.Add("Text", "x254 y690 w160 h2 Background0xFFFFFF vModeDisplayCaptionDivider")
UImain["ModeDisplayCaption"].SetFont("c0xFFFFFF s13 w700", "Segoe UI")

UImain.Add("Text", "x315 y705 vSelectedModeDisplay Background" . UiPanelbackcolor, "Lobby")
UImain.Add("Text", "x281 y730 vSelectedStageDisplay Background" . UiPanelbackcolor, "Waiting for Start...")
UImain.Add("Text", "x280 y755 vStageCountDisplay Background" . UiPanelbackcolor, "Stage Count: " . GamesCount)

; Modes Dropdownlists
UImain.Add("Text", "x505 y665 w100 h35 vModesCaption Background" . UiPanelbackcolor, "Select Mode")
UImain.Add("Text", "x475 y692 w160 h2 Background0xFFFFFF vModesCaptionDivider")
UImain["ModesCaption"].SetFont("c0xFFFFFF s13 w700", "Segoe UI")

UImain.SetFont("s8")
UImain.Add("DDL", "x473 y705 w70 vSelectedMode", ["Modes"])
UImain.Add("DDL", "x473 y735 w70 vSelectedStage", ["Stages"])
UImain.Add("DDL", "x473 y765 w70 vSelectedAct", ["Acts"])
UImain.Add("DDL", "x566 y705 w70 vSelectedDifficulty", ["Difficulty"])

UImain.Add("Text", "x473 y724 w163 h71 Background" . UiPanelbackcolor) ; removed boxes under ddls above ^

; Status Panel
UImain.Add("Text", "x773 y665 w70 h20 vStatusCaption Background" . UiPanelbackcolor, "Status")
UImain.Add("Text", "x700 y690 w200 h2 Background0xFFFFFF vStatusCaptionDivider")
UImain["StatusCaption"].SetFont("c0xFFFFFF s13 w700", "Segoe UI")

UImain.SetFont("s10")
StatusBox := UImain.Add("Edit", "x690 y698 w219 h89 ReadOnly VScroll -E0x200 Background" . UiPanelbackcolor, "")

; StatusText(text) {
;     global StatusBox
 
;     timestamp := "[" A_Hour ":" A_Min ":" A_Sec "] "
;     current := StatusBox.Value
 
;     if (current = "") {
;         StatusBox.Value := "> " timestamp text
;     } else {
;         if (SubStr(current, 1, 2) = "> ")
;             current := SubStr(current, 3)
 
;         StatusBox.Value := "> " timestamp text "`r`n" current
;     }
 
;     StatusBox.Focus()
;     SendMessage(0xB1, 0, 0, StatusBox)  ; EM_SETSEL -> scroll to top
; }

StatusText(text) {
    global StatusBox
 
    current := StatusBox.Value
 
    if (current = "") {
        StatusBox.Value := "> " text
    } else {
        if (SubStr(current, 1, 2) = "> ")
            current := SubStr(current, 3)
 
        StatusBox.Value := "> " text "`r`n" current
    }
 
    StatusBox.Focus()
    SendMessage(0xB1, 0, 0, StatusBox)  ; EM_SETSEL -> scroll to top
}

; Settings Panel
UImain.Add("Text", "x1017 y665 w70 h25 vSettingsCaption Background" . UiPanelbackcolor, "Settings")
UImain.Add("Text", "x973 y690 w160 h2 Background0xFFFFFF vSettingsCaptionDivider")
UImain["SettingsCaption"].SetFont("c0xFFFFFF s13 w700", "Segoe UI")

UImain.Add("DDL", "x1006 y710 w88 vTeamDDL", ["Teams"])
UImain.Add("Button", "x1006 y750 w88 vSettingsButton", "Settings")