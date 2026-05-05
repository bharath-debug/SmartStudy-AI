# Start the dev server and open the app in the default browser
Set-StrictMode -Version Latest

# Move to the script directory (project folder)
Set-Location -Path $PSScriptRoot

# If a virtualenv activation script exists, start a new PowerShell running the activation and server
if (Test-Path ".venv\Scripts\Activate.ps1") {
    Start-Process -FilePath "powershell" -ArgumentList "-NoExit","-Command",". .\.venv\Scripts\Activate.ps1; python -u server.py" -WindowStyle Normal
} else {
    # Fallback: start server without venv
    Start-Process -FilePath "powershell" -ArgumentList "-NoExit","-Command","python -u server.py" -WindowStyle Normal
}

# Give the server a moment and open the browser to the dev URL
Start-Sleep -Seconds 1
Start-Process "http://localhost:3000"
