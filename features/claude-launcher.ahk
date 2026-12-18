; Opens the Claude desktop app.
; Alt + Copilot key  (Copilot key sends LWin + LShift + F23)
!<+<#F23::OpenClaudeApp()
; Win + Alt + C  (for laptops without a Copilot key)
#!c::OpenClaudeApp()

; Returns the Start menu launch path for the Claude app
GetClaudeAppTarget() {
    return "shell:AppsFolder\" ClaudeAppId
}

; Opens the Claude app, shows a tip if it is not installed
OpenClaudeApp() {
    try Run(GetClaudeAppTarget())
    catch
        TrayTip("Claude app not found. Check ClaudeAppId in config.", "AHK Scripts")
}
