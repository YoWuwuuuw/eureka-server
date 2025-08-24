@echo off
echo Testing Eureka Server...
echo.

echo Waiting for Eureka Server to start...
timeout /t 10 /nobreak >nul

echo Checking if Eureka Server is running on port 8761...
curl -s http://localhost:8761 >nul 2>&1
if %errorlevel% equ 0 (
    echo.
    echo SUCCESS: Eureka Server is running!
    echo You can access the Eureka Dashboard at: http://localhost:8761
    echo.
    echo Opening Eureka Dashboard in your default browser...
    start http://localhost:8761
) else (
    echo.
    echo ERROR: Eureka Server is not running on port 8761
    echo Please make sure the server is started first.
)

pause
