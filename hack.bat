@echo off

REM Lancer le script PowerShell COMPLETEMENT CACHE
powershell -ExecutionPolicy Bypass -NoProfile -WindowStyle Hidden -Command "& '%~dp0hack.ps1'"
