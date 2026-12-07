#Requires AutoHotkey v2.0

; Caps Lock als Großschreib-Taste für deutsche Sonderzeichen

!':: {
    if GetKeyState("CapsLock", "T")
        SendText("Ä")
    else
        SendText("ä")
}

!;:: {
    if GetKeyState("CapsLock", "T")
        SendText("Ö")
    else
        SendText("ö")
}

![:: {
    if GetKeyState("CapsLock", "T")
        SendText("Ü")
    else
        SendText("ü")
}

!-:: {
    if GetKeyState("CapsLock", "T")
        SendText("ẞ")
    else
        SendText("ß")
}

!Space:: {
    antigravityExe := "Antigravity.exe"
    antigravityPath := EnvGet("LOCALAPPDATA") "\Programs\Antigravity\Antigravity.exe"

    if WinActive("ahk_exe " antigravityExe) {
        ; Ist im Vordergrund -> Fenster schließen (kein Quit)
        WinClose("A")
    } else if WinExist("ahk_exe " antigravityExe) {
        ; Fenster ist offen, aber im Hintergrund -> in den Vordergrund holen
        WinActivate("ahk_exe " antigravityExe)
    } else {
        ; Kein Fenster offen -> Antigravity öffnen
        if FileExist(antigravityPath)
            Run(antigravityPath)
        else
            MsgBox("Antigravity wurde nicht unter folgendem Pfad gefunden:`n" antigravityPath)
    }
}