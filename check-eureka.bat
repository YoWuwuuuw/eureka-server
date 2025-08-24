@echo off
echo Checking Eureka Server status...
echo.

echo Testing connection to http://localhost:8761...
powershell -Command "try { $response = Invoke-WebRequest -Uri 'http://localhost:8761' -UseBasicParsing -TimeoutSec 5; if ($response.StatusCode -eq 200) { Write-Host 'SUCCESS: Eureka Server is running!' -ForegroundColor Green; Write-Host 'You can access it at: http://localhost:8761' -ForegroundColor Cyan; } } catch { Write-Host 'ERROR: Eureka Server is not responding' -ForegroundColor Red; }"

echo.
echo Press any key to continue...
pause >nul
