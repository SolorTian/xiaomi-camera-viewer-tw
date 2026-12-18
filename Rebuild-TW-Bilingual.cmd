@echo off
cd /d "%~dp0"
if not exist "scripts\build.ps1" goto wrong
if not exist "third_party\imgui\imgui.h" goto deps
echo Building Xiaomi Viewer TW bilingual x64...
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\build.ps1" -Architecture x64 -Package
if errorlevel 1 goto failed
explorer "%~dp0dist"
pause
exit /b 0
:wrong
echo Extract this patch into the original xiaomi-camera-viewer-0.7.13 source folder.
pause
exit /b 1
:deps
echo Existing dependencies not found. Use your original Build-Taiwan-x64.cmd first.
pause
exit /b 1
:failed
echo Build failed. Keep your original working version.
pause
exit /b 1
