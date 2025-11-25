# 👔 Quick Start - Manager Access via IP

## 🎯 Your IP Address: `192.168.1.13`

## ⚡ Super Simple - 3 Steps!

### Step 1: Start the Chatbot

**Double-click:**
```
START_FOR_MANAGER.bat
```

This will:
- ✅ Find your IP automatically
- ✅ Start the chatbot
- ✅ Show you the URL to share

### Step 2: Share URL with Manager

**Give your manager this URL:**
```
http://192.168.1.13:5000
```

**Or the URL shown by the script (if different).**

### Step 3: Manager Opens It

**Your manager:**
1. Opens browser
2. Types the URL
3. Presses Enter
4. ✅ Chatbot opens!

---

## ⚠️ Important Notes

### ✅ Requirements:

1. **Same Network** - Manager must be on same WiFi/network
2. **Keep Window Open** - Don't close the `python app.py` window
3. **Firewall** - May need to allow port 5000 (one-time setup)

### 🔧 One-Time Firewall Setup (If Needed)

**If manager can't access, run this as Administrator:**

Right-click Start Menu → **Windows PowerShell (Admin)**

Then paste:
```powershell
New-NetFirewallRule -DisplayName "Prosonic Chatbot" -Direction Inbound -Protocol TCP -LocalPort 5000 -Action Allow
```

---

## 🆘 Troubleshooting

### Manager says "Can't connect"

**Check:**
1. ✅ Chatbot is running? (Check your PC - keep window open)
2. ✅ Same network? (Both on same WiFi)
3. ✅ Firewall allowed? (Run the PowerShell command above)
4. ✅ Correct IP? (Use the one shown by START_FOR_MANAGER.bat)

### To Test Yourself:

Open browser on YOUR PC:
```
http://192.168.1.13:5000
```

If it works for you, it will work for manager!

---

## 📋 Files Available

- **START_FOR_MANAGER.bat** - Easy startup script (use this!)
- **SIMPLE_MANAGER_SETUP.md** - Detailed guide
- **FOR_MANAGER.txt** - Quick reference (shows your IP)

---

## 💡 That's It!

1. Run `START_FOR_MANAGER.bat`
2. Share the URL
3. Manager accesses from their PC

**Simple!** 😊

---

**Note:** IP address may change if you reconnect to WiFi. Just run `START_FOR_MANAGER.bat` again to get the new IP.


