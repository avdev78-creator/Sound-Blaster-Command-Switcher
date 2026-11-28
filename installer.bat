@echo off
title Installation de Sound Blaster Switcher

:: 1. Demande automatique des droits administrateur
fltmc >nul 2>&1 || (
    echo Demande des droits administrateur...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs" >nul 2>&1
    if errorlevel 1 (
        echo.
        echo [ERREUR] Veuillez faire un clic droit sur ce fichier et choisir "Executer en tant qu'administrateur".
        pause
    )
    exit /b
)

set "EXE_NAME=SoundBlasterSwitcher.exe"
set "SOURCE_EXE=%~dp0%EXE_NAME%"
set "INSTALL_DIR=%ProgramFiles%\Sound Blaster Switcher"
set "DEST_EXE=%INSTALL_DIR%\%EXE_NAME%"

echo Verification de %EXE_NAME%...
if not exist "%SOURCE_EXE%" (
    echo [ERREUR] Fichier introuvable : "%SOURCE_EXE%"
    pause
    exit /b 1
)

echo Fermeture de l'application si elle est deja ouverte...
taskkill /F /IM "%EXE_NAME%" >nul 2>&1
timeout /t 1 /nobreak >nul

echo Creation du dossier d'installation...
if not exist "%INSTALL_DIR%" mkdir "%INSTALL_DIR%"

echo Copie des fichiers...
copy /Y "%SOURCE_EXE%" "%DEST_EXE%" >nul
if errorlevel 1 (
    echo [ERREUR] Impossible de copier le fichier. Verifiez votre antivirus.
    pause
    exit /b 1
)

echo Ajout au demarrage de Windows...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v "SoundBlasterSwitcher" /t REG_SZ /d "\"%DEST_EXE%\"" /f >nul

echo Lancement du programme...
start "" "%DEST_EXE%"

echo.
echo ===================================================
echo  Installation terminee avec succes !
echo  Dossier : %INSTALL_DIR%
echo ===================================================
echo.
pause
