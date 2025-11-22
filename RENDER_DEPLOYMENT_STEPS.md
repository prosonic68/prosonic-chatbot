# 🚀 Deploy to Render - Step by Step Guide

Follow these steps exactly to deploy your chatbot to Render.

---

## 📋 STEP 1: Push Code to GitHub (5 minutes)

### 1.1. Create GitHub Account (if you don't have one)
- Go to: https://github.com
- Click "Sign up"
- Create free account

### 1.2. Create New Repository
1. Go to: https://github.com/new
2. **Repository name:** `prosonic-chatbot`
3. **Description:** "Prosonic Company Chatbot"
4. Choose: **Public** (or Private if you prefer)
5. **IMPORTANT:** Do NOT check "Add a README file"
6. **IMPORTANT:** Do NOT add .gitignore or license
7. Click **"Create repository"**

### 1.3. Push Your Code
After creating the repository, GitHub will show you commands. 

**In your terminal (PowerShell or Command Prompt), run these commands:**

```bash
git remote add origin https://github.com/YOUR_USERNAME/prosonic-chatbot.git
```

**Replace `YOUR_USERNAME` with your actual GitHub username!**

Then run:
```bash
git branch -M main
git push -u origin main
```

**If it asks for username/password:**
- Username: Your GitHub username
- Password: Use a **Personal Access Token** (not your GitHub password)
  - Go to: https://github.com/settings/tokens
  - Click "Generate new token (classic)"
  - Check "repo" permission
  - Copy the token and use it as password

**Wait for code to upload** (may take 1-2 minutes)

---

## 📋 STEP 2: Sign Up for Render (2 minutes)

1. Go to: https://render.com
2. Click **"Get Started for Free"**
3. Click **"Sign up with GitHub"** (easiest way!)
4. Authorize Render to access your GitHub
5. Verify your email (check inbox)

---

## 📋 STEP 3: Deploy on Render (5 minutes)

### Method 1: Using Blueprint (Easiest - Recommended)

1. Go to: https://dashboard.render.com
2. Click the **"New +"** button (top right)
3. Select **"Blueprint"**
4. You'll see your GitHub repositories
5. Find and click on **`prosonic-chatbot`**
6. Click **"Apply"**
7. Render will automatically:
   - Read your `render.yaml` file
   - Configure everything
   - Start building
8. **Wait 2-5 minutes** for deployment
9. You'll see build logs - wait for "Your service is live"
10. **Done!** You'll get a URL like: `https://prosonic-chatbot.onrender.com`

---

### Method 2: Manual Setup (If Blueprint doesn't work)

1. Go to: https://dashboard.render.com
2. Click **"New +"** → **"Web Service"**
3. **Connect Repository:**
   - Click "Connect account" if needed
   - Select your GitHub account
   - Find **`prosonic-chatbot`** repository
   - Click **"Connect"**

4. **Configure Service:**

   **Basic Settings:**
   - **Name:** `prosonic-chatbot`
   - **Region:** Choose closest to you (Singapore, Mumbai, etc.)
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
   - Add these one by one:
     - Key: `PYTHON_VERSION` → Value: `3.13.0`
     - Key: `PORT` → Value: `5000`
     - Key: `DEBUG` → Value: `false`

6. **Deploy:**
   - Click **"Create Web Service"**
   - Wait 2-5 minutes
   - Watch the build logs

---

## 📋 STEP 4: Test Your Chatbot

1. Once deployment completes, you'll see a URL like:
   ```
   https://prosonic-chatbot.onrender.com
   ```

2. **Click the URL** or copy and paste in browser

3. **Test it:**
   - You should see the chatbot interface
   - Try asking: "What is Prosonic?"
   - It should respond using your knowledge base!

4. **Share with your organization:**
   - This URL works from **anywhere in the world**
   - No firewall configuration needed
   - Works on any device (PC, mobile, tablet)

---

## ✅ That's It!

Your chatbot is now live on the cloud! 🎉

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
- ⚠️ First request after spin-down takes 30-60 seconds (waking up)
- ✅ Perfect for testing and small teams

### Paid Tier ($7/month):
- ✅ Always on (no spin-down)
- ✅ Faster response
- ✅ No delay on first request
- ✅ Recommended for production use

---

## 🔄 Updating Your Chatbot

**To update your chatbot later:**

1. Make changes to your code
2. Commit and push:
   ```bash
   git add .
   git commit -m "Updated chatbot"
   git push
   ```
3. Render will **automatically deploy** the update!
4. Takes 2-5 minutes

---

## 🆘 Troubleshooting

### Build Fails:
- Check the build logs in Render dashboard
- Make sure all files are pushed to GitHub
- Verify `requirements.txt` is correct

### App Crashes:
- Check the logs in Render dashboard
- Make sure `knowledge_base.json` is in the repository
- Verify environment variables are set

### Can't Access:
- Wait a few seconds (free tier may be spinning up)
- Check the service status in Render dashboard
- Try refreshing the page

---

## 📊 What Works on Render

### ✅ Works:
- Flask web server
- Knowledge base (96 Q&A entries) - **This is the main feature!**
- Chat interface
- Fast responses
- All Prosonic information

### ❌ Doesn't Work:
- Ollama AI (requires local installation)
- **But that's OK!** Your knowledge base works perfectly!

---

## 🎯 Summary

1. ✅ Push code to GitHub
2. ✅ Sign up for Render
3. ✅ Deploy using Blueprint
4. ✅ Get your URL
5. ✅ Share with organization

**Total time: ~10-15 minutes**

**Result: Chatbot accessible from anywhere in the world!** 🌍

---

**Need help? Check the logs in Render dashboard for any errors!**

