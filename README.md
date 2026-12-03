<div align="center">
  <img src="assets/lumen.png" width="96" alt="Lumen Logo" />
  <h1>Lumen</h1>
  <p>Ultra-lightweight, native Windows 10/11 Spotlight launcher with offline OCR, tagged text/image clipboard stash, and live browser tab switching.</p>
  <p>
    <img src="https://img.shields.io/badge/platform-Windows%2010%2F11%20x64-18181B?style=flat-square" alt="Windows 10/11 x64" />
    <img src="https://img.shields.io/badge/binary-~10.1%20MB%20standalone-18181B?style=flat-square" alt="~10.1 MB standalone" />
    <img src="https://img.shields.io/badge/idle%20RAM-%3C25%20MB-18181B?style=flat-square" alt="<25 MB idle RAM" />
    <a href="https://github.com/Siddharth-Jaswal/Lumen-App/releases/latest">
      <img src="https://img.shields.io/github/v/release/Siddharth-Jaswal/Lumen-App?style=flat-square&color=38BDF8" alt="Latest Release" />
    </a>
  </p>
</div>

---

## Install

### 1. Quick Install / Update (PowerShell)

```powershell
irm https://raw.githubusercontent.com/Siddharth-Jaswal/Lumen-App/main/install.ps1 | iex
```

### 2. Direct Download

Download the standalone binary directly:
- **[lumen.exe (Latest Release)](https://github.com/Siddharth-Jaswal/Lumen-App/releases/latest/download/lumen.exe)**

> **Windows SmartScreen Note:** `lumen.exe` is currently unsigned. If Windows SmartScreen prompts you after downloading from a browser, click **More info -> Run anyway**, or use the PowerShell installer above. You can verify the binary against `SHA256SUMS.txt` attached to each GitHub Release.

---

## Core Features & Prefix Cheat Sheet

| Mode / Prefix | Description |
| :--- | :--- |
| *(default)* | Fuzzy search installed Win32/UWP apps, user folders, custom aliases, workspaces, and bookmarks with frecency ranking |
| `C:\`, `D:\`, `~` | Live non-recursive directory traversal with `Tab` folder autocompletion and file sizes |
| `f: <query>` | Two-tier file search (Voidtools Everything IPC when running, scoped local fallback otherwise) |
| `b: <query>` | Search browser bookmarks across Chrome, Edge, Brave, Vivaldi, Firefox, and Zen |
| `t: <query>` | Live browser tab switcher across visible Chrome, Edge, Brave, Vivaldi, Firefox, and Zen windows |
| `w: <query>` | Live open desktop window switcher (restore, focus, minimize, maximize, close) |
| `ws: <query>` | Launch multi-target Workspaces (folders, URLs, and CLI commands together) |
| `k: <query>` | Process killer grouped by executable name |
| `=` or math expr | Pure-Rust inline calculator (`Enter` copies result to clipboard) |
| `> <cmd>` | Run a command in Windows Terminal or PowerShell |
| `c: <query>` | Search tagged text and image clipboard stash entries and auto-paste on `Enter` |
| `Extract Text (OCR)` | Freeze-frame snipping overlay using offline Windows OCR (`Alt+Shift+T`) |
| `Ctrl+K` | Contextual action menu (Open in Terminal, Copy Path, Run as Admin, Window/Tab/Stash controls) |
| Power Actions | `Lock PC`, `Sleep PC`, `Restart PC`, `Shutdown PC`, `Empty Recycle Bin` (two-step inline confirmation) |

---

## Default Hotkeys

| Hotkey | Action |
| :--- | :--- |
| `Alt + Space` | Toggle Lumen launcher |
| `Alt + Shift + T` | Offline Screen OCR (snip & copy text) |
| `Alt + Shift + S` | Tag and stash current clipboard text or image |
| `Alt + Shift + V` | Open tagged clipboard stash (`c: `) |
| `Ctrl + K` | Open contextual action menu for selected item |
| `Ctrl + Enter` | Reveal selected file/folder in File Explorer |

All hotkeys, directories, aliases, workspaces, and appearance options can be customized from the tray menu (**Settings**) or `%APPDATA%\Lumen\config.toml`.

---

## Uninstall

```powershell
irm https://raw.githubusercontent.com/Siddharth-Jaswal/Lumen-App/main/uninstall.ps1 | iex
```
