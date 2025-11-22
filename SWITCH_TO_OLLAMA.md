# Switching to Ollama - Complete Guide 🚀

## ✅ Code Updated!

I've updated your chatbot to use **Ollama** (free, local AI) instead of OpenAI API.

## 📋 Setup Steps

### Step 1: Install Ollama

1. **Download Ollama:**
   - Visit: https://ollama.com
   - Click "Download" for Windows
   - Run the installer
   - Follow the installation wizard

2. **Verify Installation:**
   - Open PowerShell or Command Prompt
   - Run: `ollama --version`
   - You should see the version number

### Step 2: Download a Model

Ollama needs a model to work. Download one (they're free):

**Recommended (Best Quality):**
```bash
ollama pull llama3.2
```

**Faster Alternative:**
```bash
ollama pull phi3
```

**Lightweight Option:**
```bash
ollama pull tinyllama
```

### Step 3: Install Python Library

Install the Ollama Python library:

```bash
pip install ollama
```

Or reinstall all dependencies:

```bash
pip install -r requirements.txt
```

This will install the `ollama` library and remove the `openai` dependency.

### Step 4: Update Your .env File (Optional)

You can configure which model to use. Update your `.env` file:

```env
OLLAMA_MODEL=llama3.2
OLLAMA_BASE_URL=http://localhost:11434
PORT=5000
```

**Note:** You can now **remove** the `OPENAI_API_KEY` from your `.env` file - it's no longer needed!

### Step 5: Start Ollama (if needed)

Ollama usually runs automatically in the background after installation. To verify:

```bash
ollama serve
```

If you see "Ollama is running", you're good! Press `Ctrl+C` to exit (it keeps running in background).

### Step 6: Start Your Chatbot

Now start your chatbot:

```bash
python app.py
```

Or double-click `start.bat`

## 🎉 That's It!

Your chatbot is now running on **free, local AI** with no API costs!

## How It Works Now

1. **Tries Ollama first** - Uses local AI for intelligent responses
2. **Falls back to knowledge base** - If Ollama is unavailable, uses your 26 Q&A entries
3. **Always works** - Either AI-powered or knowledge base mode

## Troubleshooting

### "ModuleNotFoundError: No module named 'ollama'"
```bash
pip install ollama
```

### "Ollama not found" or "Connection refused"
- Make sure Ollama is installed: https://ollama.com
- Restart your terminal after installation
- Start Ollama: `ollama serve`

### "Model not found"
- Download a model first: `ollama pull llama3.2`
- Check available models: `ollama list`

### Chatbot using knowledge base instead of AI?
- Check if Ollama is running: `ollama list`
- Make sure a model is downloaded: `ollama pull llama3.2`
- Restart the chatbot

## Model Recommendations

| Model | Best For | Command |
|-------|----------|---------|
| **llama3.2** | Best quality | `ollama pull llama3.2` |
| **phi3** | Faster responses | `ollama pull phi3` |
| **tinyllama** | Lightweight | `ollama pull tinyllama` |

## Benefits of Ollama

✅ **100% Free** - No API costs  
✅ **Private** - All data stays on your computer  
✅ **Fast** - Runs locally, no internet needed  
✅ **No Limits** - Unlimited queries  
✅ **Offline** - Works without internet  

## Next Steps

1. **Install Ollama** from https://ollama.com
2. **Download a model**: `ollama pull llama3.2`
3. **Install Python library**: `pip install ollama`
4. **Start your chatbot**: `python app.py`
5. **Test it!** Ask questions about your company

Your chatbot is now ready to use with free AI! 🎊

