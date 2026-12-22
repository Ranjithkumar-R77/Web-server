@echo off
echo Building and starting the Docker web server...
docker compose up -d --build
if errorlevel 1 (
  echo Deployment failed. Check that Docker Desktop is running.
  pause
  exit /b 1
)
echo.
echo Open http://localhost:8080 in your browser.
docker compose ps
pause
