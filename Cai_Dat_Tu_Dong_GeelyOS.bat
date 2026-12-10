@echo off
title Geely OS by Nam Tran - Cai dat Tu dong cho Geely EX2
chcp 65001 >nul
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0ADB_Setup_EX2Cockpit.ps1" %*
echo.
pause
