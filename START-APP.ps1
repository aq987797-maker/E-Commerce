# Multivendor E-Commerce Platform Starter
# Save this as: start-app.ps1

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "Starting Multivendor E-Commerce Platform" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# Start MongoDB
Write-Host "Starting MongoDB..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "mongod" -WindowStyle Normal

# Wait a bit for MongoDB to start
Start-Sleep -Seconds 3

# Start Backend
Write-Host "Starting Backend Server (port 5000)..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-Command", "cd 'c:\xampp\htdocs\multivendor-ecommerce\backend'; npm run dev" -WindowStyle Normal

# Wait for backend to start
Start-Sleep -Seconds 5

# Start Frontend
Write-Host "Starting Frontend (port 3000)..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-Command", "cd 'c:\xampp\htdocs\multivendor-ecommerce\frontend'; npm start" -WindowStyle Normal

# Wait and then open browser
Start-Sleep -Seconds 7

Write-Host ""
Write-Host "==========================================" -ForegroundColor Green
Write-Host "Launching browser at http://localhost:3000" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Green
Write-Host ""

Start-Process "http://localhost:3000"

Write-Host "All services are starting!" -ForegroundColor Green
Write-Host "If browser doesn't open, visit: http://localhost:3000" -ForegroundColor Yellow
