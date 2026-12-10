@echo off
rem ============================================================
rem  The Tryline - Kitchen Screen launcher (silent printing)
rem
rem  Same idea as start-till.cmd, but for kitchen.html, with its
rem  own separate browser profile so it can run side by side with
rem  the till window (or on a second screen/device) without the
rem  two interfering with each other.
rem ============================================================

setlocal

set "URL=https://tryline-coffee-and-food.netlify.app/kitchen.html"
set "PROFILE=%LOCALAPPDATA%\TrylineKiosk\Kitchen"

set "CHROME=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" set "CHROME=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" set "CHROME=%LocalAppData%\Google\Chrome\Application\chrome.exe"

if not exist "%CHROME%" (
  echo Could not find Chrome in the usual install locations.
  echo Edit this file and set CHROME to the full path of chrome.exe.
  pause
  exit /b 1
)

start "" "%CHROME%" --kiosk-printing --app="%URL%" --user-data-dir="%PROFILE%" --start-maximized --no-first-run --no-default-browser-check --disable-session-crashed-bubble --disable-features=TranslateUI

endlocal
