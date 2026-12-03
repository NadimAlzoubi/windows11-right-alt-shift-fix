# Windows 11 - Right Alt + Shift Language Switch Fix

A lightweight, safe, and reversible Batch utility to fix the **Right Alt + Shift** keyboard language-switching issue in Windows 11 (especially common on Arabic, European, and international keyboard layouts where `Right Alt` acts as `AltGr`).

## 🤔 Why does this happen?

In Windows 11, certain keyboard layouts treat the **Right Alt** key as `AltGr` (`Ctrl + Alt`) rather than a standard `Alt` key. Because of this, pressing **Right Alt + Shift** fails to switch the input language, forcing users to use **Left Alt + Shift** or **Win + Space**.

This tool solves the problem at the Windows kernel/registry level by remapping the **Right Alt** scancode (`0xE038`) to behave identically to **Left Alt** (`0x0038`).

## ✨ Features

* **Pure & Native:** Uses built-in Windows Registry (`Scancode Map`)—no background processes, no third-party software (like PowerToys or AutoHotkey) required.
* **Automatic Backup:** Automatically exports a `.reg` backup of your current keyboard layout registry key before making any changes.
* **One-Click Restore:** Includes a built-in option to revert your keyboard back to its original factory behavior.
* **Safe Execution:** Verifies Administrator privileges before running to prevent partial or failed configurations.

## 🚀 How to Use

1. **Download** the `.bat` script from this repository (or clone the repo).
2. **Right-click** on the `.bat` file and select **"Run as administrator"**.
3. Choose an option from the menu:
   * Press **`1`** to install the fix.
   * Press **`2`** to restore your previous configuration (requires the `ScancodeMap-backup.reg` file generated during installation).
   * Press **`3`** to exit.
4. **Restart your PC** when prompted for the registry changes to take effect.

## ⚠️ Important Notes

* **Keep the Backup File:** When you run the installation, a file named `ScancodeMap-backup.reg` is created in the same folder as the script. Keep this file if you ever wish to use the restore option (`[2]`).
* **AltGr Functionality:** Remapping `Right Alt` to `Left Alt` means `Right Alt` will no longer function as `AltGr` for typing special third-level characters on certain European keyboards.
* **Existing Remaps:** If you already use tools like SharpKeys or custom `Scancode Map` entries, applying this script will overwrite them (though they will be saved in your backup file).

## 🔧 Technical Details

The script modifies the following Windows Registry path:
```text
HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Keyboard Layout
```

It adds a `REG_BINARY` value named `Scancode Map` with the data:
```text
00000000 00000000 02000000 380038E0 00000000
```
* `02000000`: Header indicating 2 entries (1 mapping + null terminator).
* `3800`: Target key (**Left Alt**).
* `38E0`: Source key (**Right Alt**).

## 📄 License

This project is open-source and available under the [MIT License](LICENSE).