@echo off
cls
echo =========================================
echo Starting Multivendor E-Commerce Platform
echo =========================================
echo.
echo Starting MongoDB...
start cmd /k "mongod"
timeout /t 3

echo.
echo Starting Backend Server (port 5000)...
start cmd /k "cd /d c:\xampp\htdocs\multivendor-ecommerce\backend && npm run dev"
timeout /t 5

echo.
echo Starting Frontend (port 3000)...
start cmd /k "cd /d c:\xampp\htdocs\multivendor-ecommerce\frontend && npm start"
timeout /t 3

echo.
echo =========================================
echo All services started!
echo Opening browser...
echo =========================================
timeout /t 5
start http://localhost:3000

echo.
echo Platform will open in your browser automatically
echo If not, go to: http://localhost:3000
pause
