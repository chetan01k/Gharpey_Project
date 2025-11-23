# 🚀 How to Run the Project

## Quick Start (Easiest Method)

### Step 1: Start Backend Server

**Option A: Double-click the batch file**
- Navigate to: `gharpey-communication-hub\`
- Double-click: `start_backend.bat`

**Option B: Run in PowerShell**
```powershell
cd C:\Users\prath\OneDrive\Desktop\deepfakeDetection\gharpey-communication-hub
.\start_backend.bat
```

**Option C: Manual start**
```powershell
cd gharpey-communication-hub\backend
pip install -r requirements-core.txt
python main.py
```

✅ **Backend will run at:** http://localhost:8000
✅ **API Docs:** http://localhost:8000/docs

### Step 2: Start Frontend Dashboard (Optional)

**Note:** Requires Node.js installed (download from https://nodejs.org/)

**Option A: Double-click the batch file**
- Navigate to: `gharpey-communication-hub\`
- Double-click: `start_frontend.bat`

**Option B: Run in PowerShell**
```powershell
cd gharpey-communication-hub\frontend
npm install
npm run dev
```

✅ **Frontend will run at:** http://localhost:3000

## Verify It's Working

### Check Backend
Open browser: http://localhost:8000/health

Should see: `{"status":"healthy","timestamp":"..."}`

### Check Frontend
Open browser: http://localhost:3000

Should see: Admin Dashboard with sidebar navigation

## Project Location

Your project is located at:
```
C:\Users\prath\OneDrive\Desktop\deepfakeDetection\gharpey-communication-hub
```

## What You Can Do

Once running:

1. **Backend API** (http://localhost:8000)
   - View API documentation: http://localhost:8000/docs
   - Test endpoints using the interactive Swagger UI
   - All API endpoints are available

2. **Frontend Dashboard** (http://localhost:3000)
   - Create users
   - Create message templates
   - Send messages (WhatsApp/Email)
   - View conversation history
   - Manage workflows
   - View metrics

## Troubleshooting

### Backend won't start?

**Error: Module not found**
```powershell
cd backend
pip install -r requirements-core.txt
```

**Error: Port 8000 already in use**
- Close other applications using port 8000
- Or change port in `backend/main.py`

**Error: Database errors**
```powershell
cd backend
python setup.py
```

### Frontend won't start?

**Error: npm not found**
- Install Node.js from https://nodejs.org/
- Restart terminal after installation

**Error: Port 3000 already in use**
```powershell
npm run dev -- -p 3001
```

## Quick Test

1. Start backend (keep terminal open)
2. Open http://localhost:8000/docs
3. Try the `/health` endpoint
4. Try creating a user via `/api/users` endpoint

## Need More Help?

- See [START_HERE.md](START_HERE.md) for detailed instructions
- See [SETUP_INSTRUCTIONS.md](SETUP_INSTRUCTIONS.md) for setup help
- See [INSTALL_FIXES.md](INSTALL_FIXES.md) for common issues

---

**That's it! You're ready to go! 🎉**

