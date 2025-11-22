# Ollama Setup Guide - Free AI Chatbot 🆓

## What is Ollama?

Ollama is a **free, open-source** tool that lets you run large language models (LLMs) locally on your computer. No API keys, no payments, completely free!

## ✅ Setup Steps

### Step 1: Install Ollama

1. **Download Ollama:**
   - Go to: https://ollama.com
   - Click "Download" for Windows
   - Run the installer
   - Follow the installation wizard

2. **Verify Installation:**
   - Open PowerShell or Command Prompt
   - Run: `ollama --version`
   - You should see the version number

### Step 2: Download a Model

Ollama needs a model to work. Here are recommended models (free to download):

**For Best Quality (recommended):**
```bash
ollama pull llama3.2
```

**For Faster Performance (lighter):**
```bash
ollama pull phi3
```

**For Smaller Size:**
```bash
ollama pull tinyllama
```

**To see all available models:**
```bash
ollama list
```

**To download multiple models:**
```bash
ollama pull llama3.2
ollama pull phi3
```

### Step 3: Install Python Dependencies

Install the Ollama Python library:

```bash
pip install ollama
```

Or reinstall all dependencies:

```bash
pip install -r requirements.txt
```

### Step 4: Update Your Configuration (Optional)

You can configure which model to use in your `.env` file:

```env
OLLAMA_MODEL=llama3.2
OLLAMA_BASE_URL=http://localhost:11434
```

**Default model:** `llama3.2` (can be changed in `.env`)

### Step 5: Start Ollama Service

Ollama runs automatically in the background after installation. To verify:

```bash
ollama serve
```

If you see "Ollama is running", you're good! Press `Ctrl+C` to exit (it will keep running in background).

### Step 6: Start Your Chatbot

Now start your chatbot:

```bash
python app.py
```

Or double-click `start.bat`

## 🎉 That's It!

Your chatbot is now running on **free, local AI**!

## Model Recommendations

| Model | Size | Speed | Quality | Best For |
|-------|------|-------|---------|----------|
| **llama3.2** | Medium | Fast | Excellent | ✅ Recommended |
| **phi3** | Small | Very Fast | Good | Speed priority |
| **tinyllama** | Tiny | Fastest | Basic | Testing/Light use |
| **mistral** | Medium | Fast | Excellent | Alternative option |

## Troubleshooting

### "Ollama not found" error?
- Make sure Ollama is installed: https://ollama.com
- Restart your terminal after installation

### "Model not found" error?
- Download a model first: `ollama pull llama3.2`
- Check available models: `ollama list`

### "Connection refused" error?
- Start Ollama service: `ollama serve`
- Or restart Ollama from Windows menu

### Chatbot using knowledge base instead of AI?
- Check if Ollama is running: `ollama list`
- Make sure a model is downloaded: `ollama pull llama3.2`
- Restart the chatbot

## Switching Models

To use a different model, update your `.env` file:

```env
OLLAMA_MODEL=phi3
```

Or change it in `app.py` (line with `OLLAMA_MODEL =`).

## Benefits of Ollama

✅ **100% Free** - No API costs  
✅ **Private** - All data stays on your computer  
✅ **Fast** - Runs locally, no internet needed  
✅ **No Limits** - Unlimited queries  
✅ **Offline** - Works without internet  

## Next Steps

1. **Test the chatbot** - Ask it questions about your company
2. **Try different models** - Experiment with llama3.2, phi3, etc.
3. **Add more Q&A** - Share more questions with me anytime!

Enjoy your free AI chatbot! 🚀

