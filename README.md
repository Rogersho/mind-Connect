# MindConnect 🧠

**MindConnect** is a modern, feature-rich Flutter mobile application designed to bridge the gap between mental health professionals and those seeking guidance. It offers a seamless, secure, and intuitive platform for connecting with counsellors, managing appointments, and accessing valuable mental health resources.

---

## ✨ Key Features

### 🔐 User Experience & Security
- **Dual-Role Portal**: Specialized interfaces and workflows for both **Counsellors** and **Counsellees**.
- **Interactive Onboarding**: A smooth guided tour to help new users navigate the app's features with ease.
- **Secure Authentication**: Robust session management and data protection powered by Supabase.

### 📅 Appointment Management
- **Smart Booking**: Effortless scheduling through interactive availability calendars.
- **Real-Time Updates**: Stay informed with instant notifications for appointment statuses.
- **History Tracking**: Keep a comprehensive record of past and upcoming sessions.

### 💬 Communication & Resources
- **Encrypted Chat**: High-performance, real-time messaging for secure communication.
- **Resource Center**: A dedicated space for sharing and downloading self-help materials, exercises, and guides.
- **Profile Discovery**: Detailed counsellor profiles featuring specializations, ratings, and professional backgrounds.

### 🎨 Design & Accessibility
- **Material 3 UI**: Leveraging the latest design standards for a beautiful, modern look.
- **Dynamic Theming**: Support for both Light and Dark modes.
- **Responsive Layout**: Optimized for various screen sizes and orientations.

---

## 🛠 Tech Stack

- **Frontend Framework**: [Flutter](https://flutter.dev/)
- **State Management**: [Riverpod](https://riverpod.dev/)
- **Navigation**: [GoRouter](https://pub.dev/packages/go_router)
- **Backend-as-a-Service**: [Supabase](https://supabase.com/) (Authentication, Database, Real-time, Storage)
- **Local Persistence**: `SharedPreferences`
- **Code Generation**: `Freezed` & `JsonSerializable`

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (>= 3.10.4)
- A [Supabase](https://supabase.com/) Project

### Installation & Setup

1. **Clone the Repository**
   ```bash
   git clone https://github.com/Rogersho/mind-Connect.git
   cd mind-Connect
   ```

2. **Install Dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Environment**
   Update your Supabase credentials in `lib/core/constants.dart`:
   ```dart
   static const supabaseUrl = 'YOUR_SUPABASE_URL';
   static const supabaseAnonKey = 'YOUR_SUPABASE_ANON_KEY';
   ```

4. **Initialize Database**
   Execute the contents of `schema.sql` in your Supabase SQL Editor to set up the necessary tables and policies.

5. **Set Up Storage**
   In your Supabase Storage dashboard, create the following buckets:
   - `profile-photos`: Set as **Public**.
   - `resources`: Set as **Private**.

6. **Build Generated Code**
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

7. **Run the App**
   ```bash
   flutter run
   ```

---

## 📂 Project Structure

- `lib/core`: Foundation layers including theme, constants, and global providers.
- `lib/features`: Domain-driven feature modules.
    - `auth`: Authentication logic, registration, and login flows.
    - `counsellee`: Features specific to therapy seekers (browsing, booking).
    - `counsellor`: Tools for professionals (dashboard, schedule management).
    - `chat`: Real-time messaging implementation.
    - `appointments`: Core booking logic and scheduling service.
    - `resources`: File management and shared document logic.

---

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

---

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

