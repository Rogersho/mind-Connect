# MindConnect

MindConnect is a Flutter mobile application designed to connect users with professional counsellors.

## Features
- **Role-based Authentication**: Separate flows for Counsellors and Counsellees.
- **Onboarding Tour**: Interactive guide for new users.
- **Counsellor Profiles**: Detailed profiles with specializations and ratings.
- **Booking System**: Easy appointment scheduling from availability calendars.
- **Secure Chat**: Real-time communication between users and counsellors.
- **Resource Sharing**: Upload and download self-help guides and exercises.
- **Material 3 Design**: Modern, clean, and accessible UI.

## Tech Stack
- **Frontend**: Flutter
- **State Management**: Riverpod
- **Navigation**: GoRouter
- **Backend**: Supabase (Auth, DB, Storage)
- **Local Storage**: SharedPreferences

## Getting Started

### Prerequisites
- Flutter SDK (>= 3.10.4)
- A Supabase project

### Setup
1. Clone the repository.
2. Run `flutter pub get`.
3. Update `lib/core/constants.dart` with your Supabase credentials.
4. Run the SQL from `schema.sql` in your Supabase dashboard.
5. Create storage buckets `profile-photos` (public) and `resources` (private) in Supabase.
6. Run `flutter pub run build_runner build` to generate necessary code.
7. Run the app using `flutter run`.

## Folder Structure
- `lib/core`: App-wide constants, themes, and configurations.
- `lib/features`: Business logic and UI organized by feature.
  - `auth`: Authentication and session management.
  - `counsellee`: Home screen, browsing, and booking.
  - `counsellor`: Dashboard, profile management, and scheduling.
  - `chat`: Real-time messaging.
  - `appointments`: Booking logic and history.
  - `resources`: Shared documents and uploads.
