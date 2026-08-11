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