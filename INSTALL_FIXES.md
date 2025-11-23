# Installation Fixes & Solutions

## Issue: sentencepiece Build Error

**Error:** `Failed to build 'sentencepiece' when getting requirements to build wheel`

**Solution:** Use `requirements-core.txt` instead of `requirements.txt`

The `sentencepiece` package requires C++ build tools on Windows, which are not needed for core functionality.

## Quick Fix

```powershell
cd gharpey-communication-hub\backend
pip install -r requirements-core.txt
python main.py
```

## Requirements Files Explained

1. **requirements-core.txt** ✅ **RECOMMENDED**
   - All packages needed for the communication hub
   - No C++ build tools required
   - No heavy ML libraries
   - Fast installation

2. **requirements-minimal.txt**
   - Similar to core, slightly different package versions
   - Also works without build tools

3. **requirements.txt**
   - Full requirements including optional ML libraries
   - Requires C++ build tools for sentencepiece
   - Only needed if you want advanced ML features

## Installation Steps

### Step 1: Install Core Requirements

```powershell
cd C:\Users\prath\OneDrive\Desktop\deepfakeDetection\gharpey-communication-hub\backend
pip install -r requirements-core.txt
```

### Step 2: Verify Installation

```powershell
python -c "import fastapi; print('✓ FastAPI installed')"
```

### Step 3: Start Server

```powershell
python main.py
```

## Alternative: Use Batch File

Simply double-click `start_backend.bat` - it will install dependencies and start the server automatically.

## If Installation Still Fails

1. **Check Python version:**
   ```powershell
   python --version
   ```
   Should be Python 3.8 or higher.

2. **Upgrade pip:**
   ```powershell
   python -m pip install --upgrade pip
   ```

3. **Install packages individually:**
   ```powershell
   pip install fastapi
   pip install uvicorn[standard]
   pip install sqlalchemy
   pip install pydantic
   pip install python-dotenv
   pip install langdetect
   pip install textblob
   ```

4. **Use virtual environment (recommended):**
   ```powershell
   python -m venv venv
   .\venv\Scripts\activate
   pip install -r requirements-core.txt
   ```

## What's Included in Core Requirements?

- ✅ FastAPI (Web framework)
- ✅ Uvicorn (ASGI server)
- ✅ SQLAlchemy (Database ORM)
- ✅ Pydantic (Data validation)
- ✅ Language detection (langdetect)
- ✅ Sentiment analysis (textblob)
- ✅ TTS/ASR libraries
- ✅ WhatsApp/Email services
- ❌ No torch/transformers (not needed)
- ❌ No sentencepiece (requires C++ build tools)

The core requirements include everything needed for the communication hub to work!

