# Troubleshooting: Data Not Showing on Frontend

## Common Issues and Solutions

### Issue 1: Backend Not Running

**Symptoms:**
- Frontend shows "Loading..." but no data
- Browser console shows connection errors
- Data doesn't appear

**Solution:**
1. **Start the backend server:**
   ```powershell
   cd C:\Users\prath\OneDrive\Desktop\deepfakeDetection\gharpey-communication-hub\backend
   python main.py
   ```

2. **Verify backend is running:**
   - Open: http://localhost:8000/health
   - Should see: `{"status":"healthy","timestamp":"..."}`

3. **Check API endpoints:**
   - Open: http://localhost:8000/api/users
   - Should see JSON with user data

### Issue 2: Frontend Not Running

**Symptoms:**
- Can't access http://localhost:3000
- Page doesn't load

**Solution:**
1. **Start the frontend:**
   ```powershell
   cd C:\Users\prath\OneDrive\Desktop\deepfakeDetection\gharpey-communication-hub\frontend
   npm run dev
   ```

2. **Verify frontend is running:**
   - Open: http://localhost:3000
   - Should see the dashboard

### Issue 3: CORS Errors

**Symptoms:**
- Browser console shows CORS errors
- Network requests fail

**Solution:**
- The backend already has CORS enabled
- Make sure backend is running on port 8000
- Make sure frontend is running on port 3000

### Issue 4: API URL Mismatch

**Symptoms:**
- Frontend can't connect to backend
- Network errors in browser console

**Solution:**
1. **Check frontend API URL:**
   - Frontend uses: `http://localhost:8000` by default
   - Can be changed in `.env.local` file:
     ```
     NEXT_PUBLIC_API_URL=http://localhost:8000
     ```

2. **Verify both are running:**
   - Backend: http://localhost:8000
   - Frontend: http://localhost:3000

### Issue 5: Database Not Initialized

**Symptoms:**
- Backend runs but returns empty data
- No users/templates/messages

**Solution:**
1. **Re-initialize database:**
   ```powershell
   cd backend
   python setup.py
   ```

2. **Re-add sample data:**
   ```powershell
   python add_sample_users.py
   python add_sample_templates.py
   python add_sample_messages.py
   ```

## Quick Diagnostic Steps

### Step 1: Check Backend
```powershell
# Test backend health
curl http://localhost:8000/health

# Test users endpoint
curl http://localhost:8000/api/users
```

### Step 2: Check Frontend
1. Open browser console (F12)
2. Go to Network tab
3. Refresh page
4. Check if API calls are being made
5. Check for errors

### Step 3: Verify Both Servers
- **Backend Terminal:** Should show "Uvicorn running on http://0.0.0.0:8000"
- **Frontend Terminal:** Should show "ready started server on 0.0.0.0:3000"

## Complete Restart Procedure

If nothing works, restart everything:

1. **Stop all servers** (Ctrl+C in both terminals)

2. **Start Backend:**
   ```powershell
   cd backend
   python main.py
   ```
   Wait for: "Uvicorn running on http://0.0.0.0:8000"

3. **Start Frontend (new terminal):**
   ```powershell
   cd frontend
   npm run dev
   ```
   Wait for: "ready started server on 0.0.0.0:3000"

4. **Open browser:**
   - http://localhost:3000
   - Check browser console for errors

## Browser Console Debugging

1. **Open Developer Tools:** Press F12
2. **Check Console Tab:** Look for errors
3. **Check Network Tab:**
   - Filter by "XHR" or "Fetch"
   - Look for failed requests to `/api/users`, `/api/templates`, etc.
   - Check response status codes

## Common Error Messages

### "Network Error" or "Failed to fetch"
- **Cause:** Backend not running
- **Fix:** Start backend server

### "404 Not Found"
- **Cause:** Wrong API endpoint
- **Fix:** Check API URL in frontend code

### "CORS policy"
- **Cause:** CORS not configured (shouldn't happen)
- **Fix:** Backend has CORS enabled, restart backend

### Empty data arrays
- **Cause:** Database empty or not initialized
- **Fix:** Run sample data scripts

## Still Not Working?

1. **Check if ports are in use:**
   ```powershell
   netstat -ano | findstr :8000
   netstat -ano | findstr :3000
   ```

2. **Kill processes if needed:**
   ```powershell
   taskkill /PID <process_id> /F
   ```

3. **Restart everything from scratch**

---

**Need more help?** Check the browser console for specific error messages!


