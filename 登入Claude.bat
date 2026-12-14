@echo off
rem Teacher Office: sign Claude Code in again. Keep this file ASCII-only.
chcp 65001 >nul
title Sign in to Claude
set "CL="
where claude >nul 2>nul && set "CL=claude"
if not defined CL if exist "%USERPROFILE%\.local\bin\claude.exe" set "CL=%USERPROFILE%\.local\bin\claude.exe"
if not defined CL if exist "%APPDATA%\npm\claude.cmd" set "CL=%APPDATA%\npm\claude.cmd"
if not defined CL (
  echo  [!] Claude Code was not found on this computer.
  pause
  exit /b 1
)
echo.
echo  A web page will open. Sign in with your Claude account and approve.
echo  When this window says the login worked, close it and send your command again.
echo.
call "%CL%" auth login
echo.
pause
