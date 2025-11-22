# 🔧 Troubleshooting - Organization Can't Access Chatbot

## ✅ Quick Fix Steps

### Step 1: Verify Chatbot is Running
```bash
# Check if chatbot is running
netstat -an | findstr :5000
```

You should see: `TCP    0.0.0.0:5000           0.0.0.0:0              LISTENING`

**If not running:**
- Start it: `python app.py`
- Should see: `Running on http://0.0.0.0:5000`

---

### Step 2: Fix Firewall (Most Common Issue)

**Run as Administrator:**
```batch
FIX_ORGANIZATION_ACCESS.bat
```

Or manually:
```powershell
# Run PowerShell as Administrator
netsh advfirewall firewall add rule name="Prosonic Chatbot" dir=in action=allow protocol=TCP localport=5000 profile=private,public
```

---

### Step 3: Test Locally First

**On YOUR PC:**
1. Open browser
2. Go to: `http://localhost:5000`
3. If this works → Network access should work too
4. If this doesn't work → Chatbot isn't running properly

---

### Step 4: Test Network Access

**On YOUR PC (using network IP):**
1. Open browser
2. Go to: `http://192.168.1.13:5000`
3. If this works → Other PCs should work too
4. If this doesn't work → Firewall issue

---

## 🔍 Common Issues & Solutions

### Issue 1: "Can't connect" from other PC

**Possible Causes:**
- ❌ Firewall blocking
- ❌ Different network
- ❌ Chatbot not running
- ❌ Wrong IP address

**Solutions:**
1. ✅ Run `FIX_ORGANIZATION_ACCESS.bat` as Administrator
2. ✅ Verify both PCs on same WiFi
3. ✅ Check chatbot is running (keep window open)
4. ✅ Get current IP: `ipconfig`

---

### Issue 2: Works on your PC but not others

**This is a firewall issue!**

**Fix:**
```batch
# Run as Administrator
FIX_ORGANIZATION_ACCESS.bat
```

**Or manually:**
1. Open Windows Defender Firewall
2. Click "Allow an app through firewall"
3. Click "Change Settings"
4. Find "Python" or add it manually
5. Check both "Private" and "Public"
6. Click OK

---

### Issue 3: IP Address Changed

**If you reconnect to WiFi, IP might change:**

**Get new IP:**
```bash
ipconfig | findstr IPv4
```

**Update the URL:**
- Old: `http://192.168.1.13:5000`
- New: `http://NEW_IP:5000`

**Share new URL with organization**

---

### Issue 4: Windows Defender Blocking

**Temporarily disable to test:**
1. Open Windows Security
2. Go to Firewall & network protection
3. Temporarily disable firewall
4. Test access from other PC
5. If works → Re-enable and configure properly

**Permanent fix:**
- Run `FIX_ORGANIZATION_ACCESS.bat` as Administrator

---

### Issue 5: Antivirus Blocking

**Some antivirus software blocks network access:**

**Solutions:**
1. Add exception for Python in antivirus
2. Add exception for port 5000
3. Temporarily disable to test

---

## 🧪 Testing Checklist

### On Your PC:
- [ ] Chatbot is running (`python app.py`)
- [ ] See "Running on http://0.0.0.0:5000"
- [ ] `http://localhost:5000` works
- [ ] `http://192.168.1.13:5000` works
- [ ] Firewall rule exists

### On Other PC:
- [ ] Same WiFi/Network
- [ ] Can ping your PC: `ping 192.168.1.13`
- [ ] Browser can access: `http://192.168.1.13:5000`
- [ ] No firewall blocking on their PC

---

## 🔧 Advanced Troubleshooting

### Check if Port is Accessible

**From another PC (if they have PowerShell):**
```powershell
Test-NetConnection -ComputerName 192.168.1.13 -Port 5000
```

**Should show:** `TcpTestSucceeded : True`

---

### Check Firewall Rules

**Verify rule exists:**
```bash
netsh advfirewall firewall show rule name="Prosonic Chatbot"
```

**Should show:**
- Enabled: Yes
- Action: Allow
- Protocol: TCP
- LocalPort: 5000

---

### Check Network Connection

**From other PC, test connectivity:**
```bash
ping 192.168.1.13
```

**If ping fails:**
- Different network
- Firewall blocking ICMP
- Network issue

---

## 📋 Step-by-Step Fix

1. **Stop chatbot** (Ctrl+C if running)

2. **Run as Administrator:**
   ```batch
   FIX_ORGANIZATION_ACCESS.bat
   ```

3. **Start chatbot:**
   ```bash
   python app.py
   ```

4. **Test on your PC:**
   - `http://localhost:5000` ✅
   - `http://192.168.1.13:5000` ✅

5. **Test on other PC:**
   - Same WiFi ✅
   - `http://192.168.1.13:5000` ✅

---

## 🆘 Still Not Working?

### Last Resort Steps:

1. **Disable Windows Firewall temporarily:**
   - Test if it works
   - If yes → Firewall is the issue
   - Re-enable and configure properly

2. **Check router settings:**
   - Some routers block local network access
   - Check router firewall settings

3. **Try different port:**
   - Edit `.env` file: `PORT=8080`
   - Restart chatbot
   - Update firewall rule for port 8080
   - Use: `http://192.168.1.13:8080`

---

## ✅ Success Indicators

**You'll know it's working when:**
- ✅ `http://localhost:5000` works on your PC
- ✅ `http://192.168.1.13:5000` works on your PC
- ✅ `http://192.168.1.13:5000` works on other PC
- ✅ Multiple people can access simultaneously

---

**Most common issue: Windows Firewall blocking incoming connections!**

**Quick fix: Run `FIX_ORGANIZATION_ACCESS.bat` as Administrator!**

