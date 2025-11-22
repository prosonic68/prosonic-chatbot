# 🧪 Testing from Another PC - Step by Step

## ✅ On YOUR PC (Server):

### 1. Make sure chatbot is running:
```bash
python app.py
```

**You should see:**
```
Running on http://0.0.0.0:5000
```

### 2. Test on YOUR PC first:
- Open browser
- Go to: `http://localhost:5000` ✅ Should work
- Go to: `http://192.168.1.13:5000` ✅ Should also work

**If both work on your PC, proceed to next step.**

---

## ✅ On OTHER PC (Client):

### 1. Check Network Connection:

**Open Command Prompt and ping your PC:**
```bash
ping 192.168.1.13
```

**Should see:**
```
Reply from 192.168.1.13: bytes=32 time<1ms TTL=64
```

**If ping fails:**
- ❌ Different network/WiFi
- ❌ Firewall blocking ping (not critical, but indicates network issue)

### 2. Test Port Connection:

**If they have PowerShell, test the port:**
```powershell
Test-NetConnection -ComputerName 192.168.1.13 -Port 5000
```

**Should show:**
```
TcpTestSucceeded : True
```

**If shows False:**
- ❌ Firewall blocking
- ❌ Chatbot not running
- ❌ Wrong IP address

### 3. Try Browser:

**Open browser and go to:**
```
http://192.168.1.13:5000
```

**If it works:** ✅ Success!

**If it doesn't work:**
- Check error message
- Try `http://192.168.1.13:5000` (without https)
- Check if page loads but shows error

---

## 🔧 If Still Not Working:

### Option 1: Check Windows Defender Firewall (On YOUR PC)

1. Open **Windows Security**
2. Go to **Firewall & network protection**
3. Click **Allow an app through firewall**
4. Click **Change Settings**
5. Find **Python** in the list
6. Make sure **Private** and **Public** are both checked
7. If Python is not in list:
   - Click **Allow another app...**
   - Browse to `python.exe` (usually in Python installation folder)
   - Check both **Private** and **Public**
   - Click **OK**

### Option 2: Temporarily Disable Firewall (For Testing)

**On YOUR PC:**
1. Open **Windows Security**
2. Go to **Firewall & network protection**
3. Turn OFF firewall temporarily
4. Test from other PC
5. If it works → Firewall was blocking
6. Re-enable firewall
7. Run `COMPLETE_FIX.bat` as Administrator

### Option 3: Check Router Settings

Some routers have firewall/security features:
- Check router admin panel
- Look for "Firewall" or "Security" settings
- Temporarily disable to test
- If works, configure router firewall properly

### Option 4: Try Different Port

**If port 5000 is blocked, try port 8080:**

1. Create/edit `.env` file:
```
PORT=8080
```

2. Restart chatbot:
```bash
python app.py
```

3. Update firewall rule:
```bash
netsh advfirewall firewall add rule name="Prosonic Chatbot 8080" dir=in action=allow protocol=TCP localport=8080 profile=private,public
```

4. Use new URL: `http://192.168.1.13:8080`

---

## 🔍 Diagnostic Commands

### On YOUR PC:

**Check if port is listening:**
```bash
netstat -an | findstr :5000
```

**Should see:**
```
TCP    0.0.0.0:5000           0.0.0.0:0              LISTENING
```

**Check firewall rules:**
```bash
netsh advfirewall firewall show rule name="Prosonic Chatbot"
```

**Should show:**
- Enabled: Yes
- Action: Allow
- Protocol: TCP
- LocalPort: 5000

### On OTHER PC:

**Test network connectivity:**
```bash
ping 192.168.1.13
```

**Test port connectivity (PowerShell):**
```powershell
Test-NetConnection -ComputerName 192.168.1.13 -Port 5000
```

---

## 📋 Complete Checklist

### On YOUR PC:
- [ ] Chatbot is running (`python app.py`)
- [ ] See "Running on http://0.0.0.0:5000"
- [ ] `http://localhost:5000` works
- [ ] `http://192.168.1.13:5000` works
- [ ] Firewall rule exists and is enabled
- [ ] Python is allowed through firewall

### On OTHER PC:
- [ ] Same WiFi/Network
- [ ] Can ping your PC (`ping 192.168.1.13`)
- [ ] Port test succeeds (`Test-NetConnection`)
- [ ] Browser can access URL
- [ ] No antivirus blocking

---

## 🆘 Common Error Messages

### "This site can't be reached"
- ❌ Different network
- ❌ Firewall blocking
- ❌ Chatbot not running
- ❌ Wrong IP address

### "Connection timed out"
- ❌ Firewall blocking
- ❌ Router blocking
- ❌ Chatbot not running

### "Connection refused"
- ❌ Chatbot not running
- ❌ Wrong port
- ❌ App crashed

---

## ✅ Success Indicators

**You'll know it's working when:**
- ✅ Ping works from other PC
- ✅ Port test succeeds
- ✅ Browser loads the chatbot
- ✅ Can send messages and get responses

---

**Most likely issue: Windows Defender Firewall blocking incoming connections!**

**Solution: Run `COMPLETE_FIX.bat` as Administrator, then manually check Windows Defender settings!**

