import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:counsellor_anna/features/counsellor/presentation/counsellor_dashboard_screen.dart';
import 'package:counsellor_anna/features/counsellor/presentation/counsellor_appointments_screen.dart';
import 'package:counsellor_anna/features/counsellor/presentation/counsellor_tab_screens.dart';

final selectedCounsellorTabProvider = StateProvider<int>((ref) => 0);

class CounsellorHomeScreen extends ConsumerWidget {
  const CounsellorHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(selectedCounsellorTabProvider);

    final List<Widget> screens = [
      const CounsellorDashboardScreen(),
      const CounsellorAppointmentsScreen(),
      const CounsellorMessagesScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: selectedIndex, children: screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          ref.read(selectedCounsellorTabProvider.notifier).state = index;
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month),
            label: 'Appointments',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline),
            selectedIcon: Icon(Icons.chat_bubble),
            label: 'Messages',
          ),
        ],
      ),
    );
  }
}
