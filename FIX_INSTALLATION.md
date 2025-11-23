# Fix: ModuleNotFoundError - FastAPI Not Found

## Quick Fix - Run These Commands

**In your PowerShell terminal, run these commands one by one:**

```powershell
# Make sure you're in the backend folder
cd C:\Users\prath\OneDrive\Desktop\deepfakeDetection\gharpey-communication-hub\backend

# Install FastAPI and dependencies
python -m pip install fastapi
python -m pip install "uvicorn[standard]"
python -m pip install sqlalchemy
python -m pip install pydantic
python -m pip install python-dotenv
python -m pip install langdetect
python -m pip install textblob

# Verify installation
python -c "import fastapi; print('FastAPI installed successfully!')"
```

**If you see "FastAPI installed successfully!", then run:**
```powershell
python main.py
```

## Alternative: Use Batch File

**Double-click this file:**
- `backend\INSTALL_AND_RUN.bat`

This will install everything and start the server automatically.

## If Installation Still Fails

### Option 1: Install All at Once
```powershell
cd backend
python -m pip install fastapi uvicorn[standard] sqlalchemy pydantic pydantic-settings python-dotenv python-multipart langdetect textblob gtts pyttsx3 speechrecognition pydub twilio aiosmtplib email-validator pandas numpy
```

### Option 2: Use Requirements File
```powershell
cd backend
python -m pip install -r requirements-core.txt
```

### Option 3: Check Python Installation
```powershell
# Verify Python is working
python --version

# Check pip is working
python -m pip --version

# Try upgrading pip first
python -m pip install --upgrade pip
```

## Common Issues

### Issue: "pip is not recognized"
**Solution:** Use `python -m pip` instead of just `pip`

### Issue: Permission denied
**Solution:** Run PowerShell as Administrator

### Issue: Installation seems to hang
**Solution:** Wait - some packages take time to download

## After Installation

Once FastAPI is installed, you should be able to run:
```powershell
python main.py
```

And see:
```
INFO:     Uvicorn running on http://0.0.0.0:8000
```


