# Setup Instructions

## Prerequisites

1. **Python 3.8+** (You have Python 3.12.4 ✓)
2. **Node.js 18+** (Download from https://nodejs.org/ if not installed)
3. **pip** (Python package manager - comes with Python)

## Step-by-Step Setup

### Step 1: Install Backend Dependencies

Open PowerShell or Command Prompt and run:

```powershell
cd C:\Users\prath\OneDrive\Desktop\deepfakeDetection\gharpey-communication-hub\backend
pip install -r requirements.txt
```

**Expected output:** Packages will be downloaded and installed. This may take a few minutes.

**If you see errors:**
- Try: `python -m pip install -r requirements.txt`
- Or install packages individually:
  ```powershell
  pip install fastapi uvicorn sqlalchemy pydantic python-dotenv langdetect textblob gtts pyttsx3 speechrecognition twilio aiosmtplib
  ```

### Step 2: Initialize Database

```powershell
cd C:\Users\prath\OneDrive\Desktop\deepfakeDetection\gharpey-communication-hub\backend
python setup.py
```

**Expected output:**
```
✓ Created directory: temp/audio
✓ Created directory: logs
✓ Database initialized successfully
```

### Step 3: Start Backend Server

```powershell
cd C:\Users\prath\OneDrive\Desktop\deepfakeDetection\gharpey-communication-hub\backend
python main.py
```

**Expected output:**
```
INFO:     Started server process
INFO:     Waiting for application startup.
INFO:     Application startup complete.
INFO:     Uvicorn running on http://0.0.0.0:8000
```

**Keep this terminal open!** The server needs to keep running.

**Verify it's working:**
- Open browser: http://localhost:8000/health
- Should see: `{"status":"healthy","timestamp":"..."}`

### Step 4: Install Frontend Dependencies (New Terminal)

Open a **NEW** PowerShell/Command Prompt window:

```powershell
cd C:\Users\prath\OneDrive\Desktop\deepfakeDetection\gharpey-communication-hub\frontend
npm install
```

**If npm is not found:**
- Install Node.js from https://nodejs.org/
- Restart your terminal after installation
- Try again

### Step 5: Start Frontend Server

```powershell
cd C:\Users\prath\OneDrive\Desktop\deepfakeDetection\gharpey-communication-hub\frontend
npm run dev
```

**Expected output:**
```
- ready started server on 0.0.0.0:3000
- Local: http://localhost:3000
```

**Keep this terminal open too!**

### Step 6: Access the Application

1. **Frontend Dashboard:** http://localhost:3000
2. **Backend API:** http://localhost:8000
3. **API Documentation:** http://localhost:8000/docs

## Quick Test

1. Open http://localhost:3000
2. Click "Users" in sidebar
3. Click "Add User"
4. Fill in:
   - Name: Test User
   - Phone: +1234567890
   - Language: English
5. Click "Create"
6. You should see the user in the list!

## Troubleshooting

### Backend won't start

**Error: ModuleNotFoundError**
```powershell
# Make sure you're in the backend directory
cd backend
pip install -r requirements.txt
```

**Error: Port 8000 already in use**
- Close the other application using port 8000
- Or change port in `main.py`: `uvicorn.run(app, host="0.0.0.0", port=8001)`

### Frontend won't start

**Error: npm not found**
- Install Node.js from https://nodejs.org/
- Restart terminal

**Error: Port 3000 already in use**
```powershell
npm run dev -- -p 3001
```

### Database errors

```powershell
cd backend
python setup.py
```

## Using the Batch Files

Alternatively, you can use the provided batch files:

1. **Double-click `start_backend.bat`** - Starts backend server
2. **Double-click `start_frontend.bat`** - Starts frontend server

## What's Next?

- Read [README.md](README.md) for full documentation
- Check [QUICK_START.md](QUICK_START.md) for quick reference
- Explore [ARCHITECTURE.md](ARCHITECTURE.md) to understand the system

---

**Need help?** Check the error messages and refer to the troubleshooting section above.

