# 🚀 Deploy Prosonic Chatbot to Render.com

Complete step-by-step guide to deploy your chatbot on Render (Free tier available!)

## 📋 Prerequisites

1. **GitHub Account** (free) - https://github.com
2. **Render Account** (free) - https://render.com
3. **Your code** - Already have it! ✅

---

## 🎯 Step-by-Step Deployment

### Step 1: Create GitHub Repository

**1.1. Initialize Git (if not already done):**

On your PC, in the chatbot folder:
```bash
git init
git add .
git commit -m "Initial commit - Prosonic Chatbot"
```

**1.2. Create GitHub Repository:**

1. Go to https://github.com/new
2. Repository name: `prosonic-chatbot`
3. Description: "Prosonic Company Chatbot"
4. Choose **Public** or **Private**
5. Click **"Create repository"**

**1.3. Push Code to GitHub:**

GitHub will show you commands. Use these:

```bash
git remote add origin https://github.com/YOUR_USERNAME/prosonic-chatbot.git
git branch -M main
git push -u origin main
```

Replace `YOUR_USERNAME` with your GitHub username.

---

### Step 2: Create Render Account

**2.1. Sign Up:**

1. Go to https://render.com
2. Click **"Get Started for Free"**
3. Sign up with GitHub (easiest!)

**2.2. Verify Email:**

Check your email and verify your account.

---

### Step 3: Deploy on Render

**3.1. Create New Web Service:**

1. Go to https://dashboard.render.com
2. Click **"New +"** button
3. Select **"Web Service"**

**3.2. Connect Repository:**

1. Click **"Connect account"** if needed
2. Select your GitHub account
3. Find and select **`prosonic-chatbot`** repository
4. Click **"Connect"**

**3.3. Configure Service:**

**Basic Settings:**
- **Name**: `prosonic-chatbot` (or any name you like)
- **Region**: Choose closest to your users (e.g., Singapore, Mumbai)
- **Branch**: `main`
- **Root Directory**: (leave empty)

**Build & Deploy:**
- **Environment**: `Python 3`
- **Build Command**: 
  ```bash
  pip install -r requirements.txt
  ```
- **Start Command**: 
  ```bash
  gunicorn app:app --config gunicorn_config.py
  ```

**Instance Type:**
- **Free**: Select **"Free"** tier (if available)
- Or choose **"Starter"** ($7/month) for more resources

**3.4. Environment Variables (IMPORTANT!):**

Click **"Advanced"** → **"Environment"** and add:

```
PYTHON_VERSION=3.13.0
PORT=5000
DEBUG=false
OLLAMA_MODEL=llama3.2
```

**Note:** Ollama won't work on Render (it's a cloud platform), so the chatbot will use knowledge base mode, which is perfect! It will automatically fall back to your 96 Q&A entries.

**3.5. Deploy:**

1. Click **"Create Web Service"**
2. Render will start building your app
3. Wait 2-5 minutes for deployment

---

### Step 4: Access Your Chatbot

**4.1. Get Your URL:**

Once deployment completes, Render will give you a URL like:
```
https://prosonic-chatbot.onrender.com
```

**4.2. Test It:**

1. Open the URL in your browser
2. You should see the Prosonic chatbot interface!
3. Try asking: "What is Prosonic?"
4. It should respond using your knowledge base! ✅

---

### Step 5: Share with Your Manager

**Share this URL:**
```
https://prosonic-chatbot.onrender.com
```

Your manager can access it from:
- ✅ Any PC with internet
- ✅ Any mobile phone
- ✅ Anywhere in the world
- ✅ No need for same network!

---

## 🎉 That's It!

Your chatbot is now live on Render and accessible from anywhere!

---

## 🔧 Custom Domain (Optional)

If you have a domain name:

1. In Render dashboard, go to your service
2. Click **"Settings"** → **"Custom Domains"**
3. Add your domain: `chatbot.prosonic.co.in`
4. Update DNS records as instructed
5. Render will handle SSL automatically! ✅

---

## 📊 Render Dashboard Features

### View Logs:
- Click on your service
- Go to **"Logs"** tab
- See real-time logs

### Monitor Health:
- Go to **"Metrics"** tab
- See CPU, memory usage
- View request statistics

### Manual Deploy:
- Click **"Manual Deploy"** → **"Deploy latest commit"**
- Useful for updates

---

## 🔄 Update Your Chatbot

**To update your chatbot:**

1. Make changes to your code
2. Commit changes:
   ```bash
   git add .
   git commit -m "Updated chatbot"
   git push
   ```
3. Render will **automatically deploy** the update!
4. Takes 2-5 minutes

---

## ⚠️ Important Notes

### ✅ What Works on Render:

- ✅ Flask web server
- ✅ Knowledge base (96 Q&A entries)
- ✅ Chat interface
- ✅ Fast responses from knowledge base
- ✅ All Prosonic product information
- ✅ Troubleshooting guides

### ❌ What Doesn't Work:

- ❌ Ollama (requires local installation)
- ❌ But that's OK! Knowledge base works perfectly!

### 💡 How It Works:

1. **First**: Checks knowledge base (instant answers)
2. **If no match**: Provides helpful fallback response
3. **All 96 Q&A entries** are available instantly!

---

## 🆘 Troubleshooting

### Build Fails:

**Check:**
1. ✅ All files committed to GitHub
2. ✅ `requirements.txt` is correct
3. ✅ `Procfile` exists
4. ✅ Python version in `runtime.txt`

**Fix:**
- Check Render logs for error messages
- Ensure all dependencies are in `requirements.txt`

### App Crashes:

**Check logs:**
1. Go to Render dashboard
2. Click your service
3. View **"Logs"** tab
4. Look for error messages

**Common fixes:**
- Ensure `knowledge_base.json` is committed
- Check environment variables are set
- Verify `gunicorn_config.py` exists

### Slow Response:

**Free tier limitations:**
- Free tier spins down after 15 minutes of inactivity
- First request after spin-down may take 30-60 seconds
- Subsequent requests are fast

**Solutions:**
- Upgrade to paid tier ($7/month) for always-on
- Or use free tier and accept initial delay

---

## 💰 Pricing

### Free Tier:
- ✅ Free forever
- ✅ 750 hours/month
- ✅ Spins down after 15 min inactivity
- ✅ Perfect for testing

### Starter ($7/month):
- ✅ Always on
- ✅ Better performance
- ✅ No spin-down delay
- ✅ Recommended for production

---

## ✅ Deployment Checklist

- [ ] Code pushed to GitHub
- [ ] Render account created
- [ ] Web service created
- [ ] Environment variables set
- [ ] Build successful
- [ ] App accessible via URL
- [ ] Tested chatbot functionality
- [ ] Shared URL with manager

---

## 🎯 Next Steps

1. **Share URL** with your manager
2. **Test** from different devices
3. **Monitor** usage in Render dashboard
4. **Update** knowledge base as needed (just push to GitHub!)

---

## 📱 Access from Anywhere

Once deployed, your chatbot is accessible from:

- ✅ Office PCs
- ✅ Mobile phones
- ✅ Home computers
- ✅ Anywhere with internet!

**No need for:**
- ❌ Same network
- ❌ Firewall configuration
- ❌ IP addresses
- ❌ Your PC running

---

**Your Prosonic chatbot is now live on the cloud! 🎉**

Share the Render URL with your manager and anyone else who needs it!

