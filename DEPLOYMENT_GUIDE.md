# 🚀 Prosonic Chatbot Deployment Guide

Complete guide to deploy your Prosonic chatbot for production use.

## 📋 Deployment Options

### Option 1: Local Network Deployment (Recommended for Office)
- ✅ Fast setup
- ✅ Works on company network
- ✅ Free
- ✅ Employees can access via local IP

### Option 2: Cloud Deployment (AWS/Azure/Heroku)
- ✅ Accessible from anywhere
- ✅ Professional hosting
- ✅ Automatic scaling
- ⚠️ May have costs

### Option 3: Production Server (Linux/Windows Server)
- ✅ Full control
- ✅ 24/7 uptime
- ✅ Professional setup
- ⚠️ Requires server management

## 🎯 Quick Start - Local Network Deployment

**Best for: Employees in office, quick setup**

### Step 1: Find Your Computer's IP Address

**Windows:**
1. Open Command Prompt
2. Type: `ipconfig`
3. Look for "IPv4 Address" (e.g., 192.168.1.100)

**Or use PowerShell:**
```powershell
Get-NetIPAddress -AddressFamily IPv4 | Where-Object {$_.InterfaceAlias -notlike "*Loopback*"}
```

### Step 2: Update App Configuration

The app is already configured to accept connections from network (`host='0.0.0.0'`).

### Step 3: Allow Firewall Access

**Windows Firewall:**
1. Open Windows Defender Firewall
2. Click "Allow an app through firewall"
3. Click "Change Settings" → "Allow another app"
4. Browse to `python.exe` (usually in `C:\Python313\` or `C:\Users\YourName\AppData\Local\Programs\Python\`)
5. Check both "Private" and "Public"
6. Or create inbound rule for port 5000

**Quick PowerShell (Run as Administrator):**
```powershell
New-NetFirewallRule -DisplayName "Prosonic Chatbot" -Direction Inbound -Protocol TCP -LocalPort 5000 -Action Allow
```

### Step 4: Start the Chatbot

```bash
python app.py
```

### Step 5: Share the URL

Share with employees:
```
http://YOUR_IP_ADDRESS:5000
```

Example: `http://192.168.1.100:5000`

---

## ☁️ Cloud Deployment Options

### Option A: Render.com (Free Tier Available) ⭐ Recommended

1. **Create Account**: https://render.com
2. **New Web Service**: Connect your GitHub repository
3. **Configure**:
   - Environment: Python 3
   - Build Command: `pip install -r requirements.txt`
   - Start Command: `gunicorn app:app`
4. **Add Environment Variables**:
   - `PORT` (auto-set by Render)
   - `OLLAMA_MODEL=llama3.2`
5. **Deploy** ✅

### Option B: Heroku

1. **Install Heroku CLI**: https://devcenter.heroku.com/articles/heroku-cli
2. **Login**: `heroku login`
3. **Create App**: `heroku create prosonic-chatbot`
4. **Deploy**: `git push heroku main`
5. **Set Config**: `heroku config:set OLLAMA_MODEL=llama3.2`

### Option C: AWS EC2

1. **Launch EC2 Instance** (Ubuntu)
2. **SSH into server**
3. **Install dependencies**:
   ```bash
   sudo apt update
   sudo apt install python3-pip nginx
   pip3 install -r requirements.txt gunicorn
   ```
4. **Configure Nginx** as reverse proxy
5. **Use systemd** to run as service

### Option D: Railway.app (Easy)

1. **Create Account**: https://railway.app
2. **New Project** → Deploy from GitHub
3. **Auto-detects** Flask app
4. **Add Environment Variables**
5. **Deploy** ✅

---

## 🖥️ Production Server Setup (Linux/Windows)

### Linux Server (Ubuntu/Debian)

**1. Install Dependencies:**
```bash
sudo apt update
sudo apt install python3-pip python3-venv nginx
```

**2. Setup Application:**
```bash
# Clone or copy files to server
cd /opt
sudo mkdir prosonic-chatbot
sudo chown $USER:$USER prosonic-chatbot
cd prosonic-chatbot

# Copy all files here
# Then setup:
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt gunicorn
```

**3. Create Systemd Service:**
Create `/etc/systemd/system/prosonic-chatbot.service`:
```ini
[Unit]
Description=Prosonic Chatbot
After=network.target

[Service]
User=www-data
WorkingDirectory=/opt/prosonic-chatbot
Environment="PATH=/opt/prosonic-chatbot/venv/bin"
ExecStart=/opt/prosonic-chatbot/venv/bin/gunicorn --workers 3 --bind 0.0.0.0:5000 app:app

[Install]
WantedBy=multi-user.target
```

**4. Start Service:**
```bash
sudo systemctl daemon-reload
sudo systemctl enable prosonic-chatbot
sudo systemctl start prosonic-chatbot
```

**5. Configure Nginx:**
Create `/etc/nginx/sites-available/prosonic-chatbot`:
```nginx
server {
    listen 80;
    server_name your-domain.com;

    location / {
        proxy_pass http://127.0.0.1:5000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
```

Enable site:
```bash
sudo ln -s /etc/nginx/sites-available/prosonic-chatbot /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl restart nginx
```

### Windows Server

**1. Install Python & Dependencies**
- Install Python 3.7+
- Install dependencies: `pip install -r requirements.txt gunicorn waitress`

**2. Use Windows Service Wrapper (NSSM)**
- Download NSSM: https://nssm.cc/download
- Install service:
  ```cmd
  nssm install ProsonicChatbot
  ```
- Configure:
  - Path: `C:\Python313\python.exe`
  - Arguments: `app.py`
  - Working Directory: Your app folder

**3. Start Service:**
```cmd
nssm start ProsonicChatbot
```

---

## 🔒 Security Recommendations

### For Production:

1. **Remove Debug Mode**:
   ```python
   app.run(debug=False, host='0.0.0.0', port=port)
   ```

2. **Use Environment Variables**:
   - Never hardcode secrets
   - Use `.env` file (not in git)

3. **Add Authentication** (Optional):
   - Add login system
   - Use Flask-Login
   - Protect routes

4. **Use HTTPS**:
   - Get SSL certificate (Let's Encrypt - Free)
   - Configure Nginx with SSL

5. **Rate Limiting**:
   - Add Flask-Limiter
   - Prevent abuse

---

## 📱 Domain Setup (Optional)

### If you have a domain:

1. **Point Domain to Server IP**
   - Update DNS A record
   - Wait for propagation (up to 48 hours)

2. **SSL Certificate (Let's Encrypt):**
   ```bash
   sudo apt install certbot python3-certbot-nginx
   sudo certbot --nginx -d your-domain.com
   ```

---

## ✅ Deployment Checklist

- [ ] App runs locally
- [ ] All dependencies installed
- [ ] `.env` file configured
- [ ] Firewall configured
- [ ] Tested on local network
- [ ] Production settings enabled (debug=False)
- [ ] SSL certificate configured (for production)
- [ ] Monitoring setup (optional)
- [ ] Backup strategy (optional)

---

## 🆘 Troubleshooting

### Port Already in Use
```bash
# Find process using port 5000
netstat -ano | findstr :5000
# Kill process (Windows)
taskkill /PID <PID> /F
```

### Firewall Blocking
- Check Windows Firewall rules
- Check router firewall
- Check antivirus settings

### Cannot Access from Network
- Verify `host='0.0.0.0'` in app.py
- Check IP address is correct
- Verify firewall allows port 5000
- Check same network/subnet

---

## 🎯 Recommended: Start with Local Network

**For quick deployment within your office:**
1. Find your IP address
2. Configure firewall
3. Start chatbot
4. Share `http://YOUR_IP:5000` with employees

That's it! Your chatbot is accessible on the local network! 🎉


