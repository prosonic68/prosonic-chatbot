# 🚀 Deploy to Render.com - Step by Step Guide

## ✅ Your project is ready for deployment!

All necessary files are configured:
- ✅ `render.yaml` - Render configuration
- ✅ `Procfile` - Process configuration
- ✅ `requirements.txt` - Python dependencies
- ✅ `gunicorn_config.py` - Production server config
- ✅ `knowledge_base.json` - Your knowledge base

---

## 📋 Step 1: Push Code to GitHub

### Option A: If you already have GitHub repository

```bash
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git
git branch -M main
git push -u origin main
```

### Option B: Create new GitHub repository

**1. Go to GitHub:**
- Visit: https://github.com/new
- Sign in (or create account if needed)

**2. Create repository:**
- Repository name: `prosonic-chatbot`
- Description: "Prosonic Company Chatbot"
- Choose: **Public** (or Private if you prefer)
- **DO NOT** initialize with README, .gitignore, or license
- Click **"Create repository"**

**3. Push your code:**

GitHub will show you commands. Use these:

```bash
git remote add origin https://github.com/YOUR_USERNAME/prosonic-chatbot.git
git branch -M main
git push -u origin main
```

**Replace `YOUR_USERNAME` with your actual GitHub username!**

---

## 📋 Step 2: Sign Up for Render

**1. Go to Render:**
- Visit: https://render.com
- Click **"Get Started for Free"**

**2. Sign up:**
- Click **"Sign up with GitHub"** (easiest!)
- Authorize Render to access your GitHub

**3. Verify email:**
- Check your email
- Click verification link

---

## 📋 Step 3: Deploy on Render

### Method 1: Using render.yaml (Automatic - Recommended)

**1. Go to Render Dashboard:**
- Visit: https://dashboard.render.com
- Click **"New +"** button
- Select **"Blueprint"**

**2. Connect repository:**
- Select your GitHub account
- Find and select **`prosonic-chatbot`** repository
- Click **"Apply"**

**3. Render will automatically:**
- Read `render.yaml`
- Configure everything
- Start deployment

**4. Wait for deployment:**
- Takes 2-5 minutes
- Watch the logs
- You'll see build progress

**5. Get your URL:**
- Once deployed, you'll get a URL like:
- `https://prosonic-chatbot.onrender.com`

---

### Method 2: Manual Setup (If Blueprint doesn't work)

**1. Create Web Service:**
- Go to: https://dashboard.render.com
- Click **"New +"** → **"Web Service"**

**2. Connect repository:**
- Click **"Connect account"** if needed
- Select your GitHub account
- Find **`prosonic-chatbot`** repository
- Click **"Connect"**

**3. Configure service:**

**Basic Settings:**
- **Name:** `prosonic-chatbot`
- **Region:** Choose closest (Singapore, Mumbai, etc.)
- **Branch:** `main`
- **Root Directory:** (leave empty)

**Build & Deploy:**
- **Environment:** `Python 3`
- **Build Command:** 
  ```
  pip install -r requirements.txt
  ```
- **Start Command:**
  ```
  gunicorn app:app --config gunicorn_config.py
  ```

**Instance Type:**
- **Free:** Select **"Free"** tier
- Or **"Starter"** ($7/month) for always-on

**4. Environment Variables:**

Click **"Advanced"** → **"Environment"** and add:

```
PYTHON_VERSION=3.13.0
PORT=5000
DEBUG=false
```

**Note:** Ollama won't work on Render, but that's OK! Your chatbot will use the knowledge base (96 Q&A entries) which works perfectly!

**5. Deploy:**
- Click **"Create Web Service"**
- Wait 2-5 minutes for deployment

---

## 📋 Step 4: Access Your Chatbot

**Once deployment completes:**

1. You'll get a URL like:
   ```
   https://prosonic-chatbot.onrender.com
   ```

2. **Test it:**
   - Open the URL in browser
   - You should see the chatbot!
   - Try asking: "What is Prosonic?"

3. **Share with your organization:**
   - This URL works from **anywhere in the world**
   - No firewall configuration needed
   - No need to keep your PC on
   - Works 24/7 (on paid tier) or when active (free tier)

---

## 🎉 That's It!

Your chatbot is now live on the cloud!

**Share this URL with your organization:**
```
https://prosonic-chatbot.onrender.com
```

---

## ⚠️ Important Notes

### Free Tier:
- ✅ Free forever
- ✅ 750 hours/month
- ⚠️ Spins down after 15 minutes of inactivity
- ⚠️ First request after spin-down takes 30-60 seconds
- ✅ Perfect for testing

### Starter Tier ($7/month):
- ✅ Always on (no spin-down)
- ✅ Better performance
- ✅ No delay on first request
- ✅ Recommended for production

---

## 🔄 Updating Your Chatbot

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

## 📊 What Works on Render

### ✅ Works:
- Flask web server
- Knowledge base (96 Q&A entries)
- Chat interface
- Fast responses from knowledge base
- All Prosonic product information
- Troubleshooting guides

### ❌ Doesn't Work:
- Ollama AI (requires local installation)
- **But that's OK!** Knowledge base works perfectly!

### 💡 How It Works:
1. **First:** Checks knowledge base (instant answers)
2. **If no match:** Provides helpful fallback response
3. **All 96 Q&A entries** are available instantly!

---

## 🆘 Troubleshooting

### Build Fails:
- Check Render logs for error messages
- Ensure all files are committed to GitHub
- Verify `requirements.txt` is correct

### App Crashes:
- Check Render logs
- Ensure `knowledge_base.json` is committed
- Verify environment variables are set

### Slow Response (Free Tier):
- Normal for free tier (spins down after inactivity)
- First request after spin-down takes 30-60 seconds
- Subsequent requests are fast
- Upgrade to paid tier for always-on

---

## ✅ Deployment Checklist

- [ ] Code pushed to GitHub
- [ ] Render account created
- [ ] Web service created
- [ ] Environment variables set
- [ ] Build successful
- [ ] App accessible via URL
- [ ] Tested chatbot functionality
- [ ] Shared URL with organization

---

## 🎯 Next Steps

1. **Share URL** with your organization
2. **Test** from different devices
3. **Monitor** usage in Render dashboard
4. **Update** knowledge base as needed (just push to GitHub!)

---

**Your chatbot will be accessible from anywhere in the world!** 🌍

**No more firewall issues!** ✅

