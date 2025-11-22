# 🚀 Deploy Your Chatbot - Complete Guide

## ⚠️ First: Fix GitHub Push Issue

You got an error: "push declined due to repository rule violations"

### Solution 1: Check Repository Settings on GitHub

1. Go to: https://github.com/prosonic68/prosonic-chatbot/settings
2. Click **"Branches"** (left sidebar)
3. Check if there are any **branch protection rules**
4. If yes, temporarily disable them OR
5. Go to **"Rules"** → **"Rulesets"** and check for any rules blocking pushes

### Solution 2: Force Push (If repository is empty or you're sure)

**⚠️ Only do this if the repository is new/empty:**

```bash
git push -u origin main --force
```

### Solution 3: Create Fresh Repository

If the above doesn't work, create a new repository:

1. Go to: https://github.com/new
2. Create new repo: `prosonic-chatbot-v2`
3. Then run:
```bash
git remote set-url origin https://github.com/prosonic68/prosonic-chatbot-v2.git
git push -u origin main
```

---

## 📋 STEP 1: Push to GitHub (If not done yet)

### Option A: If push worked

✅ Skip to STEP 2

### Option B: If push failed

**Try these commands:**

```bash
# Check current status
git status

# Make sure you're on main branch
git branch -M main

# Try push again
git push -u origin main
```

**If still fails, try force push (only if repo is empty):**
```bash
git push -u origin main --force
```

---

## 📋 STEP 2: Sign Up for Render

1. **Go to:** https://render.com
2. **Click:** "Get Started for Free"
3. **Click:** "Sign up with GitHub" (easiest!)
4. **Authorize** Render to access your GitHub
5. **Verify** your email (check inbox)

---

## 📋 STEP 3: Deploy on Render

### Method 1: Using Blueprint (Easiest - Recommended) ⭐

1. **Go to:** https://dashboard.render.com
2. **Click:** "New +" button (top right corner)
3. **Select:** "Blueprint"
4. **You'll see:** List of your GitHub repositories
5. **Find and click:** `prosonic-chatbot`
6. **Click:** "Apply"
7. **Wait:** 2-5 minutes (watch the build logs)
8. **Done!** You'll get a URL like: `https://prosonic-chatbot.onrender.com`

**That's it! Render reads your `render.yaml` file and configures everything automatically!**

---

### Method 2: Manual Setup (If Blueprint doesn't work)

1. **Go to:** https://dashboard.render.com
2. **Click:** "New +" → "Web Service"
3. **Connect Repository:**
   - Click "Connect account" if needed
   - Select your GitHub account
   - Find `prosonic-chatbot` repository
   - Click "Connect"

4. **Configure Service:**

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
   - Select **"Free"** (or "Starter" for $7/month - always on)

5. **Environment Variables:**
   - Click **"Advanced"** → **"Environment"**
   - Click **"Add Environment Variable"**
   - Add these:
     - `PYTHON_VERSION` = `3.13.0`
     - `PORT` = `5000`
     - `DEBUG` = `false`

6. **Deploy:**
   - Click **"Create Web Service"**
   - Wait 2-5 minutes
   - Watch build logs

---

## 📋 STEP 4: Test Your Chatbot

1. **Once deployment completes**, you'll see a URL:
   ```
   https://prosonic-chatbot.onrender.com
   ```

2. **Click the URL** or copy-paste in browser

3. **Test it:**
   - You should see the chatbot interface
   - Try asking: "What is Prosonic?"
   - It should respond using your knowledge base!

4. **Share with organization:**
   - This URL works from **anywhere in the world**
   - No firewall needed
   - Works on PC, mobile, tablet

---

## ✅ Quick Checklist

- [ ] Code pushed to GitHub successfully
- [ ] Render account created
- [ ] Repository connected to Render
- [ ] Service deployed (using Blueprint or Manual)
- [ ] Build completed successfully
- [ ] URL accessible in browser
- [ ] Chatbot responding correctly
- [ ] Shared URL with organization

---

## 🆘 Troubleshooting

### GitHub Push Failed:
- Check repository settings for branch protection
- Try force push (if repo is empty): `git push -u origin main --force`
- Or create a new repository

### Render Build Fails:
- Check build logs in Render dashboard
- Make sure all files are in GitHub
- Verify `requirements.txt` is correct
- Check `render.yaml` syntax

### App Crashes on Render:
- Check logs in Render dashboard
- Make sure `knowledge_base.json` is committed
- Verify environment variables are set
- Check if port is correct (should be 5000)

### Can't Access URL:
- Wait a few seconds (free tier may be spinning up)
- Check service status in Render dashboard
- Try refreshing the page
- Free tier takes 30-60 seconds to wake up after inactivity

---

## 📊 What Works on Render

### ✅ Works:
- Flask web server
- Knowledge base (96 Q&A entries) - **Main feature!**
- Chat interface
- Fast responses
- All Prosonic information

### ❌ Doesn't Work:
- Ollama AI (requires local installation)
- **But that's OK!** Knowledge base works perfectly!

---

## 🎯 Summary

**3 Simple Steps:**

1. **Push to GitHub** (if not done)
2. **Sign up for Render** (free)
3. **Deploy using Blueprint** (automatic!)

**Total time: ~10 minutes**

**Result: Chatbot accessible from anywhere!** 🌍

---

## 💡 Pro Tips

- **Free tier** spins down after 15 min inactivity (first request takes 30-60 sec)
- **Paid tier** ($7/month) is always on
- **Updates:** Just push to GitHub, Render auto-deploys!
- **Logs:** Check Render dashboard for any errors

---

**Need help? Check the logs in Render dashboard!**

