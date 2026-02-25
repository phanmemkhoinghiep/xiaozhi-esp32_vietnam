@echo off
setlocal enabledelayedexpansion
REM ==============================================================================
REM Serial Monitor to catch boot log
REM ==============================================================================

echo.
echo ========================================
echo   Serial Monitor - Boot Log
echo ========================================
echo.
echo IMPORTANT: Open this BEFORE plugging in USB!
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
set /p COM_PORT="Enter port number (e.g., 5): "
set COM_PORT=%COM_PORT:COM=%

echo.
echo Starting monitor on COM%COM_PORT%...
echo Press Ctrl+C to stop
echo.

idf.py -p COM%COM_PORT% monitor

pause
