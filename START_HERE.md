# 🚀 Start Here - Running the Application

## Quick Start Commands

### Option 1: Use Batch Files (Easiest)

**Backend:**
```bash
# Double-click or run:
start_backend.bat
```

**Frontend:**
```bash
# Double-click or run:
start_frontend.bat
```

### Option 2: Manual Start

#### Backend (Terminal 1)

```powershell
cd gharpey-communication-hub\backend
# Recommended: Use core requirements (no build tools needed)
pip install -r requirements-core.txt
# OR if you want minimal:
# pip install -r requirements-minimal.txt
# OR full requirements (may need C++ build tools):
# pip install -r requirements.txt
python main.py
```

Backend will run at: **http://localhost:8000**
API Documentation: **http://localhost:8000/docs**

#### Frontend (Terminal 2)

**Note:** You need Node.js installed first. Download from: https://nodejs.org/

```powershell
cd gharpey-communication-hub\frontend
npm install
npm run dev
```

Frontend will run at: **http://localhost:3000**

## Verify Installation

### Check Backend

Open browser: http://localhost:8000/health

Should see: `{"status":"healthy","timestamp":"..."}`

### Check Frontend

Open browser: http://localhost:3000

Should see: Admin Dashboard

## Troubleshooting

### Backend Issues

**Module not found errors:**
```powershell
cd backend
pip install -r requirements.txt
```

**Port 8000 already in use:**
- Change port in `main.py` or kill the process using port 8000

**Database errors:**
```powershell
cd backend
python setup.py
```

### Frontend Issues

**npm not found:**
- Install Node.js from https://nodejs.org/
- Restart terminal after installation

**Port 3000 already in use:**
```powershell
npm run dev -- -p 3001
```

## What's Running?

- **Backend API**: http://localhost:8000
- **API Docs**: http://localhost:8000/docs
- **Frontend Dashboard**: http://localhost:3000

## Next Steps

1. Open the dashboard at http://localhost:3000
2. Create a test user
3. Create a template
4. Send a test message

Enjoy! 🎉

