from flask import Flask, request, jsonify, render_template
from flask_cors import CORS
import os
from dotenv import load_dotenv
import json
import re
from difflib import SequenceMatcher

# Load environment variables
load_dotenv()

app = Flask(__name__)
CORS(app)

# Ollama configuration (optional - for local deployment)
OLLAMA_MODEL = os.getenv('OLLAMA_MODEL', 'llama3.2')  # Default model
OLLAMA_BASE_URL = os.getenv('OLLAMA_BASE_URL', 'http://localhost:11434')  # Default Ollama URL

# Try to import Ollama (may not be available on cloud platforms)
try:
    import ollama
    OLLAMA_AVAILABLE = True
except ImportError:
    OLLAMA_AVAILABLE = False
    print("⚠️  Ollama not available - using knowledge base mode only")

# Test Ollama connection (non-blocking)
def check_ollama():
    """Check if Ollama is available"""
    if not OLLAMA_AVAILABLE:
        return False
    try:
        ollama.list()
        return True
    except:
        return False

# Store conversation history (in production, use a database)
conversations = {}

# Check Ollama on startup
if check_ollama():
    print(f"✅ Ollama connected successfully! Using model: {OLLAMA_MODEL}")
else:
    print(f"⚠️  Warning: Could not connect to Ollama. Make sure Ollama is installed and running.")
    print(f"   Install Ollama from: https://ollama.com")
    print(f"   Chatbot will use knowledge base fallback until Ollama is available.")

def load_knowledge_base():
    """Load company knowledge base from JSON file"""
    try:
        with open('knowledge_base.json', 'r', encoding='utf-8') as f:
            return json.load(f)
    except FileNotFoundError:
        return {
            "company_info": {},
            "questions_and_answers": [],
            "faq": [],
            "contacts": {}
        }

def get_system_prompt(kb):
    """Generate system prompt with company knowledge base context"""
    company_name = kb.get('company_info', {}).get('name', 'the company')
    company_desc = kb.get('company_info', {}).get('description', '')
    
    qa_text = ""
    if kb.get('questions_and_answers'):
        qa_text = "\n\nCommon Questions and Answers:\n"
        for qa in kb['questions_and_answers']:
            qa_text += f"Q: {qa['question']}\nA: {qa['answer']}\n\n"
    
    contacts_text = ""
    if kb.get('contacts'):
        contacts_text = "\n\nImportant Contacts:\n"
        for role, contact in kb['contacts'].items():
            contacts_text += f"- {role.upper()}: {contact}\n"
    
    system_prompt = f"""You are a helpful assistant chatbot for {company_name} employees.
Your role is to answer questions about company policies, procedures, contacts, and general information.

{company_desc}

{qa_text}

{contacts_text}

When answering questions:
1. Use the information from the knowledge base above when relevant
2. Be friendly, professional, and helpful
3. If you don't have specific information, provide general guidance and suggest contacting the appropriate department
4. Keep responses concise and clear"""
    
    return system_prompt

def search_knowledge_base(query, kb):
    """Search knowledge base for relevant answers using keyword matching"""
    query_lower = query.lower()
    query_words = set(re.findall(r'\w+', query_lower))
    
    best_match = None
    best_score = 0
    threshold = 0.3  # Minimum similarity score
    
    # Search through all Q&A pairs
    for qa in kb.get('questions_and_answers', []):
        question_lower = qa['question'].lower()
        question_words = set(re.findall(r'\w+', question_lower))
        
        # Calculate word overlap score
        if query_words:
            overlap = len(query_words & question_words) / len(query_words)
            if overlap > best_score:
                best_score = overlap
                best_match = qa
    
    # If good match found, return the answer
    if best_match and best_score >= threshold:
        return best_match['answer']
    
    # Search in answer text as well (for broader matching)
    for qa in kb.get('questions_and_answers', []):
        answer_lower = qa['answer'].lower()
        answer_words = set(re.findall(r'\w+', answer_lower))
        
        if query_words:
            overlap = len(query_words & answer_words) / max(len(query_words), 1)
            if overlap > best_score:
                best_score = overlap
                best_match = qa
    
    if best_match and best_score >= threshold:
        return best_match['answer']
    
    return None

def get_fallback_response(user_message, kb):
    """Generate a fallback response using knowledge base search"""
    # First, try to find a direct match in knowledge base
    answer = search_knowledge_base(user_message, kb)
    
    if answer:
        return answer
    
    # If no match, provide helpful default response
    company_name = kb.get('company_info', {}).get('name', 'our company')
    
    # Check for common question patterns
    if any(word in user_message.lower() for word in ['contact', 'who', 'email', 'phone']):
        contacts = kb.get('contacts', {})
        if contacts:
            contact_info = "\n".join([f"- {role.upper()}: {contact}" for role, contact in contacts.items()])
            return f"Here are important contacts:\n\n{contact_info}\n\nFor more specific information, please contact AP Sir or refer to the knowledge base."
    
    return f"I'm currently operating in offline mode using the knowledge base. I couldn't find a specific answer to your question. Please contact AP Sir for assistance, or try rephrasing your question with keywords like 'tea time', 'service tickets', 'MD report', 'office checklist', etc."

@app.route('/')
def index():
    """Serve the main chat interface"""
    return render_template('index.html')

@app.route('/api/chat', methods=['POST'])
def chat():
    """Handle chat messages from employees"""
    try:
        data = request.json
        user_message = data.get('message', '').strip()
        session_id = data.get('session_id', 'default')
        
        if not user_message:
            return jsonify({'error': 'Message cannot be empty'}), 400
        
        # Load knowledge base
        kb = load_knowledge_base()
        system_prompt = get_system_prompt(kb)
        
        # Get or initialize conversation history for this session
        if session_id not in conversations:
            conversations[session_id] = [{
                'role': 'system',
                'content': system_prompt
            }]
        
        conversation_history = conversations[session_id]
        
        # Reload knowledge base to get latest updates (refresh system prompt)
        # Only update system message if conversation is new or if KB changed
        if len(conversation_history) == 1:  # Only system message, update it
            conversation_history[0]['content'] = system_prompt
        
        # Add user message to history
        conversation_history.append({
            'role': 'user',
            'content': user_message
        })
        
        # First, try knowledge base for fast response (much faster than Ollama)
        kb_answer = search_knowledge_base(user_message, kb)
        if kb_answer:
            assistant_message = kb_answer
            print("✅ Fast response from knowledge base")
        else:
            # If no knowledge base match, try Ollama (slower but more intelligent)
            # Only if Ollama is available (not on cloud platforms like Render)
            if OLLAMA_AVAILABLE:
                try:
                    # Only use last few messages for faster processing
                    recent_messages = conversation_history[-4:] if len(conversation_history) > 4 else conversation_history
                    
                    # Convert to Ollama format
                    ollama_messages = []
                    for msg in recent_messages:
                        if msg['role'] != 'system':
                            ollama_messages.append({
                                'role': msg['role'],
                                'content': msg['content']
                            })
                    
                    # Include system prompt context
                    system_msg = conversation_history[0] if conversation_history and conversation_history[0]['role'] == 'system' else None
                    
                    if system_msg:
                        # Add system context at the start
                        full_messages = [system_msg] + ollama_messages
                    else:
                        full_messages = ollama_messages
                    
                    # Optimize for speed: lower tokens, faster model settings
                    response = ollama.chat(
                        model=OLLAMA_MODEL,
                        messages=full_messages,
                        options={
                            'temperature': 0.5,  # Lower for faster, more focused responses
                            'num_predict': 300,  # Reduced tokens for speed
                            'top_p': 0.9,
                            'repeat_penalty': 1.1
                        }
                    )
                    
                    assistant_message = response['message']['content']
                    print(f"✅ Response from Ollama ({OLLAMA_MODEL})")
                    
                except Exception as ollama_error:
                    # If Ollama fails, use knowledge base fallback
                    error_str = str(ollama_error)
                    print(f"⚠️ Ollama error: {error_str}. Using knowledge base fallback.")
                    assistant_message = get_fallback_response(user_message, kb)
            else:
                # Ollama not available (e.g., on cloud platforms) - use knowledge base
                assistant_message = get_fallback_response(user_message, kb)
                print("✅ Response from knowledge base (Ollama not available)")
        
        # Add assistant response to history
        conversation_history.append({
            'role': 'assistant',
            'content': assistant_message
        })
        
        return jsonify({
            'response': assistant_message,
            'session_id': session_id,
            'source': 'knowledge_base' if kb_answer else 'ollama'
        })
    
    except Exception as e:
        print(f"Error: {str(e)}")
        # Last resort: try to use knowledge base
        try:
            kb = load_knowledge_base()
            fallback_answer = get_fallback_response(user_message, kb)
            return jsonify({
                'response': fallback_answer,
                'session_id': session_id,
                'note': 'Using knowledge base mode due to error'
            })
        except:
            return jsonify({
                'error': 'An error occurred. Please try again or contact support.',
                'details': str(e) if 'error' in str(e).lower() else 'Unknown error'
            }), 500

@app.route('/api/clear', methods=['POST'])
def clear_conversation():
    """Clear conversation history for a session"""
    try:
        data = request.json
        session_id = data.get('session_id', 'default')
        
        if session_id in conversations:
            conversations[session_id] = []
        
        return jsonify({'success': True, 'message': 'Conversation cleared'})
    
    except Exception as e:
        return jsonify({'error': f'An error occurred: {str(e)}'}), 500

@app.route('/health')
def health():
    """Health check endpoint"""
    if OLLAMA_AVAILABLE:
        try:
            # Test Ollama connection
            ollama.list()
            ollama_status = 'connected'
        except:
            ollama_status = 'disconnected'
    else:
        ollama_status = 'not_available'
    
    return jsonify({
        'status': 'healthy',
        'ollama_status': ollama_status,
        'model': OLLAMA_MODEL if OLLAMA_AVAILABLE else 'none',
        'fallback_available': True,
        'platform': 'cloud' if not OLLAMA_AVAILABLE else 'local'
    })

if __name__ == '__main__':
    # Production vs Development mode
    debug_mode = os.getenv('DEBUG', 'False').lower() == 'true'
    port = int(os.getenv('PORT', 5000))
    app.run(debug=debug_mode, host='0.0.0.0', port=port)

