@echo off
chcp 65001 >nul
set "CIL=%USERPROFILE%\Documents\OpenTTD"
for /f "usebackq delims=" %%D in (`powershell -NoProfile -Command "[Environment]::GetFolderPath('MyDocuments')"`) do set "CIL=%%D\OpenTTD"
if not exist "%~dp0newgrf\CZTR_Tram_set-2.2.0\CZTR_Tram_set.grf" if not exist "%CIL%\newgrf\CZTR_Tram_set-2.2.0\CZTR_Tram_set.grf" (
  echo Chybi CZTR Tram Set. Stahni si OpenTTD_CR.zip z Releases, tam je vsechno.
  pause
  exit /b 1
)
xcopy "%~dp0newgrf" "%CIL%\newgrf" /E /I /Y >nul
if errorlevel 1 goto chyba
if not exist "%CIL%\save" mkdir "%CIL%\save"
copy /Y "%~dp0mapa\cesko.sav" "%CIL%\save\cesko.sav" >nul
if errorlevel 1 goto chyba
copy /Y "%~dp0mapa\cesko-linky.sav" "%CIL%\save\cesko-linky.sav" >nul
if errorlevel 1 goto chyba
echo Hotovo! Zapni OpenTTD, dej Nahrat hru a vyber cesko (bez vozidel) nebo cesko-linky (s prazskymi tramvajemi).
pause
exit /b 0
:chyba
echo Instalace se nepovedla.
pause
