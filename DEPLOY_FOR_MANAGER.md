# 🖥️ Deploy Chatbot for Manager to Access

## Goal: Manager opens chatbot from their PC on the same network

## 📋 Simple Steps

### Step 1: Find Your Computer's IP Address

**Easiest Method (PowerShell):**
1. Right-click Start Menu → Windows PowerShell
2. Copy and paste this command:
   ```powershell
   Get-NetIPAddress -AddressFamily IPv4 | Where-Object {$_.InterfaceAlias -notlike "*Loopback*" -and $_.IPAddress -notlike "169.254.*"} | Select-Object IPAddress, InterfaceAlias
   ```
3. Copy the IP address shown (e.g., `192.168.1.100`)

**Or Command Prompt Method:**
1. Press `Win + R`, type `cmd`, press Enter
2. Type: `ipconfig`
3. Look for "IPv4 Address" under your network adapter (not 127.0.0.1)
   - Example: `192.168.1.100`

### Step 2: Allow Firewall Access

**Important:** Run PowerShell **as Administrator**:

1. Right-click Start Menu → **Windows PowerShell (Admin)**
2. Copy and paste this command:
   ```powershell
   New-NetFirewallRule -DisplayName "Prosonic Chatbot" -Direction Inbound -Protocol TCP -LocalPort 5000 -Action Allow
   ```
3. Press Enter
4. You should see confirmation

**Or Manual Method:**
1. Open Windows Defender Firewall
2. Click "Allow an app through firewall"
3. Click "Change Settings" → "Allow another app"
4. Browse to `python.exe`
5. Check both "Private" and "Public"
6. Click OK

### Step 3: Start the Chatbot

**On YOUR PC:**

1. Open PowerShell or Command Prompt in the chatbot folder
2. Run:
   ```bash
   python app.py
   ```
3. You should see:
   ```
   * Running on http://0.0.0.0:5000
   ```
4. **Keep this window open!**

### Step 4: Share URL with Manager

**Give your manager this URL:**

```
http://YOUR_IP_ADDRESS:5000
```

**Example:**
```
http://192.168.1.100:5000
```

Replace `YOUR_IP_ADDRESS` with the IP you found in Step 1.

### Step 5: Manager Opens on Their PC

**Your manager should:**

1. Make sure they're on the **same WiFi/network** as you
2. Open any web browser (Chrome, Edge, Firefox)
3. Type the URL you gave them: `http://192.168.1.100:5000`
4. Press Enter
5. **Chatbot opens!** ✅

---

## 🎯 Quick Script to Get Everything Ready

I've created a script that does all of this automatically! 

**Run this PowerShell script:**
1. Right-click `deploy_local_network.ps1`
2. Select "Run with PowerShell" (or "Run as Administrator")
3. It will:
   - Find your IP address
   - Configure firewall
   - Start the chatbot
   - Show you the URL to share

---

## ⚠️ Important Notes

### ✅ Make Sure:

1. **Both PCs on same network** - Manager must be on same WiFi/network as you
2. **Firewall allows access** - Step 2 is important!
3. **Chatbot is running** - Keep the window open on your PC
4. **Correct IP address** - Share the network IP, not localhost

### ❌ Common Issues:

**Manager can't access:**
- Check both PCs are on same network
- Check firewall is configured (Step 2)
- Check chatbot is running (Step 3)
- Try disabling antivirus temporarily to test

**Wrong IP address:**
- Don't use `127.0.0.1` or `localhost`
- Use the network IP address (usually starts with `192.168.`)

**Port 5000 already in use:**
- Change port in `.env` file:
  ```
  PORT=8080
  ```
- Then use: `http://YOUR_IP:8080`

---

## 📝 Summary

1. **Your PC**: Run `python app.py` (keep it running)
2. **Find your IP**: Use `ipconfig` or PowerShell command
3. **Allow Firewall**: Run firewall command as Administrator
4. **Share URL**: Give manager `http://YOUR_IP:5000`
5. **Manager**: Opens URL in browser on same network

**That's it!** Your manager can now access the chatbot from their PC! 🎉


