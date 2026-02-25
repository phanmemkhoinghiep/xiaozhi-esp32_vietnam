@echo off
setlocal enabledelayedexpansion
REM ==============================================================================
REM Flash script for xiaozhi-ai-iot-vietnam-es3n28p-lcd-2.8 (2.8 inch Touchscreen)
REM ==============================================================================

echo.
echo ========================================
echo   Xiaozhi AI-IoT Vietnam - Flash Script
echo   Board: xiaozhi-ai-iot-vietnam-es3n28p-lcd-2.8
echo   Screen: 2.8 inch LCD with Touchscreen
echo ========================================
echo.


REM Change to project directory
echo [2/4] Changing to project directory...
cd /d D:\esp32\xiaozhi-esp32_vietnam-develop_vn
if errorlevel 1 (
    echo ERROR: Failed to change to project directory
    pause
    exit /b 1
)

REM Get COM port from user
echo [3/4] Available COM ports:
mode | find "COM"
echo.
set /p COM_PORT="Enter port number (e.g., 3, 5): "

REM Strip COM prefix if user entered it
set COM_PORT=%COM_PORT:COM=%

REM Validate COM port
echo.
echo Checking COM%COM_PORT%...
mode COM%COM_PORT% >nul 2>&1
if errorlevel 1 (
    echo.
    echo ========================================
    echo   ERROR: COM%COM_PORT% not found!
    echo ========================================
    pause
    exit /b 1
)
echo COM%COM_PORT% detected!
echo.

REM Flash firmware
echo [4/4] Flashing firmware...
echo   IMPORTANT: Close ALL serial monitors first!
echo   - Hold BOOT button, then press RESET to enter download mode
echo.

set BOARD=xiaozhi-ai-iot-vietnam-es3n28p-lcd-2.8
idf.py -p COM%COM_PORT% flash
if errorlevel 1 (
    echo.
    echo ========================================
    echo   FLASH FAILED!
    echo ========================================
    echo.
    echo Troubleshooting:
    echo   1. Close Arduino IDE, PuTTY, or other serial monitors
    echo   2. Hold BOOT button, press RESET, release BOOT
    echo   3. Check USB cable connection
    echo   4. Try different COM port
    echo.
    set /p RETRY="Retry? (Y/N): "
    if /i "!RETRY!"=="Y" (
        echo.
        echo Make sure device is in download mode...
        pause
        idf.py -p COM%COM_PORT% flash
    )
)

echo.
echo ========================================
echo   Done!
echo ========================================
pause
