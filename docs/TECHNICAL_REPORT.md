# Technical Report: MindConnect (Counsellor Anna)

## 1. Project Overview
MindConnect is a comprehensive tele-counselling platform built to bridge the gap between mental health professionals and those seeking support. The application provides separate, tailored experiences for **Counsellors** and **Counsellees**, featuring real-time communication, appointment management, and resource sharing.

### 1.1 Objectives
*   Provide a secure, private environment for counselling.
*   Enable real-time chat with message persistence.
*   Streamline appointment booking and availability management for counsellors.
*   Offer an intuitive, premium UI/UX for both user roles.

---

## 2. System Architecture
The application follows a modern, decoupled architecture leveraging the **Flutter** framework for cross-platform frontend and **Supabase** for a scalable backend-as-a-service (BaaS).

### 2.1 Technology Stack
*   **Frontend**: Flutter (Dart)
*   **State Management**: Riverpod (with Code Generation)
*   **Backend & Database**: Supabase (PostgreSQL)
*   **Real-time Interaction**: Supabase Realtime (WebSockets)
*   **Authentication**: Supabase Auth
*   **Navigation**: GoRouter (Role-based declarative routing)

---

## 3. Database & Security
The database is built on PostgreSQL with a focus on relational integrity and Row-Level Security (RLS) to ensure data privacy.

### 3.1 Key Entities
*   **Counsellors**: Stores professional details, ratings, and availability JSON.
*   **Counsellees**: Stores user profile information.
*   **Appointments**: Tracks session status, dates, and notes.
*   **Messages**: Facilitates real-time communication between participants.
*   **Resources**: Allows counsellors to upload and share therapeutic materials.

### 3.2 Row-Level Security (RLS)
Security is implemented at the database layer. For example, messages are only accessible to the sender and receiver:
```sql
CREATE POLICY "Participants can view their messages" ON messages 
    FOR SELECT USING (auth.uid() = sender_id OR auth.uid() = receiver_id);
```

---

## 4. Feature Implementation

### 4.1 Real-Time Chat System
The chat system uses PostgreSQL Change Data Capture (CDC) via Supabase Realtime. Messages are streamed directly to the UI using Riverpod's `StreamProvider`.

### 4.2 Dynamic Availability Management
Counsellors can set their recurring weekly availability. The system stores this in a JSONB field, allowing for flexible schedule definitions without complex table joins.

### 4.3 Role-Based Navigation
Navigation is handled by `GoRouter`. The system checks user metadata upon login to determine whether to redirect to the Counsellee or Counsellor dashboard.

---

## 5. Technical Challenges & Solutions

### 5.1 Challenge: Stream Synchronization
**Problem**: Managing multiple message streams and ensuring UI updates occurred instantly without manual reloads.  
**Solution**: Implemented a centralized `ChatRepository` that provides stable `StreamProvider` instances. By watching these providers in the UI, Flutter widgets automatically rebuild whenever the underlying database table changes.

### 5.2 Challenge: Handling Disparate User Roles
**Problem**: The app required significantly different UIs for two user types.  
**Solution**: Utilized a "Profile Sync" trigger in PostgreSQL (`handle_new_user`) that automatically populates the correct profile table (Counsellor or Counsellee) based on Auth metadata, coupled with a declarative router that bifurcates the app flow.

---

## 6. Conclusion
MindConnect successfully demonstrates the power of a Flutter-Supabase-Riverpod stack. The resulting application is highly responsive, secure, and provides a seamless real-time experience. Future iterations will focus on video calling integration and AI-driven sentiment analysis for session notes.

---

## Supporting Code snippets

### A. Real-Time Message Stream (Repository)
```dart
Stream<List<Message>> getChatStream(String otherUserId) {
  final myId = _client.auth.currentUser!.id;
  return _client
      .from('messages')
      .stream(primaryKey: ['id'])
      .order('created_at', ascending: true)
      .map((data) => data
          .where((json) =>
              (json['sender_id'] == myId && json['receiver_id'] == otherUserId) ||
              (json['sender_id'] == otherUserId && json['receiver_id'] == myId))
          .map((json) => Message.fromJson(json))
          .toList());
}
```

### B. Role-Based Routing Logic
```dart
GoRoute(
  path: '/',
  redirect: (context, state) {
    if (!isOnboardingComplete) return '/onboarding';
    final user = authState.value;
    if (user == null) return '/login';
    final role = user.userMetadata?['role'];
    return role == 'counsellor' ? '/counsellor-home' : '/home';
  },
),
```
