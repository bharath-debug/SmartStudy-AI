# SmartStudy-AI — Quick launch

To start the dev server and open the app in your default browser on Windows, use one of these options from the project folder (SmartStudy-AI-main):

- Double-click `start.bat` — opens a PowerShell window that runs the server and then opens `http://localhost:3000`.
- Right-click `start.ps1` and choose "Run with PowerShell" — starts the server (using the project's `.venv` if present) and opens the browser.

If you prefer to run commands manually in an integrated terminal:

```powershell
cd "path\to\SmartStudy-AI-main\SmartStudy-AI-main"
python -m venv .venv             # optional, if you want a virtualenv
. .\.venv\Scripts\Activate.ps1
python -u server.py
```

Open `http://localhost:3000` in any browser after the server reports it's running.
