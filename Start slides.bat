@echo off
rem Opens the slides full screen in Microsoft Edge, with video autoplay allowed.
rem Arrow keys or a clicker change slides. Press Alt+F4 to close.
set "EDGE=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if not exist "%EDGE%" set "EDGE=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
start "" "%EDGE%" --user-data-dir="%TEMP%\fast-adaptation-slides" --no-first-run --kiosk "%~dp0slides.html" --edge-kiosk-type=fullscreen --autoplay-policy=no-user-gesture-required
