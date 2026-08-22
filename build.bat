@echo off
setlocal
if /I "%1"=="/s" set SILENT=1
where node >nul 2>nul || (echo Node.js is required. Install it with winget before continuing.&exit /b 1)
call npm ci || exit /b 1
call npm run build || exit /b 1
if defined SILENT exit /b 0
choice /M "Launch Linux Image Forge"
if errorlevel 2 exit /b 0
start "Linux Image Forge" cmd /c "npm start"
