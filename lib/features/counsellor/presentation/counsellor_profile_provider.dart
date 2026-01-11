import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:counsellor_anna/features/auth/presentation/auth_state_provider.dart';
import 'package:counsellor_anna/features/counsellor/data/models/counsellor_model.dart';
import 'package:counsellor_anna/features/counsellor/data/repositories/counsellor_repository.dart';

part 'counsellor_profile_provider.g.dart';

@riverpod
Future<CounsellorModel?> currentCounsellorProfile(
  CurrentCounsellorProfileRef ref,
) async {
  final user = ref.watch(authStateNotifierProvider).value;
  if (user == null) return null;

  final repository = ref.watch(counsellorRepositoryProvider);
  return await repository.getCounsellorById(user.id);
}
