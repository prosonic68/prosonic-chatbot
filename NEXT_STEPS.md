# Next Steps - Getting Your Chatbot Running 🚀

## Step 1: Create the .env file

Create a file named `.env` in this folder and add this content:

```
OPENAI_API_KEY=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
PORT=5000
```

**Or** run the setup script (it will create the file for you):
```bash
python setup.py
```
When prompted, paste your API key.

## Step 2: Install Python Dependencies

Open PowerShell or Command Prompt in this folder and run:

```bash
pip install -r requirements.txt
```

This will install:
- Flask (web server)
- OpenAI (for ChatGPT API)
- Other required libraries

## Step 3: Start the Chatbot

You have two options:

### Option A: Use the batch file (Easiest)
```bash
start.bat
```

### Option B: Run directly
```bash
python app.py
```

## Step 4: Open in Your Browser

Once the server starts, you'll see:
```
Running on http://localhost:5000
```

Open your browser and go to: **http://localhost:5000**

## Step 5: Test It!

Type a question like:
- "What are the company policies?"
- "Tell me about our benefits"
- "Who do I contact for IT support?"

The chatbot will respond using ChatGPT!

## Troubleshooting

**If you get "Module not found" error:**
- Make sure you installed dependencies: `pip install -r requirements.txt`

**If port 5000 is busy:**
- Change PORT in .env file to another number like 8080

**If API key error:**
- Make sure .env file exists and contains OPENAI_API_KEY

## What's Next?

Once it's running, you can:
- Share the URL with employees
- Customize the chatbot's responses
- Add company-specific knowledge base
- Set up on a server for 24/7 access

Enjoy your chatbot! 🎉

