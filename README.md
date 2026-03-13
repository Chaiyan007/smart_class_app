# Smart Class App - Attendance & Engagement Tracking

A Flutter application for university classroom attendance verification and student engagement tracking using GPS, QR codes, and learning reflections.

## Project Overview

This app helps universities:
- Verify student attendance with GPS and QR code validation
- Capture pre-class and post-class learning reflections
- Track classroom engagement and participation
- Store data locally for offline functionality

## Getting Started

### Prerequisites
- Flutter SDK 3.11.1 or later
- Firebase CLI (for deployment)
- An active Firebase project

### Installation

1. **Clone and setup Flutter project**
   ```bash
   cd smart_class_app
   flutter pub get
   ```

2. **Install Firebase CLI**
   ```bash
   npm install -g firebase-tools
   ```
   Or if using Chocolatey on Windows:
   ```powershell
   choco install firebase-tools
   ```

3. **Login to Firebase**
   ```bash
   firebase login
   ```

## Building & Deployment

### Build Web App

Build the Flutter web application:
```bash
flutter build web --release
```

The optimized build will be generated in `build/web/` directory.

### Deploy to Firebase Hosting

#### Step 1: Initialize Firebase (First Time Only)
```bash
firebase init hosting
```
When prompted:
- **Project setup**: Choose existing Firebase project (smart-class-app-dev)
- **Public directory**: Enter `build/web`
- **Single-page app**: Select `Y` (Yes)
- **GitHub deploys**: Skip or configure as needed

#### Step 2: Deploy
```bash
firebase deploy
```

#### Complete Deployment Workflow
```bash
# 1. Build the web app
flutter build web --release

# 2. Deploy to Firebase Hosting
firebase deploy
```

### Continuous Deployment

For automated deployments on git push:

1. **Using GitHub Actions** (Optional)
   - Connect your GitHub repository to Firebase
   - Firebase will automatically deploy on push to main branch

2. **Manual Deployment**
   ```bash
   flutter build web --release && firebase deploy
   ```

## Firebase Project Configuration

### Current Setup
- **Project ID**: smart-class-app-dev
- **Hosting Domain**: Will be assigned after first deployment
- **Rewrites**: All routes redirect to index.html (SPA)
- **Cache Strategy**: 
  - Static assets (JS, CSS, WASM): 1 year cache
  - HTML/dynamic: 5 minutes cache

### Update Project ID
To use a different Firebase project:

1. Update `.firebaserc`:
   ```json
   {
     "projects": {
       "default": "your-firebase-project-id"
     }
   }
   ```

2. Run:
   ```bash
   firebase use --add
   ```

## Project Structure

```
smart_class_app/
├── lib/                    # Dart source code
│   ├── main.dart          # App entry point
│   ├── home_screen.dart   # Home screen UI
│   ├── check_in_screen.dart
│   ├── check_out_screen.dart
│   └── ...
├── web/                   # Web-specific files
├── build/
│   └── web/              # Generated web build (deployed to Firebase)
├── pubspec.yaml          # Flutter dependencies
├── firebase.json         # Firebase Hosting config
└── .firebaserc           # Firebase project settings
```

## Tech Stack

- **Frontend**: Flutter (Dart)
- **Local Storage**: Shared Preferences
- **Location Services**: Geolocator
- **QR Code Scanning**: mobile_scanner
- **Hosting**: Firebase Hosting
- **Deployment**: Firebase CLI

## Available Scripts

```bash
# Run development server (mobile/web)
flutter run -d web

# Build web app (release)
flutter build web --release

# Deploy to Firebase
firebase deploy

# View Firebase hosting deployment
firebase hosting:channel:list

# View Firebase logs
firebase functions:log
```

## Troubleshooting

### "firebase.json not found"
```bash
firebase init hosting
# Select your existing Firebase project
```

### Web app not loading after deployment
1. Clear browser cache (Ctrl+F5)
2. Check Firebase Hosting status in console
3. Verify `build/web/index.html` exists

### Building fails
```bash
flutter clean
flutter pub get
flutter build web --release
```

### Firebase authentication issues
```bash
firebase logout
firebase login
```

## Resources

- [Flutter Web Documentation](https://flutter.dev/docs/get-started/web)
- [Firebase Hosting Guide](https://firebase.google.com/docs/hosting)
- [Firebase CLI Reference](https://firebase.google.com/docs/cli)
- [Project Requirements](./requirement.md)

## Support

For issues or questions:
1. Check [Flutter documentation](https://docs.flutter.dev/)
2. Review [Firebase documentation](https://firebase.google.com/docs)
3. Check project requirements in [requirement.md](./requirement.md)
