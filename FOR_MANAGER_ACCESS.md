# 👔 Simple Guide: Let Your Manager Access the Chatbot

## 🎯 Goal
Your manager can open the chatbot on their PC from the same network.

---

## ✅ Step-by-Step (5 Minutes)

### **Step 1: Find Your Computer's IP Address**

**Easy Way:**
1. Press `Win + R`
2. Type `cmd` and press Enter
3. Type: `ipconfig` and press Enter
4. Look for **"IPv4 Address"** (not 127.0.0.1)
   - Example: `192.168.1.100` or `192.168.0.50`

**Or use the script:**
- Double-click `get_network_url.bat`
- It will show your IP address automatically

**Write down this IP address!** 📝

---

### **Step 2: Allow Firewall (One-Time Setup)**

**Run PowerShell as Administrator:**

1. Right-click **Start Menu** → **Windows PowerShell (Admin)**
2. Copy and paste this command:
   ```powershell
   New-NetFirewallRule -DisplayName "Prosonic Chatbot" -Direction Inbound -Protocol TCP -LocalPort 5000 -Action Allow
   ```
3. Press Enter
4. You should see a success message ✅

**That's it! You only need to do this once.**

---

### **Step 3: Start the Chatbot**

**On YOUR PC:**

1. Open PowerShell or Command Prompt in the chatbot folder
2. Run:
   ```bash
   python app.py
   ```
3. You'll see:
   ```
   * Running on http://127.0.0.1:5000
   * Running on http://0.0.0.0:5000
   ```
4. **KEEP THIS WINDOW OPEN!** Don't close it.

---

### **Step 4: Share URL with Manager**

**Tell your manager to open this URL:**

```
http://YOUR_IP_ADDRESS:5000
```

**Example:**
If your IP is `192.168.1.100`, tell them:
```
http://192.168.1.100:5000
```

**You can also:**
- Send them an email with the URL
- Message them on Teams/WhatsApp
- Write it on a sticky note

---

### **Step 5: Manager Opens It**

**Your manager should:**

1. ✅ Make sure they're on the **same WiFi/network** as you
2. ✅ Open any web browser (Chrome, Edge, Firefox)
3. ✅ Type the URL: `http://192.168.1.100:5000` (use YOUR IP)
4. ✅ Press Enter
5. ✅ **Chatbot opens!** 🎉

---

## 🎯 Quick Way (Automatic Script)

**Even easier! Use the automated script:**

1. Right-click `deploy_local_network.ps1`
2. Select **"Run with PowerShell"** (or "Run as Administrator")
3. The script will:
   - ✅ Find your IP automatically
   - ✅ Configure firewall
   - ✅ Start the chatbot
   - ✅ Show you the exact URL to share

**Then just share the URL shown with your manager!**

---

## ⚠️ Important Notes

### ✅ Both Must Be:

1. **On Same Network** - Manager's PC must be on same WiFi/network as yours
2. **Chatbot Running** - Keep `python app.py` window open on your PC
3. **Firewall Allowed** - Step 2 must be completed

### ❌ Won't Work If:

- ❌ Different networks (manager on different WiFi)
- ❌ Firewall blocking (Step 2 not done)
- ❌ Chatbot not running (Step 3 not running)
- ❌ Wrong IP address (must be network IP, not localhost)

---

## 🔧 Troubleshooting

### Manager says "Can't connect" or "Page not found"

**Check these:**
1. ✅ Are both PCs on same WiFi?
2. ✅ Is chatbot running? (Check your PC)
3. ✅ Did you do Step 2 (Firewall)?
4. ✅ Is the IP address correct? (Not 127.0.0.1)

**Try this:**
- On your PC, open browser and go to: `http://YOUR_IP:5000`
- If it works for you, it should work for manager
- If it doesn't work, firewall might be blocking

### Manager says "Connection refused"

- Check if chatbot is running (Step 3)
- Make sure you didn't close the `python app.py` window
- Restart the chatbot

### Port 5000 is busy

Change port in `.env` file:
```
PORT=8080
```

Then use: `http://YOUR_IP:8080`

---

## 📋 Checklist

Before sharing with manager:

- [ ] Found my IP address (Step 1)
- [ ] Configured firewall (Step 2)
- [ ] Started chatbot (Step 3) - **Keep running!**
- [ ] Got the URL to share (Step 4)
- [ ] Manager is on same network
- [ ] Shared the URL with manager

---

## 🎉 Done!

Once you complete these steps:
- ✅ Your manager can access the chatbot from their PC
- ✅ They can ask questions about Prosonic products
- ✅ Works from any browser
- ✅ Chatbot responds using knowledge base

**Just remember to keep `python app.py` running on your PC!**

---

## 💡 Pro Tip

**To find your IP address quickly:**
- Double-click `get_network_url.bat`
- It shows your network URL instantly!

**To make it easier next time:**
- Run `deploy_local_network.ps1` - it does everything automatically!

---

**That's it! Simple and easy!** 😊


