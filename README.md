# Vaani Setu

Vaani Setu is a Flutter voice-calling application built to make phone-style communication simple across languages. Each signed-in user receives a six-digit Vaani number beginning with `0209`, can search for another user by number, and can place real-time audio calls.

## Features

- Email and password authentication
- Automatic Vaani number assignment
- User-to-user calling by Vaani number
- Real-time audio through LiveKit
- Azure bridge for call signaling and LiveKit tokens
- Firebase Cloud Messaging support for incoming-call notifications
- Configurable spoken and listening languages

## Technology

- Flutter Android app
- Firebase Auth for email/password sign-in
- Cloud Firestore for user numbers and call state
- Firebase Cloud Messaging for background incoming-call fallback
- Azure Container Apps
- LiveKit

## Project Structure

```text
lib/          Flutter application code
bridge/       Node.js signaling and LiveKit token service
functions/    Firebase Cloud Functions
android/      Android platform project
test/         Flutter tests
```

## Requirements

Install Flutter, Node.js, Firebase CLI, and Azure CLI.

## Local Setup

```powershell
flutter pub get
cd bridge
npm install
cd ..
```

Firebase Android config is expected at:

```text
android/app/google-services.json
```

Do not commit API keys, LiveKit secrets, service-account files, or JWT secrets. Use `bridge/.env.azure.example` for bridge configuration.

## Run the App

```powershell
flutter run
```

To use a custom bridge endpoint:

```powershell
flutter run --dart-define=BRIDGE_URL=https://your-bridge-url
```

## Build Android

The app has a default bridge URL configured in code. To override it:

```powershell
flutter build apk --debug --dart-define=BRIDGE_URL=https://your-bridge-url
```

```powershell
flutter build apk --debug
```

APK output:

```text
build/app/outputs/flutter-apk/app-debug.apk
```

## Azure Bridge

Deploy the bridge from the repo root:

```powershell
az containerapp up --name vaani-setu-bridge --resource-group <resource-group> --source bridge
```

Required runtime environment variables are documented in `bridge/.env.azure.example`. Do not commit real API keys, LiveKit secrets, service-account JSON, or JWT secrets.

## Firebase

Deploy Firestore rules:

```powershell
npx -y firebase-tools@latest deploy --only firestore:rules --project <firebase-project-id>
```

## Development

```powershell
flutter analyze
flutter test
```

## License

This project is currently maintained as a private prototype. Licensing terms will be added when it is released publicly.
