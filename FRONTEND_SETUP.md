# Frontend Setup Guide

## Issue: npm is not recognized

This means Node.js is not installed on your system. The frontend requires Node.js to run.

## Solution: Install Node.js

### Step 1: Download Node.js

1. Go to: **https://nodejs.org/**
2. Download the **LTS (Long Term Support)** version
3. Choose the Windows installer (.msi file)
4. Run the installer and follow the setup wizard
5. **Important:** Make sure to check "Add to PATH" during installation

### Step 2: Verify Installation

After installing, **close and reopen** your terminal/PowerShell, then run:

```powershell
node --version
npm --version
```

You should see version numbers (e.g., `v20.10.0` and `10.2.3`)

### Step 3: Install Frontend Dependencies

```powershell
cd C:\Users\prath\OneDrive\Desktop\deepfakeDetection\gharpey-communication-hub\frontend
npm install
```

### Step 4: Start Frontend

```powershell
npm run dev
```

Frontend will be available at: **http://localhost:3000**

## Alternative: Use Backend Only

If you don't want to install Node.js right now, you can:

1. **Use the Backend API directly:**
   - Backend is running at: http://localhost:8000
   - API Documentation: http://localhost:8000/docs
   - You can test all features using the Swagger UI

2. **Use Postman or similar tools:**
   - Import the API endpoints
   - Test all functionality without the frontend

## Quick Node.js Installation Steps

1. Visit: https://nodejs.org/
2. Click "Download Node.js (LTS)"
3. Run the installer
4. Accept defaults (make sure "Add to PATH" is checked)
5. Restart your terminal
6. Run `npm --version` to verify

## After Installing Node.js

Once Node.js is installed:

```powershell
# Navigate to frontend directory
cd C:\Users\prath\OneDrive\Desktop\deepfakeDetection\gharpey-communication-hub\frontend

# Install dependencies (first time only)
npm install

# Start development server
npm run dev
```

The frontend will start and you'll see:
```
- ready started server on 0.0.0.0:3000
- Local: http://localhost:3000
```

## Troubleshooting

### npm still not found after installation

1. **Restart your terminal** - This is important!
2. **Check PATH:**
   ```powershell
   $env:PATH
   ```
   Should include Node.js path
3. **Manual PATH addition** (if needed):
   - Add `C:\Program Files\nodejs\` to system PATH

### Installation takes too long

- Use `npm install --verbose` to see progress
- Check internet connection
- Try `npm install --legacy-peer-deps` if there are dependency conflicts

## What You Can Do Without Frontend

The backend API is fully functional without the frontend:

1. **API Documentation:** http://localhost:8000/docs
   - Interactive Swagger UI
   - Test all endpoints
   - View request/response schemas

2. **Direct API Calls:**
   ```powershell
   # Create a user
   curl -X POST http://localhost:8000/api/users -H "Content-Type: application/json" -d '{"name":"Test User","phone":"+1234567890"}'
   ```

3. **Use Postman/Insomnia:**
   - Import API endpoints
   - Create collections
   - Test workflows

---

**Note:** The frontend is optional. The backend API provides all functionality and can be used independently.

