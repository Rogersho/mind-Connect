import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:counsellor_anna/features/auth/data/repositories/auth_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'auth_state_provider.g.dart';

@riverpod
class AuthStateNotifier extends _$AuthStateNotifier {
  @override
  AsyncValue<User?> build() {
    final authRepository = ref.watch(authRepositoryProvider);

    // Listen to changes
    authRepository.authStateChanges.listen((data) {
      state = AsyncValue.data(data.session?.user);
    });

    return AsyncValue.data(authRepository.currentUser);
  }

  Future<void> login(String email, String password) async {
    state = const AsyncValue.loading();
    try {
      await ref
          .read(authRepositoryProvider)
          .signInWithEmailPassword(email: email, password: password);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> signUp({
    required String email,
    required String password,
    required String name,
    required bool isCounsellor,
    String? specialization,
    String? bio,
  }) async {
    state = const AsyncValue.loading();
    try {
      await ref
          .read(authRepositoryProvider)
          .signUpWithEmailPassword(
            email: email,
            password: password,
            name: name,
            isCounsellor: isCounsellor,
            specialization: specialization,
            bio: bio,
          );
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> logout() async {
    await ref.read(authRepositoryProvider).signOut();
  }
}

@riverpod
Future<String?> userRole(UserRoleRef ref) async {
  final user = ref.watch(authStateNotifierProvider).value;
  if (user == null) return null;

  return user.userMetadata?['role'] as String?;
}
