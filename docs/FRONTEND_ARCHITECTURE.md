# Frontend Architecture Documentation

## 1. Directory Structure
```text
lib/
├── core/             # Cross-cutting concerns (Theme, Router, Supabase)
├── features/         # Feature-first modular organization
│   ├── auth/         # Login, Registration, State
│   ├── chat/         # Real-time messaging
│   ├── counsellor/   # Profile, Dashboard, Analytics
│   ├── counsellee/   # Explore, Sessions, Profile
│   └── appointments/ # Booking logic and Models
└── main.dart         # Entry point with ProviderScope
```

## 2. State Management Strategy
The project uses **Riverpod** for robust, testable, and compile-safe state management.

### 2.1 AsyncData Handling
Example of handling data from Supabase in the UI:
```dart
final appointmentsAsync = ref.watch(counselleeAppointmentsProvider(userId));

return appointmentsAsync.when(
  data: (list) => ListView.builder(...),
  loading: () => CircularProgressIndicator(),
  error: (e, _) => Text('Error: $e'),
);
```

### 2.2 Repository Pattern
All database interactions are abstracted into repositories to ensure the UI remains decoupled from the backend implementation.

## 3. UI/UX Principles
*   **Consistency**: Shared `AppColors` and typography.
*   **Responsiveness**: Uses `Expanded`, `Flexible`, and `SingleChildScrollView` for varied screen sizes.
*   **Performance**: Implements `CachedNetworkImage` for profile photos to reduce bandwidth and load times.
