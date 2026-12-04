@echo off
setlocal
cd /d "%~dp0"
set "GAME=%~dp0robot-menu.html"

REM Demarre le jeu en mode KIOSK (plein ecran sans barre du navigateur)
REM et autorise l'autoplay audio/video pour l'intro et la musique du title screen.
if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" (
  start "" "%ProgramFiles%\Google\Chrome\Application\chrome.exe" --kiosk --autoplay-policy=no-user-gesture-required --disable-pinch --user-data-dir="%TEMP%\ROBOT-Kiosk-Chrome" "%GAME%"
  exit /b
)
if exist "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" (
  start "" "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" --kiosk --autoplay-policy=no-user-gesture-required --disable-pinch --user-data-dir="%TEMP%\ROBOT-Kiosk-Chrome32" "%GAME%"
  exit /b
)
if exist "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" (
  start "" "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" --kiosk --autoplay-policy=no-user-gesture-required --edge-kiosk-type=fullscreen --disable-pinch --user-data-dir="%TEMP%\ROBOT-Kiosk-Edge32" "%GAME%"
  exit /b
)
if exist "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe" (
  start "" "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe" --kiosk --autoplay-policy=no-user-gesture-required --edge-kiosk-type=fullscreen --disable-pinch --user-data-dir="%TEMP%\ROBOT-Kiosk-Edge" "%GAME%"
  exit /b
)
where chrome.exe >nul 2>nul && (start "" chrome.exe --kiosk --autoplay-policy=no-user-gesture-required --disable-pinch --user-data-dir="%TEMP%\ROBOT-Kiosk-ChromePath" "%GAME%" & exit /b)
where msedge.exe >nul 2>nul && (start "" msedge.exe --kiosk --autoplay-policy=no-user-gesture-required --edge-kiosk-type=fullscreen --disable-pinch --user-data-dir="%TEMP%\ROBOT-Kiosk-EdgePath" "%GAME%" & exit /b)
echo Chrome ou Microsoft Edge est introuvable.
echo Installe l'un de ces navigateurs, puis relance ce fichier.
pause
