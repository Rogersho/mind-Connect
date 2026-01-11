import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:counsellor_anna/core/constants.dart';
import 'package:counsellor_anna/features/auth/presentation/auth_state_provider.dart';
import 'package:counsellor_anna/features/appointments/data/repositories/appointments_repository.dart';
import 'package:counsellor_anna/features/appointments/data/models/appointment_model.dart';

class CounsellorAppointmentsScreen extends ConsumerStatefulWidget {
  const CounsellorAppointmentsScreen({super.key});

  @override
  ConsumerState<CounsellorAppointmentsScreen> createState() =>
      _CounsellorAppointmentsScreenState();
}

class _CounsellorAppointmentsScreenState
    extends ConsumerState<CounsellorAppointmentsScreen> {
  String _selectedFilter = 'all';

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authStateNotifierProvider).value;
    if (user == null) {
      return const Scaffold(body: Center(child: Text('Please log in')));
    }

    final appointmentsAsync = ref.watch(
      counsellorAppointmentsProvider(user.id),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Appointments'),
        actions: [
          PopupMenuButton<String>(
            initialValue: _selectedFilter,
            onSelected: (value) => setState(() => _selectedFilter = value),
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'all', child: Text('All')),
              const PopupMenuItem(value: 'pending', child: Text('Pending')),
              const PopupMenuItem(value: 'confirmed', child: Text('Confirmed')),
              const PopupMenuItem(value: 'completed', child: Text('Completed')),
              const PopupMenuItem(value: 'cancelled', child: Text('Cancelled')),
            ],
          ),
        ],
      ),
      body: appointmentsAsync.when(
        data: (appointments) {
          final filteredAppointments = _selectedFilter == 'all'
              ? appointments
              : appointments.where((a) => a.status == _selectedFilter).toList();

          if (filteredAppointments.isEmpty) {
            return const Center(child: Text('No appointments found'));
          }

          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(counsellorAppointmentsProvider(user.id));
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredAppointments.length,
              itemBuilder: (context, index) {
                final appointment = filteredAppointments[index];
                return _AppointmentCard(appointment: appointment);
              },
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }
}

class _AppointmentCard extends ConsumerWidget {
  final AppointmentModel appointment;

  const _AppointmentCard({required this.appointment});

  Color _getStatusColor(String status) {
    switch (status) {
      case 'pending':
        return Colors.orange;
      case 'confirmed':
        return Colors.blue;
      case 'completed':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ExpansionTile(
        leading: CircleAvatar(
          backgroundColor: _getStatusColor(appointment.status).withOpacity(0.2),
          child: Icon(
            _getStatusIcon(appointment.status),
            color: _getStatusColor(appointment.status),
          ),
        ),
        title: Text(
          '${appointment.appointmentDate} at ${appointment.appointmentTime}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text('Status: ${appointment.status.toUpperCase()}'),
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (appointment.notes != null) ...[
                  const Text(
                    'Client Notes:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(appointment.notes!),
                  const SizedBox(height: 12),
                ],
                if (appointment.counsellorNotes != null) ...[
                  const Text(
                    'Session Notes:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(appointment.counsellorNotes!),
                  const SizedBox(height: 12),
                ],
                if (appointment.status == 'pending') ...[
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _confirmAppointment(context, ref),
                          icon: const Icon(Icons.check),
                          label: const Text('Accept'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _cancelAppointment(context, ref),
                          icon: const Icon(Icons.close),
                          label: const Text('Decline'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.red,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
                if (appointment.status == 'confirmed') ...[
                  ElevatedButton.icon(
                    onPressed: () => _addSessionNotes(context, ref),
                    icon: const Icon(Icons.note_add),
                    label: const Text('Add Session Notes'),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: () => _markCompleted(context, ref),
                    icon: const Icon(Icons.check_circle),
                    label: const Text('Mark as Completed'),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'pending':
        return Icons.schedule;
      case 'confirmed':
        return Icons.event_available;
      case 'completed':
        return Icons.check_circle;
      case 'cancelled':
        return Icons.cancel;
      default:
        return Icons.event;
    }
  }

  Future<void> _confirmAppointment(BuildContext context, WidgetRef ref) async {
    try {
      await ref
          .read(appointmentsRepositoryProvider)
          .updateAppointmentStatus(appointment.id, 'confirmed');
      ref.invalidate(counsellorAppointmentsProvider);
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Appointment confirmed')));
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  Future<void> _cancelAppointment(BuildContext context, WidgetRef ref) async {
    try {
      await ref
          .read(appointmentsRepositoryProvider)
          .updateAppointmentStatus(appointment.id, 'cancelled');
      ref.invalidate(counsellorAppointmentsProvider);
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Appointment cancelled')));
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  Future<void> _markCompleted(BuildContext context, WidgetRef ref) async {
    try {
      await ref
          .read(appointmentsRepositoryProvider)
          .updateAppointmentStatus(appointment.id, 'completed');
      ref.invalidate(counsellorAppointmentsProvider);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Appointment marked as completed')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  Future<void> _addSessionNotes(BuildContext context, WidgetRef ref) async {
    final notesController = TextEditingController(
      text: appointment.counsellorNotes ?? '',
    );

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Session Notes'),
        content: TextField(
          controller: notesController,
          maxLines: 5,
          decoration: const InputDecoration(
            hintText: 'Enter session notes...',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              try {
                await ref
                    .read(appointmentsRepositoryProvider)
                    .updateAppointmentNotes(
                      appointment.id,
                      notesController.text,
                    );
                ref.invalidate(counsellorAppointmentsProvider);
                if (context.mounted) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(const SnackBar(content: Text('Notes saved')));
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('Error: $e')));
                }
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
