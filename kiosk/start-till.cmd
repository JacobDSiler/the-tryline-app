@echo off
rem ============================================================
rem  The Tryline - Staff Till launcher (silent printing)
rem
rem  Double-click this file to open the till screen in its own
rem  Chrome window that auto-prints tickets/receipts with NO
rem  print dialog popping up.
rem
rem  IMPORTANT: this works even if Chrome is already open for
rem  normal browsing, because it starts Chrome with its own
rem  separate profile folder (see PROFILE below). That is what
rem  makes --kiosk-printing actually take effect - if you instead
rem  launch a kiosk window from an *already running* Chrome, it
rem  silently ignores the --kiosk-printing flag and you get the
rem  normal print dialog, which is what was happening before.
rem ============================================================

setlocal

set "URL=https://tryline-coffee-and-food.netlify.app/till.html"
set "PROFILE=%LOCALAPPDATA%\TrylineKiosk\Till"

set "CHROME=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" set "CHROME=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" set "CHROME=%LocalAppData%\Google\Chrome\Application\chrome.exe"

if not exist "%CHROME%" (
  echo Could not find Chrome in the usual install locations.
  echo Edit this file and set CHROME to the full path of chrome.exe.
  pause
  exit /b 1
)

rem --autoplay-policy=no-user-gesture-required lets the new-order/print
rem chime play on its own, since nobody taps this screen anymore now
rem that printing is automatic - without this flag, Chrome blocks all
rem audio until the page gets a click, which on an unattended kiosk
rem screen may never happen.
start "" "%CHROME%" --kiosk-printing --autoplay-policy=no-user-gesture-required --app="%URL%" --user-data-dir="%PROFILE%" --start-maximized --no-first-run --no-default-browser-check --disable-session-crashed-bubble --disable-features=TranslateUI

endlocal
