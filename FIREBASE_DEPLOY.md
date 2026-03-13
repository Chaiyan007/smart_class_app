# Quick Firebase Deployment Instructions

## Status: ✅ Web app built and ready!

Your Flutter web app is built in `build/web/` directory.

## Fast Deployment (5 minutes)

### Step 1: Install Node.js
1. Download: https://nodejs.org/ (20.x LTS version)
2. Run the installer and accept all defaults
3. **Close and reopen PowerShell** to refresh PATH

### Step 2: Install Firebase CLI
```powershell
npm install -g firebase-tools
```

### Step 3: Login & Deploy
```powershell
cd c:\requirement.md\smart_class_app
firebase login
firebase deploy
```

That's it! Your app will be live at: **https://smart-class-app-dev.firebaseapp.com**

## What's Deployed
✅ `build/web/` - Complete Flutter web app
✅ `firebase.json` - Hosting configuration already set
✅ `.firebaserc` - Project linked to smart-class-app-dev

## If You Get an Error

### "firebase command not found"
→ Node.js not installed properly or PATH not refreshed
→ Solution: Download Node.js from nodejs.org and install manually

### "Project not found"
→ May need to create Firebase project first
→ Go to: https://console.firebase.google.com/
→ Create new project called "smart-class-app-dev"

### "Build folder missing"
→ Run first: `flutter build web --release`
→ We already did this for you! ✓

## Alternative: Deploy via Firebase Console

If CLI doesn't work:
1. Go to https://console.firebase.google.com/
2. Select "smart-class-app-dev" project
3. Go to Hosting → Add custom domain or use default
4. Use Firebase Console's upload feature to upload files from `build/web/`

## Need Help?

[Firebase Hosting Docs](https://firebase.google.com/docs/hosting)
[Node.js Download](https://nodejs.org/)
[Firebase CLI Docs](https://firebase.google.com/docs/cli)
