@echo off
REM ==============================================================================
REM Clean Build script for xiaozhi-ai-iot-vietnam-es3n28p-lcd-2.8 (2.8 inch Touchscreen)
REM ==============================================================================

echo.
echo ========================================
echo   Xiaozhi AI-IoT Vietnam - Clean Build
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

REM Set board environment variable
set BOARD=xiaozhi-ai-iot-vietnam-es3n28p-lcd-2.8

REM Clean build artifacts
echo [3/4] Cleaning build artifacts...
echo.
idf.py fullclean
if errorlevel 1 (
    echo WARNING: Clean had some issues, continuing...
)
echo.

REM Set target and build
echo [4/4] Building firmware...
echo.
idf.py set-target esp32s3
echo.
idf.py build
if errorlevel 1 (
    echo.
    echo ========================================
    echo   BUILD FAILED!
    echo ========================================
    pause
    exit /b 1
)

echo.
echo ========================================
echo   BUILD SUCCESSFUL!
echo ========================================
echo.
echo Firmware location:
echo   build\xiaozhi-ai-iot-vietnam-es3n28p-lcd-2.8\firmware.bin
echo.
echo To flash the firmware, run:
echo   idf.py -p COM<X> flash BOARD=xiaozhi-ai-iot-vietnam-es3n28p-lcd-2.8
echo.
echo ========================================
pause
