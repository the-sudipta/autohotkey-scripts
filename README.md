# autohotkey-scripts

Portable AutoHotkey v2 hotkeys for Windows. Each feature lives in its own file, so it is easy to read, change or remove.

AutoHotkey itself is not stored in this repo. The installer downloads the portable version and runs the scripts straight from your clone.

## Hotkeys

| Hotkey | What it does |
|---|---|
| Alt + Copilot key | Opens the Claude desktop app |
| Win + Alt + C | Opens the Claude desktop app (for keyboards without a Copilot key) |
| Ctrl + Alt + R | Reloads all scripts |

## Setup

1. Clone the repo to any folder you like.
2. Open PowerShell in the repo folder and run:

   ```powershell
   powershell -ExecutionPolicy Bypass -File .\install.ps1
   ```

The installer:

- downloads portable AutoHotkey v2 to `%LOCALAPPDATA%\Programs\AutoHotkey`,
- adds that folder to your user PATH,
- creates `config.local.ahk` from the example file,
- adds a shortcut to your Startup folder so the hotkeys start with Windows,
- starts the scripts.

To put AutoHotkey somewhere else, pass `-InstallDir`:

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1 -InstallDir "<your folder>"
```

## Update

- Get new scripts: run `git pull`, then press Ctrl + Alt + R.
- Update AutoHotkey: run `install.ps1` again.
- Moved the repo to another folder: run `install.ps1` again so the Startup shortcut points to the new place.

## Personal settings

Copy `config.local.example.ahk` to `config.local.ahk` and set your own values there. For example, the Start menu app ID of the Claude app:

```autohotkey
global ClaudeAppId := "Claude_pzs8sxrjxfjjc!Claude"
```

To find the app ID, run `Get-StartApps | Where-Object Name -like '*Claude*'` in PowerShell.

`config.local.ahk` is git-ignored, so your personal settings never get committed. The installer creates it for you if it is missing.

## Adding a feature

1. Create a new file in `features/`, for example `features/my-feature.ahk`.
2. Add one line to `main.ahk`:

   ```autohotkey
   #Include %A_ScriptDir%\features\my-feature.ahk
   ```

3. Press Ctrl + Alt + R.

## Note

Hotkeys do not fire while a window running as Administrator is focused. This is a Windows security rule.

## Requirements

- Windows 10 or 11
- Claude desktop app

## License

MIT
