@echo off
chcp 65001 >nul
setlocal
title Christmas Tree - local server
cd /d "%~dp0"

set PORT=8123
set URL=http://127.0.0.1:%PORT%/

where node >nul 2>nul
if errorlevel 1 goto nonode

rem If the port is already serving, just open the browser instead of failing.
powershell -NoProfile -Command "try{$c=New-Object Net.Sockets.TcpClient;$c.Connect('127.0.0.1',%PORT%);$c.Close();exit 0}catch{exit 1}"
if not errorlevel 1 (
  echo Server already running on port %PORT% - opening browser...
  if /i "%~1"=="/nobrowser" exit /b 0
  start "" "%URL%"
  exit /b 0
)

echo Starting local server: %URL%
echo Close this window or press Ctrl+C to stop.
if /i "%~1"=="/nobrowser" (
  node server.mjs %PORT%
) else (
  node server.mjs %PORT% --open
)
if errorlevel 1 pause
exit /b 0

:nonode
echo.
echo Node.js not found.
echo Install Node.js from https://nodejs.org , or run a static server yourself:
echo     python -m http.server %PORT% --bind 127.0.0.1
echo then open %URL%
echo.
pause
exit /b 1
