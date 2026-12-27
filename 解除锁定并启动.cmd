@echo off
setlocal
cd /d "%~dp0"
if not exist "%~dp0LightPPT.exe" (
  echo LightPPT.exe was not found next to this file.
  pause
  exit /b 1
)
set "LIGHTPPT_DIR=%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-ChildItem -LiteralPath $env:LIGHTPPT_DIR -File -Recurse -ErrorAction SilentlyContinue | Unblock-File -ErrorAction SilentlyContinue"
start "" "%~dp0LightPPT.exe"
endlocal
