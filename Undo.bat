@echo off
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0remap-remote.ps1" -Undo
pause
