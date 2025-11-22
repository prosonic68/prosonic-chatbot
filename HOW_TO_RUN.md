# 🚀 How to Run Your Chatbot

## Quick Start (Easiest Method)

### Option 1: Double-click the batch file
Simply **double-click `start.bat`** in Windows Explorer.

### Option 2: Run from Command Prompt/PowerShell

1. **Open PowerShell or Command Prompt** in this folder
   - Right-click in the folder → "Open in Terminal" or "Open PowerShell here"

2. **Run this command:**
   ```bash
   python app.py
   ```

## What Will Happen

After running, you'll see output like this:
```
 * Running on http://127.0.0.1:5000
 * Running on http://localhost:5000
```

## Open the Chatbot

1. **Open your web browser** (Chrome, Edge, Firefox, etc.)
2. **Go to:** http://localhost:5000
3. **Start chatting!** Type a question and press Enter

## Stopping the Chatbot

- In the terminal window, press **Ctrl + C**
- Then press **Y** and Enter to confirm

## Troubleshooting

### "Module not found" error?
```bash
pip install -r requirements.txt
```

### "Port 5000 already in use" error?
The port is busy. Either:
- Close the other program using port 5000
- Change the PORT in your `.env` file to 8080 or another number

### "OPENAI_API_KEY not found" error?
Make sure you have a `.env` file with your API key. If not, run:
```bash
python setup.py
```

## That's It! 🎉

Your chatbot is now running and ready for your employees!

