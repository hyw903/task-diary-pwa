@echo off
chcp 65001 >nul
setlocal
set "APP=%~dp0index.html"
set "BR="
if exist "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" set "BR=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if not defined BR if exist "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe" set "BR=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
if not defined BR if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" set "BR=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not defined BR if exist "%LocalAppData%\Google\Chrome\Application\chrome.exe" set "BR=%LocalAppData%\Google\Chrome\Application\chrome.exe"
if not defined BR (
  echo 没找到 Edge 或 Chrome，请直接用浏览器打开 index.html
  pause
  exit /b
)
start "" "%BR%" --app="file:///%APP:\=/%" --user-data-dir="%~dp0.appdata" --window-size=460,880
exit
