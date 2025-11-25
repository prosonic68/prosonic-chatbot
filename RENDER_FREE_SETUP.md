# 🆓 Render Free Tier Setup - Step by Step

You're setting up on Render's free tier. Here's exactly what to fill:

---

## 📋 Required Fields

### 1. **Name:**
```
prosonic-chatbot
```

### 2. **Region:**
Choose the closest region to you:
- Singapore (for Asia)
- Mumbai (for India)
- Oregon (for US)
- Frankfurt (for Europe)

### 3. **Branch:**
```
main
```

### 4. **Root Directory:**
```
(Leave empty - don't type anything)
```

### 5. **Build Command:**
```
pip install -r requirements.txt
```

### 6. **Start Command:** ⭐ **IMPORTANT!**

**Replace the default command with:**
```
gunicorn app:app --config gunicorn_config.py
```

**Don't use:** `gunicorn your_application.wsgi` (that's wrong!)

**Use:** `gunicorn app:app --config gunicorn_config.py` ✅

### 7. **Instance Type:**
Select **"Free"** ⭐

---

## 🔧 Optional: Environment Variables

Click **"Advanced"** → **"Environment"** → **"Add Environment Variable"**

Add these (one by one):

1. **Key:** `PYTHON_VERSION`  
   **Value:** `3.13.0`

2. **Key:** `PORT`  
   **Value:** `5000`

3. **Key:** `DEBUG`  
   **Value:** `false`

---

## ✅ Then Click

**"Create Web Service"** button

---

## ⏱️ Wait for Deployment

- Takes 2-5 minutes
- Watch the build logs
- You'll see progress in real-time
- When done, you'll get your URL!

---

## 🎯 Summary

**Most Important Fields:**
- ✅ **Start Command:** `gunicorn app:app --config gunicorn_config.py`
- ✅ **Instance Type:** `Free`

**Fill these correctly and click "Create Web Service"!**

---

## 🆘 If You See Errors

### Build Fails:
- Check build logs
- Make sure `requirements.txt` is correct
- Verify all files are in GitHub

### App Crashes:
- Check service logs
- Make sure `knowledge_base.json` is committed
- Verify start command is correct

### Can't Access:
- Wait 30-60 seconds (free tier wakes up)
- Check service status
- Try refreshing

---

**Fill in the Start Command correctly and select Free tier, then click "Create Web Service"!**


