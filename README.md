<div align="center">
  <img src="assets/lumen.png" width="96" alt="Lumen Logo" />
  <h1>Lumen</h1>
  <p>A fast, distraction-free command launcher for Windows that keeps everything you need one keystroke away.</p>
  <p>
    <img src="https://img.shields.io/badge/Windows-10%20%26%2011-18181B?style=flat-square" alt="Windows 10 & 11" />
    <img src="https://img.shields.io/badge/Download-~10%20MB-18181B?style=flat-square" alt="~10 MB download" />
    <a href="https://github.com/Siddharth-Jaswal/Lumen-App/releases/latest">
      <img src="https://img.shields.io/github/v/release/Siddharth-Jaswal/Lumen-App?style=flat-square&color=38BDF8" alt="Latest Release" />
    </a>
  </p>
</div>

---

Press **`Alt + Space`** from anywhere on your PC to launch apps, jump to open browser tabs, copy text from your screen, pin floating reference screenshots, save tagged clipboard snippets, calculate on the fly, and more — all from a single clean bar that stays out of your way until you need it.

---

## Install

### Quick Install / Update (PowerShell)

Open PowerShell and run:

```powershell
irm https://raw.githubusercontent.com/Siddharth-Jaswal/Lumen-App/main/install.ps1 | iex
```

This downloads the latest version, adds Lumen to your Start Menu, and starts it right away. Run the same command anytime to update.

### Direct Download

- **[Download lumen.exe (Latest Release)](https://github.com/Siddharth-Jaswal/Lumen-App/releases/latest/download/lumen.exe)**

> **Note:** Lumen is not code-signed yet. If Windows SmartScreen appears after downloading directly in a browser, click **More info → Run anyway** — or use the PowerShell command above.

---

## Key Features

### Launch Anything in a Keystroke
Type a few letters to find and open desktop apps, Microsoft Store apps, folders, bookmarks, custom aliases, and workspaces. Lumen remembers what you use most and naturally moves your favorites to the top. If nothing matches locally, press **`Enter`** to search the web directly.

### Pin Floating Sticky Screenshots
Need to keep a chart, error message, code snippet, or color palette visible while you work? Press **`Alt + Shift + P`**, drag over any area of your screen, and Lumen pins it as a crisp floating card that stays on top of your windows.
- **Drag** anywhere on the note to move it
- **Drag the edges or corners** to resize it
- **Scroll** over the note to fade its opacity in or out
- **Hover** to reveal the close button (or press **middle-click** / **`Esc`** to dismiss)

<p align="center">
  <img src="assets/demos/sticky_screenshot.gif" width="820" alt="Floating sticky screenshot pinned on top while moving, resizing, adjusting opacity, and closing" />
</p>

### Copy Text from Anywhere on Screen (OCR)
Press **`Alt + Shift + T`** and draw a box over any image, video frame, PDF, or dialog window. Lumen instantly extracts the text and copies it to your clipboard — completely offline, with no data leaving your PC.

<p align="center">
  <img src="assets/demos/ocr.gif" width="820" alt="Offline screen OCR selecting text from a webpage and pasting it into Notepad" />
</p>

### Smart Clipboard Stash
Save only what actually matters — text snippets and screenshots — and organize them with your own tags.
- Press **`Alt + Shift + S`** to save and tag whatever is currently on your clipboard.
- Press **`Alt + Shift + V`** (or type **`c:`**) to search your saved items by tag and paste them right back into the app you were using.

<p align="center">
  <img src="assets/demos/clipboard_stash.gif" width="820" alt="Tagging and stashing a screenshot with Lumen, searching it by tag, and auto-pasting it into another app" />
</p>

### Browser Tabs & Bookmarks — No Extensions Needed
Jump directly to an open tab or saved bookmark across **Chrome, Edge, Brave, Vivaldi, Firefox, and Zen** without installing a single browser extension.
- Type **`b:`** to search bookmarks.
- Type **`t:`** to switch straight to an open tab.

### Browse Folders & Find Files Fast
- Type a path like **`C:\`**, **`D:\`**, or **`~`** to browse folders live with file sizes and **`Tab`** autocompletion.
- Type **`f:`** to search files across your PC. Lumen works seamlessly with **Everything** if you already have it installed, and falls back to built-in folder search automatically.

### Window Switcher & One-Click Workspaces
- Type **`w:`** to switch to any open window — or minimize, maximize, or close it right from the action menu.
- Type **`ws:`** to launch a **Workspace**: open your project folders, websites, and startup commands all together in a single press.

### Built-In Everyday Utilities
- **Instant Calculator:** Type any math expression (or start with **`=`**) to see the answer live; press **`Enter`** to copy it.
- **Quick Terminal Commands:** Start with **`>`** to run a command straight in your terminal.
- **Close Stuck Apps:** Type **`k:`** to find and close misbehaving apps cleanly by name.
- **System Controls:** Quickly run **`Lock PC`**, **`Sleep PC`**, **`Restart PC`**, **`Shutdown PC`**, or **`Empty Recycle Bin`** (with a quick confirmation step for safety).
- **More Actions:** Press **`Ctrl + K`** on any result for extra options like *Run as Admin*, *Open in Terminal*, or *Copy Path*. Press **`Ctrl + Enter`** to reveal a file or folder in File Explorer.

### Clean, Visual Settings
Right-click the Lumen icon in your system tray and open **Settings** to make Lumen yours:
- Guided builders with built-in app, folder, and website pickers for creating **Aliases** and **Workspaces** — no manual path typing needed
- Customizable **accent color**, **launcher width**, **backdrop blur**, and result count
- Full control over every global shortcut
- Optional **launch at startup** and automatic **pause in fullscreen** apps and games

---

## Search Shortcuts

| Type | What it does |
| :--- | :--- |
| *(anything)* | Search apps, folders, bookmarks, aliases, workspaces, or fall back to web search |
| `C:\`, `D:\`, `~` | Browse folders directly (`Tab` to autocomplete) |
| `f: <name>` | Find files across your PC |
| `b: <name>` | Search browser bookmarks |
| `t: <title>` | Switch to an open browser tab |
| `w: <title>` | Switch to or manage an open desktop window |
| `ws: <name>` | Launch a saved workspace |
| `c: <tag>` | Search and paste from your clipboard stash |
| `k: <app>` | Close a running app |
| `=` or math | Calculate and copy the result |
| `> <command>` | Run a command in your terminal |

---

## Default Hotkeys

| Hotkey | Action |
| :--- | :--- |
| `Alt + Space` | Open or close Lumen |
| `Alt + Shift + P` | Snip and pin a floating sticky screenshot |
| `Alt + Shift + T` | Extract text from screen (OCR) |
| `Alt + Shift + S` | Save & tag current clipboard (text or image) |
| `Alt + Shift + V` | Search clipboard stash and paste |
| `Ctrl + K` | Open extra actions for the selected item |
| `Ctrl + Enter` | Show selected file or folder in File Explorer |
| `Esc` | Dismiss Lumen or active overlay |

All global hotkeys can be changed or turned off anytime in **Settings → Hotkeys**.

---

## Private & Lightweight

Everything in Lumen runs locally on your PC — your screen text capture stays offline, your clipboard stash never leaves your computer, and no accounts, cloud sync, or browser extensions are required. Lumen sits quietly in the system tray until you call it.

---

## Uninstall

```powershell
irm https://raw.githubusercontent.com/Siddharth-Jaswal/Lumen-App/main/uninstall.ps1 | iex
```
