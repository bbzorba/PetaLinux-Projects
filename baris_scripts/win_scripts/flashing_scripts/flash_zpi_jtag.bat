@echo off
setlocal EnableDelayedExpansion

::==============================================================================
:: Z-Pi QSPI Flash Script (Windows)
:: Uses Vivado Hardware Manager (program_hw_cfgmem) via batch mode to
:: program QSPI flash via JTAG. This replaces the deprecated program_flash
:: and the xsdb flash command (both removed in AMD tools 2023+).
::
:: Requirements:
::   - Vivado 2024.x / 2025.x installed on this PC
::   - Xilinx Platform Cable USB II driver installed
::     (run: D:\AMDDesignTools\2025.2\Vivado\data\xicom\cable_drivers\nt64\install_drivers.bat)
::   - BOOT.BIN and zynq_fsbl.elf copied to the folder set in USER CONFIG below
::
:: Before running (JTAG boot mode — both switches ON per schematic):
::   SW1-1 = ON   (MIO4)
::   SW1-2 = ON   (MIO5)
::   Power-cycle the board
::
:: After flashing (QSPI boot mode):
::   SW1-1 = ON   (MIO4)
::   SW1-2 = OFF  (MIO5)
::   Power-cycle the board
::==============================================================================

::==============================================================================
:: USER CONFIG — edit these paths
::==============================================================================

:: Folder containing BOOT.BIN and zynq_fsbl.elf
:: Copy them here from the Linux build output (images\linux\)
set IMG_DIR=%~dp0images

:: AMD/Xilinx install root — the script searches common versions automatically.
:: AMD Unified Installer (2022.2+) layout: ROOT\VERSION\Vivado  (e.g. D:\AMDDesignTools)
:: Legacy Xilinx installer layout:       ROOT\Vivado\VERSION  (e.g. C:\Xilinx)
set XILINX_ROOT=D:\AMDDesignTools

::==============================================================================
:: DO NOT EDIT BELOW THIS LINE
::==============================================================================

echo ==============================================================
echo  Z-Pi QSPI Flash via JTAG (Windows)
echo ==============================================================
echo.

:: ------------------------------------------------------------------
:: Locate vivado.bat — AMD-style path first (ROOT\VERSION\TOOL\bin),
:: then legacy Xilinx-style (ROOT\TOOL\VERSION\bin).
:: program_flash and xsdb flash command were removed in AMD tools 2023+;
:: Vivado hw_manager (program_hw_cfgmem) is the supported replacement.
:: ------------------------------------------------------------------
set VIVADO=

for %%Y in (2025.2 2025.1 2024.2 2024.1) do (
    if exist "%XILINX_ROOT%\%%Y\Vivado\bin\vivado.bat" (
        set VIVADO=%XILINX_ROOT%\%%Y\Vivado\bin\vivado.bat
        echo Found Vivado: %%Y
        goto :found_tool
    )
    if exist "%XILINX_ROOT%\Vivado\%%Y\bin\vivado.bat" (
        set VIVADO=%XILINX_ROOT%\Vivado\%%Y\bin\vivado.bat
        echo Found Vivado: %%Y ^(legacy path^)
        goto :found_tool
    )
)

echo ERROR: vivado.bat not found under %XILINX_ROOT%
echo.
echo Install Vivado 2024.x / 2025.x and set XILINX_ROOT at the top of this script.
echo.
pause
exit /b 1

:found_tool

:: ------------------------------------------------------------------
:: Locate BOOT.BIN and zynq_fsbl.elf
:: ------------------------------------------------------------------
set BOOTBIN=%IMG_DIR%\BOOT.BIN
set FSBL=%IMG_DIR%\zynq_fsbl.elf

if not exist "%BOOTBIN%" (
    echo ERROR: BOOT.BIN not found at %BOOTBIN%
    echo.
    echo Copy BOOT.BIN from the Linux build:
    echo   xilinx-zc702-2025.2\images\linux\BOOT.BIN
    echo to: %IMG_DIR%\
    echo.
    pause
    exit /b 1
)

if not exist "%FSBL%" (
    echo ERROR: zynq_fsbl.elf not found at %FSBL%
    echo.
    echo Copy zynq_fsbl.elf from the Linux build:
    echo   xilinx-zc702-2025.2\images\linux\zynq_fsbl.elf
    echo to: %IMG_DIR%\
    echo.
    pause
    exit /b 1
)

for %%F in ("%BOOTBIN%") do set BOOTBIN_SIZE=%%~zF
echo Checking boot artifacts...
echo   BOOT.BIN : %BOOTBIN% (%BOOTBIN_SIZE% bytes^)
echo   FSBL     : %FSBL%
echo.

:: ------------------------------------------------------------------
:: Remind user to set JTAG boot mode
:: ------------------------------------------------------------------
echo IMPORTANT: Before continuing, make sure the board is in JTAG boot mode:
echo   SW1-1 = ON   ^(MIO4^)
echo   SW1-2 = ON   ^(MIO5^)
echo   Then power-cycle the board.
echo.
pause

:: ------------------------------------------------------------------
:: Program the QSPI flash via Vivado Hardware Manager (batch mode)
:: The Tcl script flash_zpi.tcl (in the same folder) drives Vivado's
:: program_hw_cfgmem to erase, write, and verify the QSPI flash.
:: ------------------------------------------------------------------
echo Programming QSPI flash via Vivado Hardware Manager...
echo ^(This takes about 3-5 minutes -- do not disconnect the cable^)
echo.

set FLASH_TCL=%~dp0flash_zpi.tcl
set FLASH_LOG=%TEMP%\flash_zpi.log

:: Use forward slashes in the path — Tcl requires them on Windows
set BOOTBIN_FWD=%BOOTBIN:\=/%
set FSBL_FWD=%FSBL:\=/%

call "%VIVADO%" -mode batch -source "%FLASH_TCL%" -tclargs "%BOOTBIN_FWD%" "%FSBL_FWD%" -nojournal -nolog > "%FLASH_LOG%" 2>&1
set FLASH_EXIT=!ERRORLEVEL!
type "%FLASH_LOG%"

:: Verify "FLASH DONE" marker is present in log
findstr /i "FLASH DONE" "%FLASH_LOG%" >nul 2>&1
set FLASH_MARKER=!ERRORLEVEL!

if !FLASH_EXIT! neq 0 (
    echo.
    echo ERROR: Vivado exited with code !FLASH_EXIT!
    echo.
    echo Possible causes:
    echo   - Board not in JTAG boot mode ^(SW1-1=ON, SW1-2=ON^)
    echo   - Cable not connected or driver not installed
    echo   - No compatible flash part found ^(see log above^)
    del "%FLASH_LOG%" >nul 2>&1
    pause
    exit /b !FLASH_EXIT!
)

if !FLASH_MARKER! neq 0 (
    echo.
    echo ERROR: Flash write did not complete successfully.
    echo Check the log output above for details.
    del "%FLASH_LOG%" >nul 2>&1
    pause
    exit /b 1
)

del "%FLASH_LOG%" >nul 2>&1

echo.
echo FLASH PROGRAMMING COMPLETE
echo.
echo ==============================================================
echo  Flash complete. Next steps:
echo    1. Set Z-Pi boot mode to QSPI:
echo       SW1-1 = ON   ^(MIO4^)
echo       SW1-2 = OFF  ^(MIO5^)
echo    2. Power-cycle the board
echo    3. Open serial console ^(115200 8N1^) on the COM port
echo       assigned to the CH340N USB-UART bridge ^(USBC2 port^)
echo ==============================================================
echo.
pause
