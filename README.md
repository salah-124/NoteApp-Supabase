# Note App — Supabase

A Flutter notes application using Supabase for authentication, cloud note storage and image uploads.

## Features

- Supabase email authentication: sign-up, login and logout
- Create, read, update and delete notes
- Add a title, content and image to a note
- Upload note images to Supabase Storage
- Reusable custom text, button, text-field and add-note components

## Tech Stack

Flutter · Dart · Supabase Auth · Supabase Database · Supabase Storage · Image Picker

## Screenshots

<img src="docs/screenshots/01-login.png" alt="Login" width="240"> <img src="docs/screenshots/02-sign-up.png" alt="Sign Up" width="240"> <img src="docs/screenshots/03-my-notes.png" alt="My Notes" width="240">

## Project Structure

```text
lib/
├── services/         # auth service and note service (Supabase calls)
├── shared/           # reusable text, button, text-field and add-note widgets
├── login_view.dart
├── signup_view.dart
├── home_view.dart    # notes list and note actions
└── main.dart         # app entry point and Supabase initialisation
```

- **Backend:** Supabase Auth, Database and Storage, accessed through the service layer in `lib/services`.
- **UI:** screens at the top level of `lib/`, with reusable components collected in `lib/shared`.

## Getting Started

### Requirements

Flutter SDK and a connected device or emulator.

### Run

```bash
flutter pub get
flutter run
```

## Project Status

This project is part of Salah Ayman's application-development portfolio. Some features depend on external APIs or backend configuration.

## Author

**Salah Ayman**  
GitHub: https://github.com/salah-124
