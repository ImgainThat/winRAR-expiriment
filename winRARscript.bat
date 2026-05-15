@echo off
SET INSTALLER_NAME=winrar-7-12-0.exe
SET WINRAR_PATH=%ProgramFiles%\WinRAR\WinRAR.exe

:: 1. Install WinRAR Silently
echo Installing WinRAR...
start /wait "" "%~dp0%winrar-7-12-0.exe%" /S
echo Installation complete.

:: 2. Verify Installation
if exist "%WINRAR_PATH%" (
    echo WinRAR found at %WINRAR_PATH%
) else (
    echo Error: WinRAR installation failed or path is different.
    pause
    exit /r
)

:: 3. Run a Task (Example: Compress a folder)
:: Usage: a (add to archive) -r (recursive)
echo Running WinRAR task...
"%WINRAR_PATH%" a -r "C:\Backup\MyArchive.rar" "C:\"

echo Task complete!
pause
