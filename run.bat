@echo off
title Link Building Automation
cd /d "%~dp0"
if not exist venv\Scripts\activate.bat (
    echo First-time setup has not been done. Running install.bat...
    call install.bat
)
call venv\Scripts\activate.bat
echo Starting... your browser will open at http://localhost:8501
echo Keep this window open while you work. Close it to stop the application.
streamlit run app.py --server.port 8501 --browser.gatherUsageStats false
pause
