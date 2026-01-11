import 'package:flutter/material.dart';

class AppConstants {
  static const String appName = 'MindConnect';

  // Supabase (User needs to fill these)
  static const String supabaseUrl = 'https://qdmfkocafrzeptlnnbcb.supabase.co';
  static const String supabaseAnonKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InFkbWZrb2NhZnJ6ZXB0bG5uYmNiIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjYxNTE4MjMsImV4cCI6MjA4MTcyNzgyM30.io1-cPJecxe1oRbbGB9yqniXZqaiwMstdk82WCLQLIE';

  // Storage Buckets
  static const String bucketProfilePhotos = 'profile-photos';
  static const String bucketResources = 'resources';

  // Shared Preferences Keys
  static const String keyOnboardingComplete = 'onboarding_complete';
}

class AppColors {
  static const Color primary = Color(0xFF6750A4);
  static const Color secondary = Color(0xFF625B71);
  static const Color tertiary = Color(0xFF7D5260);

  static const Color background = Color(0xFFFEF7FF);
  static const Color surface = Color(0xFFFEF7FF);

  static const Color error = Color(0xFFB3261E);
}
