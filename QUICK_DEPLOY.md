# ⚡ Quick Deploy Guide - Get Running in 5 Minutes!

## 🎯 Fastest Option: Local Network Deployment

**Perfect for: Office employees, immediate access, free**

### Step 1: Run Deployment Script

**Option A: PowerShell (Recommended)**
1. Right-click on `deploy_local_network.ps1`
2. Select "Run with PowerShell" (or run as Administrator for auto firewall setup)
3. Wait for it to complete

**Option B: Batch File**
1. Double-click `deploy_local_network.bat`
2. Follow the prompts

### Step 2: Share the URL

The script will show you:
- **Your IP Address** (e.g., 192.168.1.100)
- **Network URL**: `http://YOUR_IP:5000`

Share this URL with employees:
```
http://192.168.1.100:5000
```

### Step 3: That's It! ✅

Employees can now access the chatbot from:
- Their computers on the same network
- Their phones connected to office WiFi
- Any device on the local network

---

## 🔧 Manual Setup (If Script Doesn't Work)

### 1. Find Your IP Address

**PowerShell:**
```powershell
Get-NetIPAddress -AddressFamily IPv4 | Where-Object {$_.InterfaceAlias -notlike "*Loopback*"}
```

**Command Prompt:**
```cmd
ipconfig
```
Look for "IPv4 Address"

### 2. Allow Firewall (Run PowerShell as Administrator)

```powershell
New-NetFirewallRule -DisplayName "Prosonic Chatbot" -Direction Inbound -Protocol TCP -LocalPort 5000 -Action Allow
```

### 3. Start Chatbot

```bash
python app.py
```

### 4. Share URL

Share: `http://YOUR_IP_ADDRESS:5000`

---

## 📱 Access from Mobile Phone

1. Connect phone to same WiFi network
2. Open browser
3. Go to: `http://YOUR_IP:5000`
4. Start chatting!

---

## ⚠️ Troubleshooting

### Can't access from other devices?

1. **Check Firewall**: Make sure port 5000 is allowed
2. **Check IP**: Make sure you're using the correct IP address
3. **Check Network**: Devices must be on the same network/WiFi
4. **Check App**: Make sure chatbot is running

### Port 5000 already in use?

Change port in `.env` file:
```
PORT=8080
```

Then use: `http://YOUR_IP:8080`

---

## ☁️ Need Cloud Deployment?

See `DEPLOYMENT_GUIDE.md` for:
- Render.com (Free tier)
- Heroku
- AWS EC2
- Railway.app

---

**That's it! Your chatbot is now accessible on the local network!** 🎉

