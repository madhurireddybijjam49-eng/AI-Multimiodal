$python = "C:\Users\ADMIN\anaconda3\python.exe"
$workdir = Split-Path -Parent $MyInvocation.MyCommand.Path

Write-Host "Starting Multimodal Backend on http://localhost:8000 ..."
Start-Process -FilePath $python -ArgumentList "-m", "uvicorn", "backend:app", "--host", "127.0.0.1", "--port", "8000" -WorkingDirectory $workdir

Start-Sleep -Seconds 2

Write-Host "Starting Multimodal Frontend on http://localhost:8502 ..."
Start-Process -FilePath $python -ArgumentList "-m", "streamlit", "run", "app.py", "--server.port", "8502", "--server.address", "127.0.0.1", "--server.headless", "true" -WorkingDirectory $workdir

Write-Host ""
Write-Host "Frontend URL: http://localhost:8502"
Write-Host "Backend  URL: http://localhost:8000"
Write-Host "Health Check: http://localhost:8000/health"
