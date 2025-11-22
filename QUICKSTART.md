# Quick Start Guide

## Step 1: Install Python Dependencies

Open PowerShell or Command Prompt in this folder and run:

```bash
pip install -r requirements.txt
```

## Step 2: Configure Your API Key

You have two options:

### Option A: Using the setup script (Recommended)
```bash
python setup.py
```
Enter your OpenAI API key when prompted.

### Option B: Manual setup
1. Create a file named `.env` in this folder
2. Add the following content:
```
OPENAI_API_KEY=your_actual_api_key_here
PORT=5000
```

## Step 3: Start the Chatbot

Run:
```bash
python app.py
```

Or use the Windows batch file:
```bash
start.bat
```

## Step 4: Open in Browser

Navigate to: **http://localhost:5000**

## That's it! 🎉

Your employees can now ask questions through the chatbot interface.

## Need Help?

- Make sure your OpenAI API key is valid
- Check that Python 3.7+ is installed
- Ensure port 5000 is not already in use (change PORT in .env if needed)

