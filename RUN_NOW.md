# 🚀 Run the Project Now - Step by Step

## ⚡ Quick Start (Copy-Paste These Commands)

### Terminal 1: Backend Server

**Open PowerShell and run these commands one by one:**

```powershell
# Step 1: Go to backend folder
cd C:\Users\prath\OneDrive\Desktop\deepfakeDetection\gharpey-communication-hub\backend

# Step 2: Install dependencies (first time only)
pip install -r requirements-core.txt

# Step 3: Start backend server
python main.py
```

**✅ You should see:**
```
INFO:     Uvicorn running on http://0.0.0.0:8000
```

**Keep this terminal open!**

---

### Terminal 2: Frontend Server

**Open a NEW PowerShell window and run:**

```powershell
# Step 1: Go to frontend folder
cd C:\Users\prath\OneDrive\Desktop\deepfakeDetection\gharpey-communication-hub\frontend

# Step 2: Install dependencies (first time only)
npm install

# Step 3: Start frontend server
npm run dev
```

**✅ You should see:**
```
- ready started server on 0.0.0.0:3000
```

**Keep this terminal open too!**

---

## 🌐 Open in Browser

1. **Open your web browser**
2. **Go to:** http://localhost:3000
3. **You should see the Admin Dashboard!**

---

## ✅ Verify Everything Works

### Test Backend:
- http://localhost:8000/health → Should show `{"status":"healthy"}`
- http://localhost:8000/api/users → Should show 2 users

### Test Frontend:
- http://localhost:3000 → Should show dashboard
- Click "Users" → Should see Chetan and Prathemesh
- Click "Conversations" → Should see 7 conversations

---

## 📋 Complete Command Checklist

### Backend (Terminal 1):
```powershell
cd C:\Users\prath\OneDrive\Desktop\deepfakeDetection\gharpey-communication-hub\backend
pip install -r requirements-core.txt
python main.py
```

### Frontend (Terminal 2):
```powershell
cd C:\Users\prath\OneDrive\Desktop\deepfakeDetection\gharpey-communication-hub\frontend
npm install
npm run dev
```

---

## 🎯 What You Should See

**Backend Terminal:**
```
INFO:     Uvicorn running on http://0.0.0.0:8000
INFO:     Application startup complete.
```

**Frontend Terminal:**
```
- ready started server on 0.0.0.0:3000
- Local: http://localhost:3000
```

**Browser:**
- Beautiful admin dashboard
- Sidebar navigation
- Users, Templates, Conversations visible

---

## 🆘 If Something Doesn't Work

### Backend errors?
- Make sure Python is installed: `python --version`
- Install dependencies: `pip install -r requirements-core.txt`

### Frontend errors?
- Make sure Node.js is installed: `node --version`
- Install dependencies: `npm install`

### Data not showing?
- Check backend is running: http://localhost:8000/health
- Check browser console (F12) for errors
- Make sure both servers are running

---

## 🎉 That's It!

Once both terminals show the success messages above, you're ready to use the dashboard!

**Access:**
- Dashboard: http://localhost:3000
- API Docs: http://localhost:8000/docs


