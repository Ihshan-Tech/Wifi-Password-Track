@echo off
setlocal enabledelayedexpansion

echo List of all saved Wi-Fi profiles and their passwords:
echo.

for /f "tokens=2 delims=:" %%a in ('netsh wlan show profiles ^| findstr /R /C:"All User Profile" /C:"Perfil de todos los usuarios" /C:"Profils de tous les utilisateurs"') do (
    rem Trim leading spaces
    for /f "tokens=* delims= " %%b in ("%%a") do (
        set "profile=%%~b"
        echo ================================
        echo Wi-Fi Profile: !profile!
        echo ----------------
        rem Show full profile output so you can see the exact label (helpful for localization)
        netsh wlan show profile name="!profile!" key=clear
        echo.
        rem Try to extract common translations of the key line
        netsh wlan show profile name="!profile!" key=clear ^| findstr /C:"Key Content" /C:"Contenido de la clave" /C:"Contenu de la clé" /C:"Conteúdo da chave"
        echo.
    )
)

endlocal
pause
