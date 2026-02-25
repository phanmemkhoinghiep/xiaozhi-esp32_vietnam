@echo off
REM ==============================================================================
REM Flash merged firmware
REM ==============================================================================

echo.
echo ========================================
echo   Flash Merged Firmware
echo ========================================
echo.

set /p SETUP_IDF="Setup ESP-IDF environment? (Y/N, default=Y): "
if /i "%SETUP_IDF%"=="N" (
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
echo Flashing merged firmware...
echo.

esptool.py --chip esp32s3 -p COM%COM_PORT% -b 115200 --before default_reset --after hard_reset write_flash --flash_mode dio --flash_freq 80m --flash_size 16MB 0x0 build/xiaozhi_merged.bin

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
pause
