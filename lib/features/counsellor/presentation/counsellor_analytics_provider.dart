import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:counsellor_anna/features/auth/presentation/auth_state_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:counsellor_anna/core/supabase_config.dart';

part 'counsellor_analytics_provider.g.dart';

class CounsellorStats {
  final int totalSessions;
  final int upcomingSessions;
  final int completedSessions;
  final double averageRating;
  final int totalReviews;

  CounsellorStats({
    required this.totalSessions,
    required this.upcomingSessions,
    required this.completedSessions,
    required this.averageRating,
    required this.totalReviews,
  });
}

@riverpod
Future<CounsellorStats> counsellorStats(CounsellorStatsRef ref) async {
  final user = ref.watch(authStateNotifierProvider).value;
  if (user == null) {
    return CounsellorStats(
      totalSessions: 0,
      upcomingSessions: 0,
      completedSessions: 0,
      averageRating: 0.0,
      totalReviews: 0,
    );
  }

  final client = SupabaseConfig.client;

  // Get all sessions for this counsellor
  final appointmentsResponse = await client
      .from('appointments')
      .select('status')
      .eq('counsellor_id', user.id);

  final appointments = appointmentsResponse as List;
  final total = appointments.length;
  final upcoming = appointments
      .where((a) => a['status'] == 'pending' || a['status'] == 'confirmed')
      .length;
  final completed = appointments
      .where((a) => a['status'] == 'completed')
      .length;

  // Get rating and reviews
  final reviewsResponse = await client
      .from('reviews')
      .select('rating')
      .eq('counsellor_id', user.id);

  final reviews = reviewsResponse as List;
  final totalReviews = reviews.length;
  final averageRating = totalReviews > 0
      ? reviews
                .map((r) => (r['rating'] as num).toDouble())
                .reduce((a, b) => a + b) /
            totalReviews
      : 0.0;

  return CounsellorStats(
    totalSessions: total,
    upcomingSessions: upcoming,
    completedSessions: completed,
    averageRating: averageRating,
    totalReviews: totalReviews,
  );
}
