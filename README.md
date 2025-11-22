# Company Chatbot - Employee Assistant

A web-based chatbot for your company employees to ask questions and get instant answers powered by ChatGPT API.

## Features

- 🤖 Interactive chat interface
- 💬 Conversation history per session
- 🎨 Modern and user-friendly UI
- 🔒 Secure API key management
- 📱 Responsive design

## Setup Instructions

### 1. Install Python Dependencies

Make sure you have Python 3.7+ installed, then run:

```bash
pip install -r requirements.txt
```

### 2. Configure API Key

1. Copy the example environment file:
   ```bash
   copy .env.example .env
   ```

2. Open `.env` and add your OpenAI API key:
   ```
   OPENAI_API_KEY=sk-your-actual-api-key-here
   PORT=5000
   ```

### 3. Run the Application

Start the Flask server:

```bash
python app.py
```

The chatbot will be available at: `http://localhost:5000`

## Usage

1. Open your web browser and navigate to `http://localhost:5000`
2. Type your question in the input field
3. Press Enter or click Send to get a response
4. Use the Clear button to start a new conversation

## Configuration

- **OPENAI_API_KEY**: Your OpenAI API key (required)
- **PORT**: Server port number (default: 5000)

## How It Works

- Each employee session maintains its own conversation history
- Messages are sent to OpenAI's GPT-3.5-turbo model
- Responses are streamed back in real-time
- The chat interface provides a smooth user experience

## Notes

- Keep your `.env` file secure and never commit it to version control
- For production use, consider:
  - Using a database for conversation storage
  - Adding authentication for employees
  - Implementing rate limiting
  - Using environment-specific configurations

## Troubleshooting

- **API Key Error**: Make sure your `.env` file contains a valid `OPENAI_API_KEY`
- **Port Already in Use**: Change the `PORT` in `.env` to a different number
- **Module Not Found**: Run `pip install -r requirements.txt` to install dependencies

## Support

For questions or issues, please contact your IT department.

