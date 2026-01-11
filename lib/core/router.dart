import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:counsellor_anna/features/onboarding/presentation/onboarding_screen.dart';
import 'package:counsellor_anna/features/auth/presentation/login_screen.dart';
import 'package:counsellor_anna/features/auth/presentation/counsellor_registration_screen.dart';
import 'package:counsellor_anna/features/counsellor/presentation/counsellor_home_screen.dart';
import 'package:counsellor_anna/features/counsellor/presentation/counsellor_profile_screen.dart';
import 'package:counsellor_anna/features/onboarding/presentation/onboarding_provider.dart';
import 'package:counsellor_anna/features/auth/presentation/auth_state_provider.dart';
import 'package:counsellor_anna/features/counsellee/presentation/home_screen.dart';
import 'package:counsellor_anna/features/counsellee/presentation/counsellor_details_screen.dart';
import 'package:counsellor_anna/features/chat/presentation/chat_screen.dart';
import 'package:counsellor_anna/features/auth/presentation/counsellee_registration_screen.dart';

part 'router.g.dart';

@riverpod
GoRouter router(RouterRef ref) {
  final isOnboardingComplete = ref.watch(onboardingNotifierProvider);
  final authState = ref.watch(authStateNotifierProvider);

  return GoRouter(
    initialLocation: '/',
    routes: [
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
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/register-counsellor',
        builder: (context, state) => const CounsellorRegistrationScreen(),
      ),
      GoRoute(
        path: '/register-counsellee',
        builder: (context, state) => const CounselleeRegistrationScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const CounselleeHomeScreen(),
      ),
      GoRoute(
        path: '/counsellor-home',
        builder: (context, state) => const CounsellorHomeScreen(),
      ),
      GoRoute(
        path: '/counsellor/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return CounsellorDetailsScreen(counsellorId: id);
        },
      ),
      GoRoute(
        path: '/chat/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          final name = state.uri.queryParameters['name'] ?? 'Chat';
          return ChatScreen(otherUserId: id, otherUserName: name);
        },
      ),
      GoRoute(
        path: '/counsellor-profile',
        builder: (context, state) => const CounsellorProfileScreen(),
      ),
    ],
    redirect: (context, state) {
      final onboardingPath = '/onboarding';
      final loginPath = '/login';
      final registerCounsellorPath = '/register-counsellor';
      final counselleeHomePath = '/home';
      final counsellorHomePath = '/counsellor-home';

      final isGoingToOnboarding = state.matchedLocation == onboardingPath;
      final isGoingToLogin = state.matchedLocation == loginPath;
      final isGoingToRegister = state.matchedLocation == registerCounsellorPath;

      // 1. Force Onboarding if not complete
      if (!isOnboardingComplete && !isGoingToOnboarding) {
        return onboardingPath;
      }

      // 2. Prevent Onboarding if complete
      if (isOnboardingComplete && isGoingToOnboarding) {
        return loginPath;
      }

      // 3. Handle Authenticated users
      final user = authState.value;
      if (user != null) {
        if (isGoingToLogin ||
            isGoingToOnboarding ||
            isGoingToRegister ||
            state.matchedLocation == '/') {
          final role = user.userMetadata?['role'];
          if (role == 'counsellor') {
            return counsellorHomePath;
          } else {
            return counselleeHomePath;
          }
        }
      }

      return null;
    },
  );
}
