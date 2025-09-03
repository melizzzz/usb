@echo off
echo.
echo ================================================
echo    ARRET D'URGENCE - LIBERATION DU SYSTEME
echo ================================================
echo.

REM Tuer TOUS les processus PowerShell (meme caches)
echo [1/7] Arret FORCE de tous les processus PowerShell...
taskkill /f /im powershell.exe >nul 2>&1
taskkill /f /im pwsh.exe >nul 2>&1
wmic process where "name='powershell.exe'" delete >nul 2>&1
wmic process where "name='pwsh.exe'" delete >nul 2>&1
wmic process where "CommandLine like '%%hack.ps1%%'" delete >nul 2>&1

REM Tuer TOUS les processus CMD
echo [2/7] Arret FORCE de tous les processus CMD...
taskkill /f /im cmd.exe >nul 2>&1
wmic process where "name='cmd.exe'" delete >nul 2>&1

REM Tuer Windows Media Player et processus audio
echo [3/7] Arret FORCE des processus audio...
taskkill /f /im wmplayer.exe >nul 2>&1
taskkill /f /im "Windows Media Player.exe" >nul 2>&1
taskkill /f /im mplayer2.exe >nul 2>&1

REM Tuer les processus de surveillance et jobs
echo [4/7] Arret des processus de surveillance...
taskkill /f /fi "WINDOWTITLE eq *PowerShell*" >nul 2>&1
taskkill /f /fi "WINDOWTITLE eq *Windows Help*" >nul 2>&1
taskkill /f /fi "WINDOWTITLE eq *INDESTRUCTIBLE*" >nul 2>&1
taskkill /f /fi "WINDOWTITLE eq *ALERTE SECURITE*" >nul 2>&1

REM Fermer TOUTES les fenêtres de dialogue d'alerte
echo [5/7] Fermeture FORCE des fenetres d'alerte...
taskkill /f /fi "WINDOWTITLE eq *SECURITE*" >nul 2>&1
taskkill /f /fi "WINDOWTITLE eq *COMPROMIS*" >nul 2>&1

REM Debloquer FORCEMENT la souris
echo [6/7] DEBLOQUAGE FORCE de la souris...
powershell -WindowStyle Hidden -ExecutionPolicy Bypass -Command "
try {
    Add-Type @'
using System;
using System.Runtime.InteropServices;
public class MouseBlocker {
    [DllImport(\"user32.dll\")]
    public static extern bool BlockInput(bool fBlockIt);
}
'@
    [MouseBlocker]::BlockInput(`$false)
    Write-Host 'Souris debloquee avec succes'
} catch {
    Write-Host 'Erreur debloquage souris - tentative alternative'
}
" >nul 2>&1

REM Nettoyer les fichiers temporaires du hack
echo [7/7] Nettoyage des fichiers temporaires...
del "%TEMP%\hack_cmd_*.bat" >nul 2>&1

echo.
echo ================================================
echo           SYSTEME COMPLETEMENT LIBERE !
echo ================================================
echo.
echo ✓ Tous les processus PowerShell arretes
echo ✓ Tous les processus CMD arretes  
echo ✓ Audio completement arrete
echo ✓ Souris debloquee
echo ✓ Fichiers temporaires nettoyes
echo.
echo La simulation est COMPLETEMENT arretee.
echo.
pause
