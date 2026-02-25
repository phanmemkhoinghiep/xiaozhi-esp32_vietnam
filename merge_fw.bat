@echo off
REM ==============================================================================
REM Merge firmware files into single binary
REM ==============================================================================

echo.
echo ========================================
echo   Merge Firmware Files
echo ========================================
echo.

cd /d D:\esp32\xiaozhi-esp32_vietnam-develop_vn

echo Merging 3 files into 1...
echo   - bootloader.bin (0x0)
echo   - partition-table.bin (0x8000)
echo   - xiaozhi_vn.bin (0x10000)
echo.

python C:\Espressif\frameworks\esp-idf-v5.5.1\components\esptool_py\esptool\esptool.py --chip esp32s3 merge_bin -o build\xiaozhi_merged.bin --fill-flash-size 16MB 0x0 build/bootloader/bootloader.bin 0x8000 build/partition_table/partition-table.bin 0x10000 build/xiaozhi_vn.bin

if errorlevel 1 (
    echo.
    echo ========================================
    echo   MERGE FAILED!
    echo ========================================
    pause
    exit /b 1
)

echo.
echo ========================================
echo   MERGE SUCCESSFUL!
echo ========================================
echo.
echo Output: build\xiaozhi_merged.bin
echo Size: 16MB (filled)
echo.

dir build\xiaozhi_merged.bin
echo.
echo ========================================
pause
