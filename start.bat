@echo off
REM Start the dev server in a new PowerShell window and open the default browser
pushd %~dp0

IF EXIST ".venv\Scripts\Activate.ps1" (
  start "" powershell -NoExit -Command ". .\.venv\Scripts\Activate.ps1; python -u server.py"
) ELSE (
  start "" powershell -NoExit -Command "python -u server.py"
)

REM Wait briefly then open the browser to the dev URL
timeout /t 2 /nobreak >nul
start "" "http://localhost:3000"
popd
