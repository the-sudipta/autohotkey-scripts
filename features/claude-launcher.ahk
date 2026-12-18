; Opens Claude Code in Windows Terminal.
; Alt + Copilot key  (Copilot key sends LWin + LShift + F23)
!<+<#F23::OpenClaudeCode()
; Win + Alt + C  (for laptops without a Copilot key)
#!c::OpenClaudeCode()

; Returns the start folder, or the home folder if it does not exist
GetClaudeWorkDir() {
    return DirExist(ClaudeWorkDir) ? ClaudeWorkDir : EnvGet("USERPROFILE")
}

; Opens Claude Code in Windows Terminal, falls back to plain PowerShell
OpenClaudeCode() {
    workDir := GetClaudeWorkDir()
    try Run('wt.exe -d "' workDir '" powershell.exe -NoExit -Command claude')
    catch
        Run('powershell.exe -NoExit -Command claude', workDir)
}
