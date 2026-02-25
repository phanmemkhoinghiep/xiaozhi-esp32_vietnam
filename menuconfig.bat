@echo off
REM ==============================================================================
REM ESP-IDF Menuconfig - Configure firmware
REM ==============================================================================

echo.
echo ========================================
echo   ESP-IDF Menuconfig
echo ========================================
echo.

echo Setting up ESP-IDF environment...
call C:\Espressif\frameworks\esp-idf-v5.5.1\export.bat

echo.
echo Changing to project directory...
cd /d D:\esp32\xiaozhi-esp32_vietnam-develop_vn

echo.
echo Starting menuconfig...
echo.
echo Instructions:
echo   - Use arrow keys to navigate
echo   - Enter to select submenu
echo   - Space to enable/disable [*]
echo   - Esc to exit
echo   - / to search
echo.
echo ========================================
echo.

idf.py menuconfig

echo.
echo ========================================
echo   Configuration saved!
echo ========================================
echo.
echo IMPORTANT: Run build after changing config!
echo.

set /p BUILD="Build firmware now? (Y/N): "
if /i "%BUILD%"=="Y" (
    echo.
    echo Building firmware...
    set BOARD=xiaozhi-ai-iot-vietnam-es3n28p-lcd-2.8
    idf.py build
)

echo.
pause
