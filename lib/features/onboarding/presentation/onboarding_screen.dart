import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:counsellor_anna/core/constants.dart';
import 'package:counsellor_anna/features/onboarding/presentation/onboarding_provider.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _controller = PageController();
  bool isLastPage = false;

  final List<OnboardingData> _pages = [
    OnboardingData(
      title: "Welcome",
      description: "Connect with trusted counsellors anytime, anywhere.",
      image: Icons.health_and_safety_outlined,
    ),
    OnboardingData(
      title: "Browse Counsellors",
      description:
          "Find counsellors by specialization, language, and availability.",
      image: Icons.search_outlined,
    ),
    OnboardingData(
      title: "Book Sessions",
      description: "Easily book sessions and get reminders.",
      image: Icons.calendar_month_outlined,
    ),
    OnboardingData(
      title: "Chat & Resources",
      description: "Securely chat and access helpful resources.",
      image: Icons.chat_bubble_outline_outlined,
    ),
    OnboardingData(
      title: "Get Started",
      description: "Begin your journey toward better guidance.",
      image: Icons.rocket_launch_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.only(bottom: 80),
        child: PageView.builder(
          controller: _controller,
          onPageChanged: (index) {
            setState(() {
              isLastPage = index == _pages.length - 1;
            });
          },
          itemCount: _pages.length,
          itemBuilder: (context, index) {
            return OnboardingPage(data: _pages[index]);
          },
        ),
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        height: 80,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(
              onPressed: () => _controller.jumpToPage(_pages.length - 1),
              child: const Text("SKIP"),
            ),
            Center(
              child: SmoothPageIndicator(
                controller: _controller,
                count: _pages.length,
                effect: const WormEffect(
                  spacing: 16,
                  dotColor: Colors.black26,
                  activeDotColor: AppColors.primary,
                ),
                onDotClicked: (index) => _controller.animateToPage(
                  index,
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeIn,
                ),
              ),
            ),
            TextButton(
              onPressed: () async {
                if (isLastPage) {
                  // Mark onboarding as complete in state and SharedPreferences
                  await ref
                      .read(onboardingNotifierProvider.notifier)
                      .completeOnboarding();

                  if (mounted) {
                    context.pushReplacement('/login');
                  }
                } else {
                  _controller.nextPage(
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeInOut,
                  );
                }
              },
              child: Text(isLastPage ? "DONE" : "NEXT"),
            ),
          ],
        ),
      ),
    );
  }
}

class OnboardingData {
  final String title;
  final String description;
  final IconData image;

  OnboardingData({
    required this.title,
    required this.description,
    required this.image,
  });
}

class OnboardingPage extends StatelessWidget {
  final OnboardingData data;

  const OnboardingPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(data.image, size: 200, color: AppColors.primary),
        const SizedBox(height: 64),
        Text(
          data.title,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Text(
            data.description,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      ],
    );
  }
}
