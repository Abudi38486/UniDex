# UniDex

**Turn an unsupported Android phone into a desktop-like workspace on Windows.**

[![Download UniDex](https://img.shields.io/badge/Download-UniDex_v1.0-blue?style=for-the-badge)](https://github.com/Abudi38486/UniDex/releases/latest)
[![GitHub stars](https://img.shields.io/github/stars/Abudi38486/UniDex?style=for-the-badge)](https://github.com/Abudi38486/UniDex/stargazers)

UniDex is a lightweight Windows batch script that uses **ADB** and **scrcpy** to open Android's native freeform windowing mode on devices that do not officially support Samsung DeX. It is designed for phones such as Samsung Galaxy A, M, and F series devices.

ADB and scrcpy are included, so you do not need to install either application separately.

## Download

1. Open the [latest release](https://github.com/Abudi38486/UniDex/releases/latest).
2. Download **`UniDex.zip`**.
3. Extract the ZIP.
4. Double-click **`UniDex.bat`**.

## Features

- **Desktop-like mode:** Mirrors Android into a resizable scrcpy window.
- **Mouse and keyboard support:** UHID mouse and keyboard input is enabled.
- **Bundled tools:** ADB and scrcpy are included in the release.
- **Automatic display detection:** Finds the virtual display ID for you.
- **Automatic cleanup:** Removes the virtual display when scrcpy closes.
- **Built-in logging:** Saves troubleshooting logs to the `logs` folder.

## Requirements

- Windows PC
- Android phone with Developer Options and USB debugging
- USB cable
- A compatible USB driver
- A device that supports Android freeform or virtual display mode

## Quick Start

1. On your Android phone, open **Settings > About Phone** and tap **Build Number** seven times.
2. Open **Developer Options** and enable **USB debugging**.
3. Unlock your phone and connect it to the PC with USB.
4. Double-click `UniDex.bat`.
5. Accept the **Allow USB debugging** prompt on the phone.
6. Press **Alt** to release the mouse from the scrcpy window. Closing the window restores the phone display.

## Troubleshooting

UniDex creates a log in `logs` if it encounters an error.

- Confirm that the phone is unlocked and authorized for USB debugging.
- Install the USB driver for your phone or chipset.
- Enable Developer Options and USB debugging again if the phone is not detected.
- Run `adb.exe devices` from `platform-tools` and confirm that the phone appears as `device`, not `unauthorized`.
- Open the latest log file and report the error in [GitHub Issues](https://github.com/Abudi38486/UniDex/issues).

## Compatibility

UniDex uses Android's native freeform windowing feature. It is not Samsung DeX and does not require root. Results vary by device, Android version, manufacturer restrictions, and app support.

## Disclaimer

This is an unofficial Android desktop workaround. Some apps may not scale or work correctly, and manufacturer updates may change compatibility.

## Follow

- Snapchat: `h_8w2`
- Instagram: [`h_8w25`](https://instagram.com/h_8w25)
