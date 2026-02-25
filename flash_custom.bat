@echo off
setlocal enabledelayedexpansion
REM ==============================================================================
REM Flash custom binary file
REM ==============================================================================

echo.
echo ========================================
echo   Flash Custom Binary
echo ========================================
echo.

set /p SETUP_IDF="Setup ESP-IDF environment? (Y/N, default=Y): "
if /i "!SETUP_IDF!"=="N" (
    echo Skipping ESP-IDF setup...
) else (
    echo Setting up ESP-IDF environment...
    call C:\Espressif\frameworks\esp-idf-v5.5.1\export.bat >nul 2>&1
)

cd /d D:\esp32\xiaozhi-esp32_vietnam-develop_vn

echo Available COM ports:
mode | find "COM"
echo.
set /p COM_PORT="Enter port number (e.g., 4): "
set COM_PORT=%COM_PORT:COM=%

set /p BIN_FILE="Enter binary file name (e.g., merged-binary.bin): "

echo.
echo Flashing %BIN_FILE% to COM%COM_PORT%...
echo.

esptool.py --chip esp32s3 -p COM%COM_PORT% -b 115200 --before default_reset --after hard_reset write_flash --flash_mode dio --flash_freq 80m --flash_size 16MB 0x0 %BIN_FILE%

if errorlevel 1 (
    echo.
    echo ========================================
    echo   FLASH FAILED!
    echo ========================================
    pause
    exit /b 1
)

echo.
echo ========================================
echo   FLASH SUCCESSFUL!
echo ========================================

set /p MONITOR="Start monitor? (Y/N): "
if /i "%MONITOR%"=="Y" (
    idf.py -p COM%COM_PORT% monitor
)

pause
