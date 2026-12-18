@echo off
cd /d "%~dp0"
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\fetch-deps.ps1" -Architecture x64
if errorlevel 1 goto failed
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\build.ps1" -Architecture x64 -Package
if errorlevel 1 goto failed
explorer "%~dp0dist"
pause
exit /b 0
:failed
echo Build failed. Check the error above and the prerequisites in TAIWAN-README.txt.
pause
exit /b 1
