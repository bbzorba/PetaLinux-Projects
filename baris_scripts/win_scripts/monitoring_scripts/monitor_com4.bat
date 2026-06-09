@echo off
setlocal

set SCRIPT_DIR=%~dp0
set PS_SCRIPT=%SCRIPT_DIR%monitor_com4.ps1

if not exist "%PS_SCRIPT%" (
    echo ERROR: monitor_com4.ps1 not found at:
    echo   %PS_SCRIPT%
    pause
    exit /b 1
)

echo ==============================================================
echo  Z-Pi UART Boot Monitor (COM4)
echo ==============================================================
echo.
echo Opening COM4 at 115200 8N1 for up to 180 seconds...
echo.

powershell -NoProfile -ExecutionPolicy Bypass -File "%PS_SCRIPT%" -ComPort COM4 -BaudRate 115200 -TimeoutSec 180
set EXITCODE=%ERRORLEVEL%

if %EXITCODE%==0 (
    echo.
    echo SUCCESS: Linux boot appears healthy.
    pause
    exit /b 0
)

if %EXITCODE%==2 (
    echo.
    echo WARNING: Timed out before full boot confirmation.
    echo Check power, boot switches, and cable connection.
    pause
    exit /b 2
)

if %EXITCODE%==3 (
    echo.
    echo ERROR: Fatal boot error detected in UART output.
    pause
    exit /b 3
)

echo.
echo ERROR: UART monitor could not start correctly. Exit code: %EXITCODE%
pause
exit /b %EXITCODE%
