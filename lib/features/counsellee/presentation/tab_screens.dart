import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:counsellor_anna/features/counsellee/presentation/home_providers.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import 'package:counsellor_anna/features/appointments/data/repositories/appointments_repository.dart';
import 'package:counsellor_anna/features/appointments/data/models/appointment_model.dart';
import 'package:counsellor_anna/features/counsellor/data/models/counsellor_model.dart';
import 'package:counsellor_anna/features/auth/presentation/auth_state_provider.dart';
import 'package:counsellor_anna/features/chat/data/repositories/chat_repository.dart';
import 'package:counsellor_anna/core/supabase_config.dart';
import 'package:intl/intl.dart';

class ExploreScreen extends ConsumerWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searchQuery = ref.watch(searchQueryProvider);
    final counsellorsAsync = ref.watch(
      searchableCounsellorsProvider(query: searchQuery),
    );

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              onChanged: (value) {
                ref.read(searchQueryProvider.notifier).state = value;
              },
              decoration: InputDecoration(
                hintText: 'Search specializations or names...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          ref.read(searchQueryProvider.notifier).state = '';
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: counsellorsAsync.when(
                data: (counsellors) {
                  if (counsellors.isEmpty) {
                    return const Center(
                      child: Text('No counsellors found matching your search.'),
                    );
                  }
                  return ListView.builder(
                    itemCount: counsellors.length,
                    itemBuilder: (context, index) {
                      final counsellor = counsellors[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundImage: counsellor.profilePhotoUrl != null
                                ? CachedNetworkImageProvider(
                                    counsellor.profilePhotoUrl!,
                                  )
                                : null,
                            child: counsellor.profilePhotoUrl == null
                                ? const Icon(Icons.person)
                                : null,
                          ),
                          title: Text(counsellor.name),
                          subtitle: Text(
                            counsellor.specialization ?? 'Counsellor',
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.chat_bubble_outline),
                                onPressed: () {
                                  context.push(
                                    '/chat/${counsellor.id}?name=${Uri.encodeComponent(counsellor.name)}',
                                  );
                                },
                              ),
                              const Icon(Icons.chevron_right),
                            ],
                          ),
                          onTap: () {
                            context.push('/counsellor/${counsellor.id}');
                          },
                        ),
                      );
                    },
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text('Error: $e')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SessionsScreen extends ConsumerWidget {
  const SessionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.read(authStateNotifierProvider).value;
    if (user == null) {
      return const Center(child: Text('Please log in to view sessions.'));
    }

    final appointmentsAsync = ref.watch(
      counselleeAppointmentsProvider(user.id),
    );

    return Scaffold(
      body: appointmentsAsync.when(
        data: (appointments) {
          if (appointments.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.calendar_month_outlined,
                    size: 64,
                    color: Colors.grey,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'No sessions booked yet',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () =>
                        ref.read(selectedTabProvider.notifier).state = 1,
                    child: const Text('Book a Session'),
                  ),
                ],
              ),
            );
          }

          final now = DateTime.now();
          final today = DateTime(now.year, now.month, now.day);

          final upcoming = appointments
              .where((a) => !a.appointmentDate.isBefore(today))
              .toList();
          final past = appointments
              .where((a) => a.appointmentDate.isBefore(today))
              .toList();

          return DefaultTabController(
            length: 2,
            child: Column(
              children: [
                const TabBar(
                  tabs: [
                    Tab(text: 'Upcoming'),
                    Tab(text: 'Past'),
                  ],
                ),
                Expanded(
                  child: TabBarView(
                    children: [
                      _buildAppointmentList(
                        context,
                        ref,
                        upcoming,
                        isPast: false,
                      ),
                      _buildAppointmentList(context, ref, past, isPast: true),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }

  Widget _buildAppointmentList(
    BuildContext context,
    WidgetRef ref,
    List<AppointmentModel> appointments, {
    required bool isPast,
  }) {
    if (appointments.isEmpty) {
      return Center(
        child: Text(isPast ? 'No past sessions' : 'No upcoming sessions'),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: appointments.length,
      itemBuilder: (context, index) {
        final appointment = appointments[index];
        final counsellor =
            appointment.counsellor; // Populated via join in repository

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: CircleAvatar(
              backgroundImage: counsellor?.profilePhotoUrl != null
                  ? CachedNetworkImageProvider(counsellor!.profilePhotoUrl!)
                  : null,
              child: counsellor?.profilePhotoUrl == null
                  ? const Icon(Icons.person)
                  : null,
            ),
            title: Text(counsellor?.name ?? 'Counsellor'),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  DateFormat('EEEE, MMM d').format(appointment.appointmentDate),
                ),
                Text(appointment.appointmentTime),
              ],
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildStatusChip(appointment.status),
                PopupMenuButton<String>(
                  onSelected: (value) async {
                    final repository = ref.read(appointmentsRepositoryProvider);
                    if (value == 'cancel') {
                      await repository.updateAppointmentStatus(
                        appointment.id,
                        'cancelled',
                      );
                      ref.invalidate(counselleeAppointmentsProvider);
                    } else if (value == 'delete') {
                      await repository.deleteAppointment(appointment.id);
                      ref.invalidate(counselleeAppointmentsProvider);
                    } else if (value == 'reschedule') {
                      if (counsellor != null) {
                        _showRescheduleDialog(
                          context,
                          ref,
                          appointment,
                          counsellor,
                        );
                      }
                    } else if (value == 'chat' && counsellor != null) {
                      context.push(
                        '/chat/${counsellor.id}?name=${Uri.encodeComponent(counsellor.name)}',
                      );
                    } else if (value == 'view_notes') {
                      if (appointment.counsellorNotes != null) {
                        _showNotesDialog(context, appointment.counsellorNotes!);
                      }
                    }
                  },
                  itemBuilder: (context) => [
                    if (appointment.status == 'pending')
                      const PopupMenuItem(
                        value: 'reschedule',
                        child: Text('Edit Time'),
                      ),
                    if (appointment.status == 'pending')
                      const PopupMenuItem(
                        value: 'cancel',
                        child: Text('Cancel Appointment'),
                      ),
                    if (appointment.counsellorNotes != null &&
                        appointment.counsellorNotes!.isNotEmpty)
                      const PopupMenuItem(
                        value: 'view_notes',
                        child: Text('View Counsellor Notes'),
                      ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Text('Delete Record'),
                    ),
                    const PopupMenuItem(
                      value: 'chat',
                      child: Text('Chat with Counsellor'),
                    ),
                  ],
                ),
              ],
            ),
            onTap: () {
              if (appointment.counsellorNotes != null &&
                  appointment.counsellorNotes!.isNotEmpty) {
                _showNotesDialog(context, appointment.counsellorNotes!);
              } else if (counsellor != null) {
                context.push(
                  '/chat/${counsellor.id}?name=${Uri.encodeComponent(counsellor.name)}',
                );
              }
            },
          ),
        );
      },
    );
  }

  void _showNotesDialog(BuildContext context, String notes) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Counsellor Notes'),
        content: SingleChildScrollView(
          child: Text(notes, style: const TextStyle(height: 1.5)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showRescheduleDialog(
    BuildContext context,
    WidgetRef ref,
    AppointmentModel appointment,
    CounsellorModel counsellor,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        final availability = counsellor.availability;
        List<Map<String, dynamic>> slots = [];
        if (availability is List) {
          slots = availability
              .map((e) => Map<String, dynamic>.from(e))
              .toList();
        }

        return AlertDialog(
          title: const Text('Reschedule'),
          content: SizedBox(
            width: double.maxFinite,
            child: slots.isEmpty
                ? const Text('No other slots available.')
                : ListView.builder(
                    shrinkWrap: true,
                    itemCount: slots.length,
                    itemBuilder: (context, index) {
                      final slot = slots[index];
                      final dateStr = slot['date'];
                      final timeStr = '${slot['start']} - ${slot['end']}';
                      final date = DateTime.parse(dateStr);

                      return ListTile(
                        title: Text(DateFormat('EEEE, MMM d').format(date)),
                        subtitle: Text(timeStr),
                        onTap: () async {
                          await ref
                              .read(appointmentsRepositoryProvider)
                              .rescheduleAppointment(
                                appointmentId: appointment.id,
                                newDate: date,
                                newTime: timeStr,
                              );
                          ref.invalidate(counselleeAppointmentsProvider);
                          if (context.mounted) Navigator.pop(context);
                        },
                      );
                    },
                  ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildStatusChip(String status) {
    Color color = Colors.grey;
    if (status == 'confirmed') color = Colors.green;
    if (status == 'pending') color = Colors.orange;
    if (status == 'cancelled') color = Colors.red;

    return Chip(
      label: Text(
        status.toUpperCase(),
        style: const TextStyle(fontSize: 10, color: Colors.white),
      ),
      backgroundColor: color,
      padding: EdgeInsets.zero,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }
}

class ChatListScreen extends ConsumerWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final conversationsAsync = ref.watch(counselleeConversationsStreamProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Messages')),
      body: conversationsAsync.when(
        data: (conversations) {
          if (conversations.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.chat_bubble_outline,
                    size: 64,
                    color: Colors.grey,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Your conversations will appear here',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () =>
                        ref.read(selectedTabProvider.notifier).state = 1,
                    child: const Text('Find a Counsellor'),
                  ),
                ],
              ),
            );
          }

          // Clean up duplicates (messages return as a list, group by other participant)
          final Map<String, Map<String, dynamic>> uniqueChats = {};
          final myId = SupabaseConfig.client.auth.currentUser!.id;

          for (var msg in conversations) {
            final otherId = msg['sender_id'] == myId
                ? msg['receiver_id']
                : msg['sender_id'];
            if (!uniqueChats.containsKey(otherId)) {
              uniqueChats[otherId] = msg;
            }
          }

          final chatList = uniqueChats.values.toList();

          return ListView.builder(
            itemCount: chatList.length,
            itemBuilder: (context, index) {
              final chat = chatList[index];
              final counsellor = chat['counsellor'] as Map<String, dynamic>?;
              final otherId = chat['sender_id'] == myId
                  ? chat['receiver_id']
                  : chat['sender_id'];
              final name = counsellor?['name'] ?? 'Counsellor';
              final photo = counsellor?['profile_photo_url'];

              return ListTile(
                leading: CircleAvatar(
                  backgroundImage: photo != null
                      ? CachedNetworkImageProvider(photo)
                      : null,
                  child: photo == null ? const Icon(Icons.person) : null,
                ),
                title: Text(name),
                subtitle: Text(
                  chat['content'],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: Text(
                  DateFormat(
                    'MMM d',
                  ).format(DateTime.parse(chat['created_at'])),
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                onTap: () {
                  context.push(
                    '/chat/$otherId?name=${Uri.encodeComponent(name)}',
                  );
                },
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error loading chats: $e')),
      ),
    );
  }
}
