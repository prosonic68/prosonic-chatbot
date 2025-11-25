# 👔 Simple Setup - Manager Access via IP

## 🎯 Goal
Your manager can open chatbot from their PC using your IP address.

---

## ⚡ Super Easy Method (2 Steps!)

### Step 1: Run the Script

**Double-click this file:**
```
START_FOR_MANAGER.bat
```

The script will:
- ✅ Find your IP address automatically
- ✅ Show you the URL to share
- ✅ Start the chatbot

**That's it!** Copy the URL it shows and share with your manager!

---

## 📝 What the Script Shows

After running, you'll see something like:

```
YOUR NETWORK URL FOR MANAGER:

  http://192.168.1.100:5000
```

**Just share this URL with your manager!**

---

## 🔧 If Script Doesn't Work

### Manual Method:

**1. Find Your IP:**

Open Command Prompt and type:
```cmd
ipconfig
```

Look for **"IPv4 Address"** (not 127.0.0.1)
- Example: `192.168.1.100`

**2. Allow Firewall (One Time Only):**

Right-click Start Menu → **Windows PowerShell (Admin)**

Then paste this command:
```powershell
New-NetFirewallRule -DisplayName "Prosonic Chatbot" -Direction Inbound -Protocol TCP -LocalPort 5000 -Action Allow
```

**3. Start Chatbot:**

```bash
python app.py
```

**4. Share URL:**

Give your manager:
```
http://YOUR_IP_ADDRESS:5000
```

Replace `YOUR_IP_ADDRESS` with your actual IP.

---

## ✅ Manager Opens It

**Your manager should:**

1. ✅ Make sure they're on **same WiFi/network** as you
2. ✅ Open any web browser (Chrome, Edge, Firefox)
3. ✅ Type the URL: `http://192.168.1.100:5000`
4. ✅ Press Enter
5. ✅ **Chatbot opens!** 🎉

---

## ⚠️ Important Notes

### ✅ Must Be True:

1. **Same Network** - Manager's PC on same WiFi as yours
2. **Chatbot Running** - Keep `python app.py` window open
3. **Firewall Allowed** - Port 5000 must be allowed (one-time setup)

### ❌ Won't Work If:

- ❌ Different WiFi networks
- ❌ Firewall blocking (need to allow port 5000)
- ❌ Chatbot not running (must keep window open)
- ❌ Wrong IP address

---

## 🔍 Troubleshooting

### Manager says "Can't connect"

**Check:**
1. ✅ Are both PCs on same WiFi?
2. ✅ Is chatbot running? (Check your PC)
3. ✅ Did you allow firewall? (Run the PowerShell command)
4. ✅ Is IP correct? (Try `ipconfig` again)

**Test yourself first:**
- On your PC, open browser
- Go to: `http://YOUR_IP:5000`
- If it works for you, it will work for manager

### Firewall not working?

**Manual method:**
1. Open Windows Defender Firewall
2. Click "Allow an app through firewall"
3. Click "Change Settings"
4. Click "Allow another app"
5. Browse to `python.exe`
6. Check "Private" and "Public"
7. Click OK

---

## 📋 Quick Checklist

Before sharing with manager:

- [ ] Found my IP address (run `ipconfig`)
- [ ] Allowed firewall (one-time setup)
- [ ] Started chatbot (`python app.py`)
- [ ] Got URL: `http://MY_IP:5000`
- [ ] Manager is on same network
- [ ] Shared URL with manager

---

## 💡 Tips

**Easiest way:**
- Just double-click `START_FOR_MANAGER.bat`
- Copy the URL it shows
- Share with manager
- Done! ✅

**To keep it running:**
- Keep the window open
- Don't close `python app.py` window
- If you close it, manager can't access

**For next time:**
- Firewall is already configured (one-time)
- Just run `START_FOR_MANAGER.bat` again
- Share the URL shown

---

## 🎯 That's It!

1. Run `START_FOR_MANAGER.bat`
2. Share the URL shown
3. Manager opens it in browser
4. Done! ✅

**Super simple!** 😊


