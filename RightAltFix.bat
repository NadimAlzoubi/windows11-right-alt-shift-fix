@echo off
setlocal EnableExtensions

title Windows 11 - Right Alt + Shift Language Fix
color 0A

set "REGKEY=HKLM\SYSTEM\CurrentControlSet\Control\Keyboard Layout"
set "BACKUP=%~dp0ScancodeMap-backup.reg"

:: =========================================================
:: Administrator check
:: =========================================================

net session >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo =================================================
    echo   Administrator privileges are required.
    echo =================================================
    echo.
    echo Please right-click this file and select:
    echo "Run as administrator"
    echo.
    pause
    exit /b 1
)

:MENU

cls
echo.
echo =================================================
echo      Windows 11 - Right Alt + Shift Fix
echo =================================================
echo.
echo   [1] Install Right Alt language-switch fix
echo   [2] Restore previous configuration
echo   [3] Exit
echo.
echo =================================================
echo.

choice /C 123 /N /M "Select an option [1-3]: "

if errorlevel 3 goto EXIT
if errorlevel 2 goto REMOVE
if errorlevel 1 goto INSTALL


:: =========================================================
:: INSTALL
:: =========================================================

:INSTALL

cls
echo.
echo =================================================
echo             INSTALLING THE FIX
echo =================================================
echo.

echo [1/4] Checking existing Scancode Map...

reg query "%REGKEY%" /v "Scancode Map" >nul 2>&1

if %errorlevel%==0 (
    echo [INFO] An existing Scancode Map was found.
) else (
    echo [INFO] No existing Scancode Map was found.
)

echo.
echo [2/4] Creating registry backup...

reg export "%REGKEY%" "%BACKUP%" /y >nul 2>&1

if not exist "%BACKUP%" (
    echo.
    echo [ERROR] Could not create the backup.
    echo.
    echo No changes were made.
    echo.
    pause
    goto MENU
)

echo [OK] Backup created:
echo      "%BACKUP%"

echo.
echo [3/4] Applying Right Alt -> Left Alt mapping...

reg add "%REGKEY%" ^
 /v "Scancode Map" ^
 /t REG_BINARY ^
 /d 000000000000000002000000380038E000000000 ^
 /f

if %errorlevel% neq 0 (
    echo.
    echo [ERROR] Registry modification failed.
    echo.
    pause
    goto MENU
)

echo [OK] Registry modification successful.

echo.
echo [4/4] Verifying...

reg query "%REGKEY%" /v "Scancode Map"

if %errorlevel% neq 0 (
    echo.
    echo [ERROR] Verification failed.
    echo.
    pause
    goto MENU
)

echo.
echo =================================================
echo   FIX INSTALLED SUCCESSFULLY
echo =================================================
echo.
echo Right Alt is now mapped as Left Alt.
echo.
echo A Windows restart is required.
echo.

choice /C YN /N /M "Restart Windows now? [Y/N]: "

if errorlevel 2 goto MENU
if errorlevel 1 shutdown /r /t 5

exit /b 0


:: =========================================================
:: REMOVE / RESTORE
:: =========================================================

:REMOVE

cls
echo.
echo =================================================
echo          RESTORE PREVIOUS CONFIGURATION
echo =================================================
echo.

if not exist "%BACKUP%" (
    echo [ERROR] Backup file was not found.
    echo.
    echo Expected location:
    echo "%BACKUP%"
    echo.
    echo Nothing was changed.
    echo.
    pause
    goto MENU
)

echo [OK] Backup found:
echo      "%BACKUP%"
echo.

choice /C YN /N /M "Restore this backup? [Y/N]: "

if errorlevel 2 goto MENU

echo.
echo [1/2] Restoring registry...

reg import "%BACKUP%"

if %errorlevel% neq 0 (
    echo.
    echo [ERROR] Registry restoration failed.
    echo.
    pause
    goto MENU
)

echo [OK] Previous configuration restored.

echo.
echo [2/2] Restoration complete.
echo.
echo A Windows restart is required.
echo.

choice /C YN /N /M "Restart Windows now? [Y/N]: "

if errorlevel 2 goto MENU
if errorlevel 1 shutdown /r /t 5

exit /b 0


:: =========================================================
:: EXIT
:: =========================================================

:EXIT

cls
echo.
echo Goodbye.
echo.
timeout /t 2 >nul
exit /b 0
