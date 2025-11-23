# Fix npm PowerShell Execution Policy Error

## Problem

You see this error:
```
npm : File C:\Program Files\nodejs\npm.ps1 cannot be loaded because running scripts is disabled on this system.
```

## Solution: Change PowerShell Execution Policy

### Option 1: Set Execution Policy for Current User (Recommended)

Run this command in PowerShell **as Administrator**:

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

**Steps:**
1. Right-click on PowerShell
2. Select "Run as Administrator"
3. Run the command above
4. Type `Y` when prompted
5. Close and reopen PowerShell

### Option 2: Set Execution Policy for Current Session (Temporary)

If you can't run as Administrator, use this (only works for current session):

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process
```

### Option 3: Bypass for Current Session

```powershell
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process
```

## Verify Fix

After changing the policy, close and reopen PowerShell, then:

```powershell
npm --version
```

Should show: `10.x.x` (version number)

## Quick Fix Commands

**Run in PowerShell as Administrator:**

```powershell
# Set execution policy
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser

# Verify npm works
npm --version
```

## Alternative: Use Command Prompt Instead

If you prefer not to change PowerShell settings:

1. Open **Command Prompt** (cmd.exe) instead of PowerShell
2. npm will work there without any policy changes
3. Run your npm commands in Command Prompt

## What This Does

- **RemoteSigned**: Allows local scripts to run, but downloaded scripts need to be signed
- **CurrentUser**: Only affects your user account (safe)
- This is a common Windows security feature

## After Fixing

You can now run:
```powershell
cd C:\Users\prath\OneDrive\Desktop\deepfakeDetection\gharpey-communication-hub\frontend
npm install
npm run dev
```

