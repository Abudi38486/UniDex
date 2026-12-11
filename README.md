# UniDex - by h_8w2

UniDex is a lightweight Windows batch script that brings a desktop-like experience to Android phones that don't officially support Samsung DeX (like the Galaxy A and M series). 

It uses ADB to create a virtual display and **scrcpy** to stream it to your PC, complete with mouse and keyboard support.

## Features
- **Zero Setup:** ADB and scrcpy are already bundled. No installations required.
- **Auto-Detect:** Automatically finds the virtual display ID (no manual coding).
- **Auto-Cleanup:** Cleans up the virtual display on your phone when you close the window.
- **Logging:** Automatically saves logs to help troubleshoot issues.

## How to Use
1. On your Android phone, go to **Settings > About Phone** and tap **Build Number** 7 times to enable Developer Options.
2. Go to **Developer Options** and enable **USB Debugging**.
3. Plug your phone into your PC via USB.
4. Double-click **`UniDex.bat`**.
5. Accept the USB Debugging prompt on your phone screen.
6. Enjoy your desktop mode! (Press `Alt` to release your mouse, close the window to exit).

## Troubleshooting
If the script fails, it will automatically open a log file. Check the `logs` folder for details.
- Make sure your phone is unlocked and you have accepted the "Allow USB Debugging" prompt.
- Ensure you have installed your phone's specific USB drivers (especially for Windows 10).

## Disclaimer
This is an unofficial workaround using Android's native freeform windowing mode. It is not Samsung DeX. Some apps may not scale properly.

socials 
snap: h_8w2
insta: h_8w25
