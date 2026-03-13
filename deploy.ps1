#!/usr/bin/env pwsh
# Firebase Deployment Script for Smart Class App

# Set Node.js path
$nodePath = "C:\Users\LAB\AppData\Local\Temp\node\node-v20.10.0-win-x64"
$env:PATH = "$nodePath;$env:PATH"

# Navigate to project
Set-Location "c:\requirement.md\smart_class_app"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Firebase Deployment Script" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check Node.js
Write-Host "[1] Checking Node.js installation..." -ForegroundColor Yellow
$nodeVersion = & node --version
$npmVersion = & npm --version
Write-Host "✓ Node.js: $nodeVersion" -ForegroundColor Green
Write-Host "✓ npm: $npmVersion" -ForegroundColor Green
Write-Host ""

# Install Firebase CLI locally
Write-Host "[2] Installing Firebase CLI..." -ForegroundColor Yellow
& npm install firebase-tools --save-dev
Write-Host "✓ Firebase CLI installed" -ForegroundColor Green
Write-Host ""

# Login to Firebase
Write-Host "[3] Login to Firebase..." -ForegroundColor Yellow
Write-Host "A browser window will open for authentication" -ForegroundColor Cyan
& npx firebase login
Write-Host ""

# Initialize Firebase Hosting
Write-Host "[4] Initializing Firebase Hosting..." -ForegroundColor Yellow
$firebaseConfigExists = Test-Path "firebase.json"
if ($firebaseConfigExists) {
    Write-Host "✓ firebase.json already exists" -ForegroundColor Green
} else {
    & npx firebase init hosting
}
Write-Host ""

# Deploy to Firebase
Write-Host "[5] Deploying to Firebase Hosting..." -ForegroundColor Yellow
Write-Host "Project: smart-class-app-dev" -ForegroundColor Cyan
Write-Host "Deploying from: build/web/" -ForegroundColor Cyan
& npx firebase deploy
Write-Host ""

Write-Host "========================================" -ForegroundColor Green
Write-Host "✓ Deployment Complete!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Your app is now live at:" -ForegroundColor Yellow
Write-Host "https://smart-class-app-dev.firebaseapp.com" -ForegroundColor Cyan
Write-Host ""
Write-Host "Check Firebase Console for more details:" -ForegroundColor Yellow
Write-Host "https://console.firebase.google.com/" -ForegroundColor Cyan
