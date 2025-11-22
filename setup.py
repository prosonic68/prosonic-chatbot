"""
Setup script to configure the chatbot with your API key
"""
import os
import sys

def setup_environment():
    """Create .env file with API key"""
    
    # Check if .env already exists
    if os.path.exists('.env'):
        overwrite = input(".env file already exists. Overwrite? (y/n): ").strip().lower()
        if overwrite != 'y':
            print("Setup cancelled.")
            return
    
    # Get API key from user
    print("\n" + "="*50)
    print("Company Chatbot Setup")
    print("="*50 + "\n")
    
    api_key = input("Enter your OpenAI API key: ").strip()
    
    if not api_key:
        print("Error: API key cannot be empty!")
        sys.exit(1)
    
    # Get port (optional)
    port = input("Enter server port (default: 5000): ").strip()
    if not port:
        port = "5000"
    
    # Create .env file
    env_content = f"""# OpenAI API Key
OPENAI_API_KEY={api_key}

# Server Port
PORT={port}
"""
    
    try:
        with open('.env', 'w') as f:
            f.write(env_content)
        
        print("\n✅ Setup complete! Your .env file has been created.")
        print("\nTo start the chatbot, run: python app.py")
        print("Then open http://localhost:{} in your browser.\n".format(port))
        
    except Exception as e:
        print(f"Error creating .env file: {e}")
        sys.exit(1)

if __name__ == '__main__':
    setup_environment()

