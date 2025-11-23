# 🚀 Step-by-Step: Run the Project

Follow these steps in order to run the GharPey Communication Hub.

## Prerequisites Check

Before starting, make sure you have:
- ✅ Python 3.8+ installed
- ✅ Node.js installed (for frontend)
- ✅ Both terminals/PowerShell windows ready

---

## Step 1: Open First Terminal (Backend)

1. **Open PowerShell or Command Prompt**
2. **Navigate to backend folder:**
   ```powershell
   cd C:\Users\prath\OneDrive\Desktop\deepfakeDetection\gharpey-communication-hub\backend
   ```

3. **Verify you're in the right place:**
   ```powershell
   dir main.py
   ```
   Should show: `main.py`

---

## Step 2: Install Backend Dependencies (First Time Only)

**Only needed if you haven't installed before:**

```powershell
pip install -r requirements-core.txt
```

**Wait for installation to complete** (may take 2-5 minutes)

---

## Step 3: Start Backend Server

```powershell
python main.py
```

**You should see:**
```
INFO:     Started server process
INFO:     Waiting for application startup.
INFO:     Application startup complete.
INFO:     Uvicorn running on http://0.0.0.0:8000
```

**✅ Keep this terminal open!** The backend must keep running.

---

## Step 4: Verify Backend is Running

**Open a web browser** and go to:
- http://localhost:8000/health

**You should see:**
```json
{"status":"healthy","timestamp":"..."}
```

**Also test:**
- http://localhost:8000/api/users
- Should show JSON with 2 users (Chetan and Prathemesh)

**✅ Backend is working!**

---

## Step 5: Open Second Terminal (Frontend)

1. **Open a NEW PowerShell or Command Prompt window**
   - Don't close the backend terminal!
   - Keep both terminals open

2. **Navigate to frontend folder:**
   ```powershell
   cd C:\Users\prath\OneDrive\Desktop\deepfakeDetection\gharpey-communication-hub\frontend
   ```

3. **Verify you're in the right place:**
   ```powershell
   dir package.json
   ```
   Should show: `package.json`

---

## Step 6: Install Frontend Dependencies (First Time Only)

**Only needed if you haven't installed before:**

```powershell
npm install
```

**Wait for installation to complete** (may take 2-5 minutes)

**You should see:**
```
added 405 packages
```

---

## Step 7: Start Frontend Server

```powershell
npm run dev
```

**You should see:**
```
- ready started server on 0.0.0.0:3000
- Local: http://localhost:3000
```

**✅ Keep this terminal open too!** The frontend must keep running.

---

## Step 8: Open the Dashboard

1. **Open your web browser**
2. **Go to:** http://localhost:3000

**You should see:**
- Admin Dashboard
- Sidebar with menu items
- Dashboard overview with metrics

**✅ Frontend is working!**

---

## Step 9: Verify Data is Showing

### Check Users:
1. Click **"Users"** in the sidebar
2. You should see:
   - Chetan Sonawane
   - Prathemesh Mandlik

### Check Templates:
1. Click **"Templates"** in the sidebar
2. You should see 9 templates

### Check Conversations:
1. Click **"Conversations"** in the sidebar
2. You should see 7 conversations with AI analysis

### Check Notifications:
1. Check the **"Notifications"** section (if available)
2. Should show sent messages

---

## Step 10: Test Sending a Message

1. Click **"Send Messages"** in the sidebar
2. Select **"Chetan Sonawane"** (check the checkbox)
3. Select template: **"Salary Reminder - Hindi"**
4. Variables should auto-fill from user data
5. Click **"Send WhatsApp Text Message(s)"**
6. Should show success message

---

## Complete Setup Summary

### What Should Be Running:

**Terminal 1 (Backend):**
```
INFO:     Uvicorn running on http://0.0.0.0:8000
```

**Terminal 2 (Frontend):**
```
- ready started server on 0.0.0.0:3000
```

**Browser:**
- http://localhost:3000 (Dashboard)
- http://localhost:8000/docs (API Documentation)

---

## Troubleshooting

### Backend won't start?

**Error: Module not found**
```powershell
pip install -r requirements-core.txt
```

**Error: Port 8000 already in use**
- Close other applications using port 8000
- Or change port in `main.py`

### Frontend won't start?

**Error: npm not found**
- Install Node.js from https://nodejs.org/
- Restart terminal

**Error: Port 3000 already in use**
```powershell
npm run dev -- -p 3001
```

### Data not showing?

1. **Check backend is running:** http://localhost:8000/health
2. **Check API directly:** http://localhost:8000/api/users
3. **Check browser console (F12):** Look for errors
4. **Check Network tab:** See if API calls are failing

### Still having issues?

See `TROUBLESHOOTING.md` for detailed help.

---

## Quick Reference Commands

### Start Backend:
```powershell
cd backend
python main.py
```

### Start Frontend:
```powershell
cd frontend
npm run dev
```

### Test Backend:
- http://localhost:8000/health
- http://localhost:8000/api/users

### Access Dashboard:
- http://localhost:3000

---

## You're All Set! 🎉

Both servers are running and you can now:
- ✅ View users, templates, conversations
- ✅ Send messages
- ✅ View metrics
- ✅ Test all features

**Remember:** Keep both terminals open while using the application!

