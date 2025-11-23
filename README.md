# Unified AI Command Centre – Omni-Channel Communication Hub

A production-grade, full-stack AI-powered communication system for GharPey that manages all WhatsApp (text + voice) and email communication using automated workflows and intelligent replies in Kannada, Hindi, Nepali, and English.

## 🎯 Project Overview

This system provides a centralized communication platform that:
- Sends WhatsApp text, WhatsApp voice (TTS), and email messages
- Handles incoming replies (text + voice via ASR)
- Detects language, intent, and sentiment automatically
- Generates automatic responses and progresses users through workflows
- Provides an Admin Dashboard to manage templates, workflows, users, and conversation logs

## 🏗️ Architecture

```
gharpey-communication-hub/
├── backend/                 # FastAPI Backend
│   ├── ai_services/         # AI Brain (Language, Intent, Sentiment, Auto-Response)
│   ├── services/            # Communication Services (WhatsApp, Email, TTS, ASR)
│   ├── workflow/            # Workflow Engine
│   ├── database/            # Database Models & Connection
│   └── main.py              # FastAPI Application
├── frontend/                # Next.js Admin Dashboard
│   ├── app/                 # Next.js App Router
│   └── components/          # React Components
└── README.md                # This file
```

## 🚀 Quick Start

### Prerequisites

- Python 3.8+
- Node.js 18+
- PostgreSQL (or SQLite for development)
- Twilio account (for WhatsApp) - Optional, runs in mock mode without it

### Backend Setup

1. **Navigate to backend directory:**
```bash
cd gharpey-communication-hub/backend
```

2. **Create virtual environment:**
```bash
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
```

3. **Install dependencies:**
```bash
pip install -r requirements.txt
```

4. **Set environment variables:**
Create a `.env` file:
```env
DATABASE_URL=sqlite:///./gharpey_communication.db
TWILIO_ACCOUNT_SID=your_twilio_sid
TWILIO_AUTH_TOKEN=your_twilio_token
TWILIO_WHATSAPP_FROM=whatsapp:+14155238886
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=your_email@gmail.com
SMTP_PASSWORD=your_app_password
FROM_EMAIL=your_email@gmail.com
```

5. **Initialize database:**
```bash
python -c "from database.database import init_db; init_db()"
```

6. **Run the server:**
```bash
python main.py
# Or: uvicorn main:app --reload --port 8000
```

Backend will be available at `http://localhost:8000`

### Frontend Setup

1. **Navigate to frontend directory:**
```bash
cd gharpey-communication-hub/frontend
```

2. **Install dependencies:**
```bash
npm install
```

3. **Set environment variables:**
Create a `.env.local` file:
```env
NEXT_PUBLIC_API_URL=http://localhost:8000
```

4. **Run the development server:**
```bash
npm run dev
```

Frontend will be available at `http://localhost:3000`

## 📋 Core Features

### 1. Admin Dashboard (Frontend)

- **Send Messages**: Send WhatsApp text, voice, or email to selected users
- **User Management**: Create and manage users with language preferences
- **Template Management**: Create templates with variables like `{name}`, `{maid_name}`, `{salary_amount}`, `{due_date}`
- **Workflow Management**: Create and manage automated workflows
- **Conversation History**: View all incoming messages with AI analysis
- **Metrics Dashboard**: View sent, delivered, and reply statistics

### 2. Backend Engine

- **WhatsApp API**: Send text and voice messages via Twilio
- **Email API**: Send emails via SMTP
- **TTS Service**: Generate voice messages from text (Google TTS)
- **ASR Service**: Convert voice messages to text (Google Speech Recognition)
- **Workflow Engine**: Execute event-based and schedule-based workflows
- **Delivery Logs**: Track all sent messages and their status
- **State Tracking**: Maintain state for each workflow instance

### 3. AI Brain

- **Language Detection**: Automatically detects Kannada, Hindi, Nepali, or English
- **Intent Classification**: Classifies messages into intents (greeting, salary inquiry, payment confirmation, etc.)
- **Sentiment Analysis**: Analyzes sentiment (positive, negative, neutral)
- **Auto-Response Generation**: Generates context-aware responses in the user's language
- **Escalation Logic**: Escalates to human agents when needed

## 🗄️ Database Schema

### Tables

- **users**: User information and preferences
- **workflows**: Workflow templates
- **workflow_instances**: Active workflow instances per user
- **notifications**: Sent messages (WhatsApp/Email)
- **templates**: Message templates with variables
- **conversations**: Incoming messages with AI analysis
- **intents**: Intent classification training data

## 📡 API Endpoints

### User Management
- `POST /api/users` - Create user
- `GET /api/users` - List users
- `GET /api/users/{user_id}` - Get user details

### Templates
- `POST /api/templates` - Create template
- `GET /api/templates` - List templates
- `GET /api/templates/{template_id}` - Get template

### Messages
- `POST /api/messages/send` - Send messages to users

### Webhooks
- `POST /api/webhooks/whatsapp` - Handle incoming WhatsApp messages

### Conversations
- `GET /api/conversations` - Get conversation history

### Notifications
- `GET /api/notifications` - Get notification history

### Metrics
- `GET /api/metrics` - Get system metrics

### Workflows
- `POST /api/workflows` - Create workflow
- `GET /api/workflows` - List workflows
- `POST /api/workflows/{workflow_id}/start` - Start workflow for user

## 🔄 Workflow System

Workflows are defined as JSON with steps:

```json
{
  "name": "Salary Reminder",
  "trigger_type": "schedule",
  "trigger_config": {
    "cron": "0 9 * * 1"
  },
  "steps": [
    {
      "type": "send_message",
      "template_id": 1,
      "message_type": "whatsapp_text"
    },
    {
      "type": "wait",
      "condition": "reply_received"
    },
    {
      "type": "condition",
      "condition": {"field": "last_intent", "operator": "==", "value": "payment_confirmation"},
      "if_true": 3,
      "if_false": 4
    }
  ]
}
```

## 🌍 Multi-Language Support

The system supports:
- **Kannada** (kn)
- **Hindi** (hi)
- **Nepali** (ne)
- **English** (en)

All AI services (language detection, intent classification, sentiment analysis, auto-responses) work across all supported languages.

## 🔧 Configuration

### WhatsApp (Twilio)
- Set `TWILIO_ACCOUNT_SID` and `TWILIO_AUTH_TOKEN` in `.env`
- System runs in mock mode without credentials (for development)

### Email (SMTP)
- Configure SMTP settings in `.env`
- System runs in mock mode without credentials (for development)

### TTS/ASR
- Uses Google TTS and Google Speech Recognition
- No API keys required for basic usage
- For production, consider using paid services for better quality

## 📊 Sample Workflows

### 1. Onboarding Workflow
- Welcome message
- Collect user information
- Set preferences

### 2. Salary Reminder Workflow
- Send reminder message
- Wait for confirmation
- Follow up if no response

### 3. UPI/Document Reminder Workflow
- Send reminder
- Track response
- Escalate if needed

## 🧪 Testing

### Test API Endpoints
```bash
# Health check
curl http://localhost:8000/health

# Create user
curl -X POST http://localhost:8000/api/users \
  -H "Content-Type: application/json" \
  -d '{"name": "Test User", "phone": "+1234567890", "language_preference": "english"}'

# Send message
curl -X POST http://localhost:8000/api/messages/send \
  -H "Content-Type: application/json" \
  -d '{"user_ids": [1], "message_type": "whatsapp_text", "content": "Hello!"}'
```

## 📈 Scalability

The system is designed to handle millions of users:
- Database indexing on frequently queried fields
- Async message sending
- Workflow state management
- Efficient AI service caching
- Horizontal scaling support (add more workers)

## 🔐 Security

- Environment variables for sensitive credentials
- SQL injection protection (SQLAlchemy ORM)
- CORS configuration
- Input validation (Pydantic models)

## 📝 License

This project is proprietary software for GharPey.

## 🤝 Contributing

This is an internal project. For questions or issues, contact the development team.

## 📞 Support

For technical support or questions, please refer to the documentation or contact the development team.

---

**Built with ❤️ for GharPey**

