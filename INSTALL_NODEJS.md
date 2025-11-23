# 📦 How to Install Node.js on Windows

## Step-by-Step Installation Guide

### Step 1: Download Node.js

1. **Open your web browser** and go to:
   ```
   https://nodejs.org/
   ```

2. **You'll see two download options:**
   - **LTS (Recommended)** - Long Term Support version (stable)
   - **Current** - Latest features (may have bugs)
   
   **👉 Click the LTS button** (green button on the left)

3. **The download will start automatically**
   - File name will be something like: `node-v20.11.0-x64.msi`
   - Save it to your Downloads folder

### Step 2: Run the Installer

1. **Navigate to your Downloads folder**
   - Press `Windows Key + E` to open File Explorer
   - Go to `Downloads` folder
   - Find the Node.js installer file (ends with `.msi`)

2. **Double-click the installer file**
   - You may see a security warning - click "Run" or "Yes"

3. **Installation Wizard will open:**
   - Click **"Next"** on the welcome screen
   - **Accept the license agreement** and click "Next"
   - **Choose installation location** (default is fine) - click "Next"
   - **IMPORTANT:** Make sure "Add to PATH" is checked ✅
   - Click "Next"
   - Click "Install"
   - You may need to enter your admin password

4. **Wait for installation to complete**
   - Progress bar will show installation status
   - This usually takes 1-2 minutes

5. **Click "Finish"** when installation completes

### Step 3: Verify Installation

1. **Close ALL open terminals/PowerShell windows**
   - This is important! PATH changes only take effect in new terminals

2. **Open a NEW PowerShell or Command Prompt:**
   - Press `Windows Key + X`
   - Select "Windows PowerShell" or "Terminal"
   - Or search for "PowerShell" in Start menu

3. **Test Node.js:**
   ```powershell
   node --version
   ```
   Should show: `v20.11.0` (or similar version number)

4. **Test npm:**
   ```powershell
   npm --version
   ```
   Should show: `10.2.4` (or similar version number)

✅ **If you see version numbers, Node.js is installed correctly!**

### Step 4: Install Frontend Dependencies

Now you can install the frontend:

```powershell
cd C:\Users\prath\OneDrive\Desktop\deepfakeDetection\gharpey-communication-hub\frontend
npm install
```

This will download all required packages (may take 2-5 minutes)

### Step 5: Start Frontend

```powershell
npm run dev
```

You should see:
```
- ready started server on 0.0.0.0:3000
- Local: http://localhost:3000
```

Open http://localhost:3000 in your browser!

## Troubleshooting

### Problem: "node is not recognized" after installation

**Solution:**
1. **Restart your computer** (sometimes needed)
2. **Close and reopen terminal** (very important!)
3. **Check PATH manually:**
   ```powershell
   $env:PATH
   ```
   Should include: `C:\Program Files\nodejs\`

4. **If PATH is missing:**
   - Go to: Control Panel → System → Advanced System Settings
   - Click "Environment Variables"
   - Under "System Variables", find "Path"
   - Click "Edit"
   - Add: `C:\Program Files\nodejs\`
   - Click OK on all windows
   - Restart terminal

### Problem: Installation fails

**Solutions:**
- Run installer as Administrator (Right-click → Run as administrator)
- Disable antivirus temporarily
- Check if you have enough disk space (Node.js needs ~200MB)

### Problem: npm install is slow

**Solutions:**
- This is normal for first install (downloads many packages)
- Check your internet connection
- Use `npm install --verbose` to see progress

### Problem: Port 3000 already in use

**Solution:**
```powershell
npm run dev -- -p 3001
```
Then access at: http://localhost:3001

## Quick Reference

### After Installation, Always:

1. ✅ Close and reopen terminal
2. ✅ Verify with `node --version` and `npm --version`
3. ✅ Navigate to frontend folder
4. ✅ Run `npm install` (first time only)
5. ✅ Run `npm run dev` to start

## Alternative: Using Chocolatey (Advanced)

If you have Chocolatey package manager:

```powershell
choco install nodejs-lts
```

## What Gets Installed?

- **Node.js** - JavaScript runtime
- **npm** - Package manager (comes with Node.js)
- **npx** - Package runner (comes with Node.js)

## System Requirements

- **Windows 10 or later**
- **Administrator access** (for installation)
- **Internet connection** (for downloading packages)
- **~200MB disk space**

## Next Steps After Installation

1. ✅ Verify Node.js is installed
2. ✅ Install frontend dependencies: `npm install`
3. ✅ Start frontend: `npm run dev`
4. ✅ Open http://localhost:3000
5. ✅ Make sure backend is running at http://localhost:8000

---

**Need help?** If you encounter any issues, check the troubleshooting section above or restart your computer and try again.

**Download Link:** https://nodejs.org/

