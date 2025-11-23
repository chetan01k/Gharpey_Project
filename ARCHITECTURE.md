# System Architecture

## Overview

The Unified AI Command Centre is built with a microservices-inspired architecture, separating concerns into distinct layers:

```
┌─────────────────────────────────────────────────────────┐
│                   Frontend (Next.js)                     │
│              Admin Dashboard & UI                        │
└──────────────────────┬──────────────────────────────────┘
                       │ HTTP/REST
┌──────────────────────▼──────────────────────────────────┐
│              Backend API (FastAPI)                      │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐             │
│  │   User   │  │ Template │  │ Workflow │             │
│  │  APIs    │  │   APIs   │  │   APIs   │             │
│  └──────────┘  └──────────┘  └──────────┘             │
└──────┬──────────────┬──────────────┬───────────────────┘
       │              │              │
┌──────▼──────────────▼──────────────▼───────────────────┐
│              Service Layer                              │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐             │
│  │ WhatsApp │  │  Email   │  │   TTS    │             │
│  │ Service  │  │ Service  │  │ Service  │             │
│  └──────────┘  └──────────┘  └──────────┘             │
└──────┬──────────────┬──────────────┬───────────────────┘
       │              │              │
┌──────▼──────────────▼──────────────▼───────────────────┐
│              AI Brain Layer                             │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐             │
│  │ Language │  │  Intent  │  │Sentiment │             │
│  │ Detector │  │Classifier│  │ Analyzer │             │
│  └──────────┘  └──────────┘  └──────────┘             │
│  ┌──────────────────────────────────────────┐         │
│  │      Auto-Response Generator              │         │
│  └──────────────────────────────────────────┘         │
└──────┬──────────────────────────────────────────────────┘
       │
┌──────▼──────────────────────────────────────────────────┐
│              Database (PostgreSQL/SQLite)              │
│  Users | Workflows | Templates | Conversations         │
└─────────────────────────────────────────────────────────┘
```

## Component Details

### 1. Frontend Layer (Next.js)

**Technology**: React 18, Next.js 14, TypeScript, Tailwind CSS

**Components**:
- Dashboard Overview
- Send Messages Interface
- User Management
- Template Management
- Workflow Management
- Conversation History
- Metrics Dashboard

**Key Features**:
- Real-time updates
- Responsive design
- Toast notifications
- Form validation

### 2. Backend API Layer (FastAPI)

**Technology**: FastAPI, Python 3.8+, SQLAlchemy, Pydantic

**Endpoints**:
- RESTful API for all operations
- Webhook endpoints for incoming messages
- Async support for concurrent requests

**Key Features**:
- Automatic API documentation (Swagger)
- Request validation
- Error handling
- CORS support

### 3. Service Layer

#### WhatsApp Service
- **Provider**: Twilio (configurable)
- **Features**: Text and voice message sending
- **Fallback**: Mock mode for development

#### Email Service
- **Provider**: SMTP (configurable)
- **Features**: HTML and plain text emails
- **Fallback**: Mock mode for development

#### TTS Service
- **Provider**: Google TTS (gTTS)
- **Features**: Multi-language voice generation
- **Fallback**: pyttsx3 (offline)

#### ASR Service
- **Provider**: Google Speech Recognition
- **Features**: Multi-language speech-to-text
- **Fallback**: Sphinx (offline)

### 4. AI Brain Layer

#### Language Detector
- **Library**: langdetect
- **Languages**: Kannada, Hindi, Nepali, English
- **Accuracy**: High for common languages

#### Intent Classifier
- **Method**: Keyword-based + ML (extensible)
- **Intents**: Greeting, Salary Inquiry, Payment Confirmation, Document Request, UPI Reminder, Complaint, Question, Thank You
- **Extensible**: Easy to add new intents

#### Sentiment Analyzer
- **Method**: Keyword-based + TextBlob
- **Sentiments**: Positive, Negative, Neutral
- **Confidence**: Score-based

#### Auto-Responder
- **Method**: Template-based with context
- **Features**: Multi-language responses, Personalization, Escalation logic

### 5. Workflow Engine

**Architecture**:
- Event-driven workflow execution
- State management per instance
- Step-by-step execution
- Conditional branching
- Wait conditions

**Workflow Types**:
- **Event-based**: Triggered by user actions
- **Schedule-based**: Triggered by cron expressions

**Step Types**:
- `send_message`: Send notification
- `wait`: Pause workflow
- `condition`: Branch based on state
- `update_state`: Update workflow state

### 6. Database Layer

**Technology**: SQLAlchemy ORM

**Tables**:
- `users`: User information
- `workflows`: Workflow definitions
- `workflow_instances`: Active workflows
- `templates`: Message templates
- `notifications`: Sent messages
- `conversations`: Incoming messages
- `intents`: Training data

**Relationships**:
- Users → Notifications (one-to-many)
- Users → Conversations (one-to-many)
- Users → WorkflowInstances (one-to-many)
- Workflows → WorkflowInstances (one-to-many)
- Templates → Notifications (one-to-many)
- Notifications → Conversations (one-to-many)

## Data Flow

### Sending a Message

```
1. Admin selects users and template
2. Frontend → Backend API: POST /api/messages/send
3. Backend renders template with variables
4. Backend → Service Layer: Send via WhatsApp/Email
5. Service Layer → External API: Twilio/SMTP
6. Backend saves notification record
7. Backend → Frontend: Response with status
```

### Receiving a Message

```
1. WhatsApp/Email → Webhook: POST /api/webhooks/whatsapp
2. Backend extracts message content
3. If voice: ASR Service → Text
4. AI Brain:
   - Language Detector → Language
   - Intent Classifier → Intent
   - Sentiment Analyzer → Sentiment
5. Auto-Responder → Generate response
6. Escalation check → Human or Auto?
7. If auto: Send response via WhatsApp Service
8. Save conversation record
```

### Workflow Execution

```
1. Workflow triggered (event/schedule)
2. Create WorkflowInstance
3. Execute current step:
   - send_message → Send notification
   - wait → Pause until condition
   - condition → Branch to step
   - update_state → Update state
4. Move to next step
5. Repeat until complete
6. Update instance status
```

## Scalability Considerations

### Horizontal Scaling
- Stateless API design
- Database connection pooling
- Redis for caching (optional)
- Celery for background tasks (optional)

### Performance Optimization
- Database indexing
- Query optimization
- Async operations
- Caching frequently accessed data

### Monitoring
- Logging at all layers
- Metrics collection
- Error tracking
- Performance monitoring

## Security Architecture

### Authentication & Authorization
- API key authentication (to be implemented)
- Role-based access control (to be implemented)

### Data Protection
- Environment variables for secrets
- SQL injection prevention (ORM)
- Input validation (Pydantic)
- HTTPS in production

### Privacy
- User data encryption (to be implemented)
- GDPR compliance considerations

## Deployment Architecture

### Development
```
Frontend (localhost:3000) → Backend (localhost:8000) → SQLite
```

### Production
```
Frontend (CDN/Server) → Backend (Load Balancer) → PostgreSQL
                     ↓
              Redis Cache
                     ↓
              Celery Workers
```

## Future Enhancements

1. **Real-time Updates**: WebSocket support
2. **Advanced AI**: Transformer-based models
3. **Analytics**: Advanced metrics and insights
4. **Multi-tenancy**: Support multiple organizations
5. **Mobile App**: Native mobile application
6. **Voice Bot**: Interactive voice response system

