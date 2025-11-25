# Prosonic Chatbot - Local Network Deployment Script (PowerShell)
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Prosonic Chatbot - Local Network Deployment" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if running as Administrator
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

if (-not $isAdmin) {
    Write-Host "⚠️  WARNING: Not running as Administrator" -ForegroundColor Yellow
    Write-Host "   Some features may not work properly" -ForegroundColor Yellow
    Write-Host ""
}

# Get IP Address
Write-Host "[1/5] Getting your IP address..." -ForegroundColor Green
$ipAddress = (Get-NetIPAddress -AddressFamily IPv4 | Where-Object {$_.InterfaceAlias -notlike "*Loopback*" -and $_.IPAddress -notlike "169.254.*"} | Select-Object -First 1).IPAddress

if (-not $ipAddress) {
    Write-Host "❌ Could not find IP address" -ForegroundColor Red
    exit 1
}

Write-Host "   Your IP Address: $ipAddress" -ForegroundColor Cyan
Write-Host ""

# Install Dependencies
Write-Host "[2/5] Installing dependencies..." -ForegroundColor Green
pip install -r requirements.txt
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Failed to install dependencies" -ForegroundColor Red
    exit 1
}
Write-Host ""

# Configure Firewall
Write-Host "[3/5] Configuring Windows Firewall..." -ForegroundColor Green
$firewallRule = Get-NetFirewallRule -DisplayName "Prosonic Chatbot" -ErrorAction SilentlyContinue

if (-not $firewallRule) {
    if ($isAdmin) {
        try {
            New-NetFirewallRule -DisplayName "Prosonic Chatbot" -Direction Inbound -Protocol TCP -LocalPort 5000 -Action Allow -ErrorAction Stop
            Write-Host "   ✅ Firewall rule created" -ForegroundColor Green
        } catch {
            Write-Host "   ⚠️  Could not create firewall rule: $_" -ForegroundColor Yellow
            Write-Host "   You may need to allow port 5000 manually" -ForegroundColor Yellow
        }
    } else {
        Write-Host "   ⚠️  Run as Administrator to auto-configure firewall" -ForegroundColor Yellow
        Write-Host "   Or manually allow port 5000 through Windows Firewall" -ForegroundColor Yellow
    }
} else {
    Write-Host "   ✅ Firewall rule already exists" -ForegroundColor Green
}
Write-Host ""

# Display URLs
Write-Host "[4/5] Deployment Information" -ForegroundColor Green
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Chatbot is ready!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Local URL:    http://localhost:5000" -ForegroundColor Yellow
Write-Host "Network URL:  http://$ipAddress:5000" -ForegroundColor Yellow
Write-Host ""
Write-Host "Share the Network URL with your employees!" -ForegroundColor Cyan
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Start Chatbot
Write-Host "[5/5] Starting chatbot..." -ForegroundColor Green
Write-Host ""
Write-Host "Press Ctrl+C to stop the chatbot" -ForegroundColor Yellow
Write-Host ""

python app.py


