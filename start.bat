@echo off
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
