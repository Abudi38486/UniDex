@echo off
setlocal enabledelayedexpansion
title UniDex - Android Desktop Mode
color 0b

:: --- LOG SETUP ---
if not exist "%~dp0logs" mkdir "%~dp0logs"
set "TIMESTAMP=%date:~-4%-%date:~-10,2%-%date:~-7,2%_%time:~0,2%-%time:~3,2%-%time:~6,2%"
set "TIMESTAMP=%TIMESTAMP: =0%"
set "LOG=%~dp0logs\Log_%TIMESTAMP%.txt"

echo ========================================= > "%LOG%"
echo UniDex Log started at %date% %time% >> "%LOG%"
echo ========================================= >> "%LOG%"

echo =========================================
echo            UniDex
echo =========================================
echo.

:: --- AUTOMATIC PATH DETECTION ---
set "ADB=%~dp0platform-tools\adb.exe"
set "SCRCPY=%~dp0scrcpy\scrcpy.exe"

if not exist "%ADB%" (
    color 0c
    echo [ERROR] adb.exe not found in platform-tools folder.
    echo [ERROR] adb.exe not found >> "%LOG%"
    pause
    exit /b
)
if not exist "%SCRCPY%" (
    color 0c
    echo [ERROR] scrcpy.exe not found in scrcpy folder.
    echo [ERROR] scrcpy.exe not found >> "%LOG%"
    pause
    exit /b
)

"%ADB%" devices | findstr "device" >nul
if %errorlevel% neq 0 (
    color 0c
    echo [ERROR] Phone not connected! Please enable USB Debugging.
    echo [ERROR] Phone not connected >> "%LOG%"
    pause
    exit /b
)

echo [1/3] Cleaning up old displays...
"%ADB%" shell settings put global overlay_display_devices null >> "%LOG%" 2>&1
timeout /t 1 >nul

echo [2/3] Creating virtual display...
"%ADB%" shell settings put global overlay_display_devices 1920x1080/160 >> "%LOG%" 2>&1
timeout /t 2 >nul

echo [3/3] Finding Display ID and launching...

:: --- FIXED DETECTION LOGIC (TEMP FILE METHOD) ---
set "DISPLAY_ID="
set "TEMP_FILE=%~dp0temp_disp.txt"

:: Dump the data to a temp file first to avoid CMD quote bugs
"%ADB%" shell dumpsys display | findstr "mDisplayId=" > "%TEMP_FILE%" 2>&1

:: Read the file safely
for /f "tokens=2 delims==" %%a in ('type "%TEMP_FILE%"') do (
    set "TEMP_ID=%%a"
    :: Remove spaces and colons
    set "TEMP_ID=!TEMP_ID: =!"
    set "TEMP_ID=!TEMP_ID::=!"
    
    :: If it's not empty and not "0", it's our virtual display!
    if not "!TEMP_ID!"=="" if not "!TEMP_ID!"=="0" set "DISPLAY_ID=!TEMP_ID!"
)

:: Delete the temp file
del "%TEMP_FILE%" >nul 2>&1

:: Log the result for debugging
echo --- DISPLAY DATA --- >> "%LOG%"
"%ADB%" shell dumpsys display | findstr "mDisplayId=" >> "%LOG%" 2>&1

:: Fallback check
if "!DISPLAY_ID!"=="" (
    color 0c
    echo [ERROR] Could not detect the virtual Display ID!
    echo The log has been opened so you can see what went wrong.
    echo [ERROR] Display ID not found in dumpsys. >> "%LOG%"
    start notepad "%LOG%"
    pause
    exit /b
)

echo Detected Virtual Display ID: !DISPLAY_ID!
echo Detected Virtual Display ID: !DISPLAY_ID! >> "%LOG%"

echo Launching scrcpy window...
echo --- SCRCPY OUTPUT --- >> "%LOG%"
"%SCRCPY%" --display-id=!DISPLAY_ID! --mouse=uhid --keyboard=uhid --max-fps 60 --turn-screen-off --stay-awake >> "%LOG%" 2>&1

:: --- THE SCRIPT WAITS HERE UNTIL YOU CLOSE SCRCPY ---

echo.
echo =========================================
echo Closing UniDex and restoring phone...
echo =========================================

"%ADB%" shell settings put global overlay_display_devices null >> "%LOG%" 2>&1

echo ========================================= >> "%LOG%"
echo Log ended at %date% %time% >> "%LOG%"
echo ========================================= >> "%LOG%"

echo Done! Your phone is back to normal.
echo Log saved to logs\Log_%TIMESTAMP%.txt
timeout /t 3 >nul