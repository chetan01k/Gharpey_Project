# Project Structure

Complete overview of the GharPey Communication Hub codebase.

```
gharpey-communication-hub/
│
├── backend/                          # FastAPI Backend Application
│   ├── ai_services/                 # AI Brain Services
│   │   ├── __init__.py              # Package exports
│   │   ├── language_detector.py    # Language detection (Kannada, Hindi, Nepali, English)
│   │   ├── intent_classifier.py    # Intent classification (greeting, salary inquiry, etc.)
│   │   ├── sentiment_analyzer.py   # Sentiment analysis (positive, negative, neutral)
│   │   └── auto_responder.py        # Auto-response generation
│   │
│   ├── services/                    # Communication Services
│   │   ├── __init__.py              # Package exports
│   │   ├── whatsapp_service.py     # WhatsApp text & voice sending (Twilio)
│   │   ├── email_service.py         # Email sending (SMTP)
│   │   ├── tts_service.py          # Text-to-Speech (Google TTS)
│   │   └── asr_service.py          # Automatic Speech Recognition
│   │
│   ├── workflow/                    # Workflow Engine
│   │   ├── __init__.py              # Package exports
│   │   └── workflow_engine.py     # Workflow execution engine
│   │
│   ├── database/                    # Database Layer
│   │   ├── models.py                # SQLAlchemy models (Users, Workflows, Templates, etc.)
│   │   └── database.py              # Database connection & session management
│   │
│   ├── main.py                      # FastAPI application entry point
│   ├── setup.py                     # Setup script for initialization
│   ├── requirements.txt             # Python dependencies
│   └── .env.example                 # Environment variables template
│
├── frontend/                         # Next.js Frontend Application
│   ├── app/                         # Next.js App Router
│   │   ├── layout.tsx               # Root layout
│   │   ├── page.tsx                 # Home page
│   │   └── globals.css              # Global styles
│   │
│   ├── components/                  # React Components
│   │   ├── Dashboard.tsx            # Main dashboard router
│   │   ├── DashboardOverview.tsx    # Metrics & statistics
│   │   ├── SendMessages.tsx         # Send messages interface
│   │   ├── UsersList.tsx            # User management
│   │   ├── TemplatesList.tsx        # Template management
│   │   ├── WorkflowsList.tsx        # Workflow management
│   │   ├── ConversationsList.tsx    # Conversation history
│   │   ├── Settings.tsx             # Settings page
│   │   ├── Sidebar.tsx              # Navigation sidebar
│   │   └── Header.tsx               # Page header
│   │
│   ├── package.json                 # Node.js dependencies
│   ├── next.config.js               # Next.js configuration
│   ├── tailwind.config.js           # Tailwind CSS configuration
│   ├── tsconfig.json                # TypeScript configuration
│   └── postcss.config.js            # PostCSS configuration
│
├── README.md                         # Main documentation
├── ARCHITECTURE.md                   # System architecture details
├── WORKFLOWS.md                      # Workflow system documentation
├── SAMPLE_TRANSCRIPTS.md            # Sample conversation transcripts
├── QUICK_START.md                    # Quick start guide
├── PROJECT_STRUCTURE.md             # This file
└── .gitignore                        # Git ignore rules
```

## Backend Structure

### AI Services (`backend/ai_services/`)

**Purpose**: Core AI functionality for understanding and responding to user messages.

- **language_detector.py**: Detects language from text (Kannada, Hindi, Nepali, English)
- **intent_classifier.py**: Classifies user intent (greeting, salary inquiry, payment confirmation, etc.)
- **sentiment_analyzer.py**: Analyzes sentiment (positive, negative, neutral)
- **auto_responder.py**: Generates context-aware automatic responses

### Services (`backend/services/`)

**Purpose**: External communication services integration.

- **whatsapp_service.py**: Sends WhatsApp text and voice messages via Twilio
- **email_service.py**: Sends emails via SMTP
- **tts_service.py**: Converts text to speech audio files
- **asr_service.py**: Converts speech/audio to text

### Workflow (`backend/workflow/`)

**Purpose**: Automated workflow execution engine.

- **workflow_engine.py**: Executes workflows step-by-step, manages state, handles conditions

### Database (`backend/database/`)

**Purpose**: Database models and connection management.

- **models.py**: SQLAlchemy ORM models for all tables
- **database.py**: Database connection, session management, initialization

### Main Application (`backend/main.py`)

**Purpose**: FastAPI application with all API endpoints.

**Key Endpoints**:
- `/api/users` - User management
- `/api/templates` - Template management
- `/api/messages/send` - Send messages
- `/api/webhooks/whatsapp` - Incoming WhatsApp webhook
- `/api/conversations` - Conversation history
- `/api/workflows` - Workflow management
- `/api/metrics` - System metrics

## Frontend Structure

### App Router (`frontend/app/`)

**Purpose**: Next.js 14 App Router structure.

- **layout.tsx**: Root layout with global providers
- **page.tsx**: Main dashboard page
- **globals.css**: Global Tailwind CSS styles

### Components (`frontend/components/`)

**Purpose**: Reusable React components.

**Dashboard Components**:
- **Dashboard.tsx**: Routes to different views based on active tab
- **DashboardOverview.tsx**: Metrics, statistics, charts
- **SendMessages.tsx**: Interface for sending messages to users
- **UsersList.tsx**: User management (create, view, list)
- **TemplatesList.tsx**: Template management (create, view, list)
- **WorkflowsList.tsx**: Workflow management (view, list)
- **ConversationsList.tsx**: Conversation history with AI analysis
- **Settings.tsx**: System settings

**Layout Components**:
- **Sidebar.tsx**: Navigation sidebar
- **Header.tsx**: Page header with date/time

## Key Files

### Backend

- **main.py**: FastAPI application entry point, all API routes
- **setup.py**: Database initialization script
- **requirements.txt**: Python package dependencies
- **.env.example**: Environment variables template

### Frontend

- **package.json**: Node.js dependencies and scripts
- **next.config.js**: Next.js configuration
- **tailwind.config.js**: Tailwind CSS theme configuration
- **tsconfig.json**: TypeScript compiler configuration

## Data Flow

### Sending a Message

```
Frontend (SendMessages.tsx)
  ↓ HTTP POST
Backend (main.py: /api/messages/send)
  ↓
Service Layer (whatsapp_service.py / email_service.py)
  ↓
External API (Twilio / SMTP)
  ↓
Database (notifications table)
  ↓
Response to Frontend
```

### Receiving a Message

```
WhatsApp Webhook
  ↓ HTTP POST
Backend (main.py: /api/webhooks/whatsapp)
  ↓
ASR Service (if voice message)
  ↓
AI Services:
  - Language Detector
  - Intent Classifier
  - Sentiment Analyzer
  ↓
Auto-Responder
  ↓
WhatsApp Service (send response)
  ↓
Database (conversations table)
```

### Workflow Execution

```
Trigger (Event/Schedule)
  ↓
Workflow Engine (workflow_engine.py)
  ↓
Execute Step:
  - Send Message → Service Layer
  - Wait → Pause execution
  - Condition → Branch logic
  - Update State → Modify state
  ↓
Database (workflow_instances table)
```

## Database Schema

### Core Tables

- **users**: User information and preferences
- **workflows**: Workflow definitions
- **workflow_instances**: Active workflow executions
- **templates**: Message templates with variables
- **notifications**: Sent messages (WhatsApp/Email)
- **conversations**: Incoming messages with AI analysis
- **intents**: Intent classification training data

See `backend/database/models.py` for complete schema.

## Configuration

### Environment Variables

**Backend** (`.env`):
- `DATABASE_URL`: Database connection string
- `TWILIO_ACCOUNT_SID`: Twilio account SID
- `TWILIO_AUTH_TOKEN`: Twilio auth token
- `SMTP_HOST`: SMTP server host
- `SMTP_USER`: SMTP username
- `SMTP_PASSWORD`: SMTP password

**Frontend** (`.env.local`):
- `NEXT_PUBLIC_API_URL`: Backend API URL

## Development Workflow

1. **Backend Development**:
   ```bash
   cd backend
   python main.py  # Auto-reload on changes
   ```

2. **Frontend Development**:
   ```bash
   cd frontend
   npm run dev  # Hot reload on changes
   ```

3. **Database Changes**:
   - Modify models in `backend/database/models.py`
   - Run `python setup.py` to recreate tables

## Testing

### Backend API Testing

```bash
# Health check
curl http://localhost:8000/health

# Create user
curl -X POST http://localhost:8000/api/users \
  -H "Content-Type: application/json" \
  -d '{"name": "Test", "phone": "+1234567890"}'
```

### Frontend Testing

Open http://localhost:3000 and test UI interactions.

## Deployment

### Backend

- Use Gunicorn or uvicorn for production
- Set up PostgreSQL database
- Configure environment variables
- Set up reverse proxy (Nginx)

### Frontend

- Build: `npm run build`
- Start: `npm start`
- Deploy to Vercel, Netlify, or custom server

## Extending the System

### Adding New Intent

1. Update `backend/ai_services/intent_classifier.py`
2. Add keywords for new intent
3. Update `backend/ai_services/auto_responder.py` with responses
4. Add intent to database enum if needed

### Adding New Language

1. Update language detection mapping
2. Add templates in new language
3. Update AI service language support
4. Add TTS/ASR language codes

### Adding New Service

1. Create service file in `backend/services/`
2. Implement service interface
3. Add to `backend/services/__init__.py`
4. Integrate in `backend/main.py`

---

For detailed information, see:
- [README.md](README.md) - Main documentation
- [ARCHITECTURE.md](ARCHITECTURE.md) - System architecture
- [WORKFLOWS.md](WORKFLOWS.md) - Workflow system
- [QUICK_START.md](QUICK_START.md) - Quick start guide

