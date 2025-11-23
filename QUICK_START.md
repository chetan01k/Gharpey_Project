# Quick Start Guide

Get the GharPey Communication Hub up and running in 5 minutes!

## Prerequisites

- Python 3.8+ installed
- Node.js 18+ installed
- Internet connection (for downloading packages)

## Step 1: Backend Setup (2 minutes)

```bash
# Navigate to backend directory
cd gharpey-communication-hub/backend

# Create virtual environment
python -m venv venv

# Activate virtual environment
# On Windows:
venv\Scripts\activate
# On macOS/Linux:
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Run setup script
python setup.py

# Start the server
python main.py
```

Backend is now running at `http://localhost:8000` 🎉

## Step 2: Frontend Setup (2 minutes)

Open a new terminal:

```bash
# Navigate to frontend directory
cd gharpey-communication-hub/frontend

# Install dependencies
npm install

# Start development server
npm run dev
```

Frontend is now running at `http://localhost:3000` 🎉

## Step 3: Test the System (1 minute)

1. **Open the dashboard**: http://localhost:3000
2. **Create a user**: Go to "Users" → "Add User"
3. **Create a template**: Go to "Templates" → "Create Template"
   - Example: "Hello {name}, your salary is {salary_amount}"
4. **Send a message**: Go to "Send Messages" → Select user → Select template → Send

## Verify Installation

### Check Backend API

```bash
# Health check
curl http://localhost:8000/health

# Should return: {"status": "healthy", "timestamp": "..."}
```

### Check Frontend

Open http://localhost:3000 in your browser. You should see the dashboard.

## Common Issues

### Port Already in Use

**Backend (8000)**:
```bash
# Change port in main.py or use:
uvicorn main:app --port 8001
```

**Frontend (3000)**:
```bash
# Change port:
npm run dev -- -p 3001
```

### Database Errors

If you see database errors:
```bash
cd backend
python setup.py
```

### Missing Dependencies

**Backend**:
```bash
pip install -r requirements.txt
```

**Frontend**:
```bash
npm install
```

## Next Steps

1. **Configure WhatsApp** (Optional):
   - Get Twilio credentials
   - Add to `.env` file in backend directory

2. **Configure Email** (Optional):
   - Get SMTP credentials
   - Add to `.env` file in backend directory

3. **Explore Features**:
   - Create workflows
   - Test AI responses
   - View conversation history

## Need Help?

- Check the main [README.md](README.md) for detailed documentation
- Review [ARCHITECTURE.md](ARCHITECTURE.md) for system design
- See [WORKFLOWS.md](WORKFLOWS.md) for workflow examples

---

**You're all set! Happy coding! 🚀**

