@echo off
setlocal
if /I "%1"=="/s" set SILENT=1
call build.bat /s || exit /b 1
call npm run dist || exit /b 1
echo Unsigned Squirrel.Windows installer is under dist\
if defined SILENT exit /b 0
pause
