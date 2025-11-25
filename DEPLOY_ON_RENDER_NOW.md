# 🚀 Deploy on Render - Step by Step

Your code is on GitHub! Now let's deploy it on Render.

---

## 📋 STEP 1: Sign Up for Render (2 minutes)

1. **Go to:** https://render.com
2. **Click:** "Get Started for Free" (or "Sign Up")
3. **Click:** "Sign up with GitHub" ⭐ (Easiest way!)
4. **Authorize** Render to access your GitHub account
5. **Verify** your email (check your inbox)

---

## 📋 STEP 2: Deploy Your Chatbot (5 minutes)

### Method 1: Using Blueprint (Easiest - Recommended) ⭐

1. **Go to:** https://dashboard.render.com
2. **Click:** "New +" button (top right corner)
3. **Select:** "Blueprint"
4. **You'll see:** List of your GitHub repositories
5. **Find and click:** `prosonic-chatbot`
6. **Click:** "Apply"
7. **Wait:** 2-5 minutes (watch the build logs)
8. **Done!** You'll get a URL like: `https://prosonic-chatbot.onrender.com`

**That's it!** Render automatically reads your `render.yaml` file and configures everything!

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

## 📋 STEP 3: Test Your Chatbot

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

- [ ] Render account created
- [ ] Signed in to Render dashboard
- [ ] Selected "Blueprint" deployment
- [ ] Selected `prosonic-chatbot` repository
- [ ] Clicked "Apply"
- [ ] Build completed successfully
- [ ] URL accessible in browser
- [ ] Chatbot responding correctly
- [ ] Shared URL with organization

---

## 🆘 Troubleshooting

### Build Fails:
- Check build logs in Render dashboard
- Make sure all files are in GitHub
- Verify `requirements.txt` is correct
- Check `render.yaml` syntax

### App Crashes:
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

## 💡 Important Notes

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

## 🎯 Summary

**3 Simple Steps:**

1. **Sign up for Render** (with GitHub)
2. **Deploy using Blueprint** (automatic!)
3. **Share the URL** with your organization

**Total time: ~5-10 minutes**

**Result: Chatbot accessible from anywhere!** 🌍

---

**Ready? Go to https://render.com and follow the steps above!**

