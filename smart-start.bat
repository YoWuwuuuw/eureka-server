@echo off
echo Smart Eureka Server Starter
echo ===========================
echo.

echo Checking if port 8761 is in use...
powershell -Command "try { $conn = Get-NetTCPConnection -LocalPort 8761 -ErrorAction SilentlyContinue; if ($conn) { Write-Host 'Port 8761 is in use. Stopping the process...' -ForegroundColor Yellow; $processId = $conn.OwningProcess; Stop-Process -Id $processId -Force; Write-Host 'Process stopped successfully.' -ForegroundColor Green; Start-Sleep -Seconds 2; } else { Write-Host 'Port 8761 is available.' -ForegroundColor Green; } } catch { Write-Host 'Port 8761 is available.' -ForegroundColor Green; }"

echo.
echo Starting Eureka Server...
echo.
echo Make sure you have Java 17+ installed and Maven is in your PATH
echo.
echo Eureka Server will be available at: http://localhost:8761
echo.
echo Press Ctrl+C to stop the server
echo.

mvn spring-boot:run

pause
