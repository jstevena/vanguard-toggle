# vanguard-toggle

A simple set of Windows scripts to quickly **disable or re-enable Riot Vanguard** (the anti-cheat for Valorant, League of Legends, etc.) at boot - useful when you need to run software that conflicts with Vanguard's kernel-level driver.

---

## 📁 Files

| File | Description |
|---|---|
| `disable-vanguard.bat` | Disables Vanguard at startup, then prompts to restart or shut down |
| `enable-vanguard.bat` | Re-enables Vanguard at startup and automatically restarts |
| `Disable.reg` | Registry file that prevents Vanguard services from loading at boot |
| `Enable.reg` | Registry file that restores Vanguard services to their default startup state |

---

## ⚙️ What It Does

The scripts modify three things in the Windows Registry:

- **`vgtray.exe`** - Vanguard tray notification (autorun entry)
- **`vgc`** - Vanguard user-mode service
- **`vgk`** - Vanguard kernel-mode driver

When **disabled**, all three are prevented from starting at boot. When **re-enabled**, they are restored to their default startup configuration.

---

## 🚀 Usage

> **Both scripts require Administrator privileges.** They will automatically prompt for elevation if not already running as admin.

### Disable Vanguard
1. Run `disable-vanguard.bat`
2. Choose to **Restart**, **Shut Down**, or **Exit**
3. On next boot, Vanguard will not load

### Re-enable Vanguard
1. Run `enable-vanguard.bat`
2. The PC will **automatically restart** - Vanguard will be active on next boot

---

## ⚠️ Notes

- A **reboot is required** for changes to take effect in both directions.
- You **will not be able to play Vanguard-protected games** (Valorant, LOL, etc.) while Vanguard is disabled.
- This does **not uninstall** Vanguard - it only controls whether it loads at boot.

---

## 🖥️ Requirements

- Windows 10 / 11
- Riot Vanguard installed
- Administrator privileges