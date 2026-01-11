import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:counsellor_anna/core/constants.dart';
import 'package:counsellor_anna/features/counsellor/data/models/counsellor_model.dart';
import 'package:counsellor_anna/features/counsellor/data/repositories/counsellor_repository.dart';
import 'package:counsellor_anna/features/auth/presentation/auth_state_provider.dart';
import 'package:counsellor_anna/core/supabase_config.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class CounsellorDetailsScreen extends ConsumerStatefulWidget {
  final String counsellorId;
  const CounsellorDetailsScreen({super.key, required this.counsellorId});

  @override
  ConsumerState<CounsellorDetailsScreen> createState() =>
      _CounsellorDetailsScreenState();
}

class _CounsellorDetailsScreenState
    extends ConsumerState<CounsellorDetailsScreen> {
  DateTime? _selectedDate;
  String? _selectedTime;
  bool _isBooking = false;

  @override
  Widget build(BuildContext context) {
    final counsellorAsync = ref.watch(
      counsellorByIdProvider(widget.counsellorId),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Counsellor Profile'),
        actions: [
          counsellorAsync.maybeWhen(
            data: (counsellor) => IconButton(
              icon: const Icon(Icons.chat_bubble_outline),
              onPressed: () {
                context.push(
                  '/chat/${counsellor.id}?name=${Uri.encodeComponent(counsellor.name)}',
                );
              },
              tooltip: 'Message',
            ),
            orElse: () => const SizedBox.shrink(),
          ),
        ],
      ),
      body: counsellorAsync.when(
        data: (counsellor) => SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(counsellor),
              _buildBio(counsellor),
              _buildAvailability(counsellor),
              const SizedBox(height: 100), // Padding for bottom button
            ],
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
      bottomSheet: counsellorAsync.maybeWhen(
        data: (counsellor) {
          if (_selectedDate == null || _selectedTime == null)
            return const SizedBox.shrink();
          return Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  offset: Offset(0, -5),
                ),
              ],
            ),
            child: ElevatedButton(
              onPressed: _isBooking ? null : () => _bookAppointment(counsellor),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: _isBooking
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : Text(
                      'Book for ${DateFormat('MMM d').format(_selectedDate!)} at $_selectedTime',
                    ),
            ),
          );
        },
        orElse: () => const SizedBox.shrink(),
      ),
    );
  }

  Widget _buildHeader(CounsellorModel counsellor) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          CircleAvatar(
            radius: 50,
            backgroundImage: counsellor.profilePhotoUrl != null
                ? CachedNetworkImageProvider(counsellor.profilePhotoUrl!)
                : null,
            child: counsellor.profilePhotoUrl == null
                ? const Icon(Icons.person, size: 50)
                : null,
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  counsellor.name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  counsellor.specialization ?? 'Professional Counsellor',
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
                const SizedBox(height: 8),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 20),
                        const SizedBox(width: 4),
                        Text(
                          counsellor.rating.toStringAsFixed(1),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    OutlinedButton.icon(
                      onPressed: () {
                        context.push(
                          '/chat/${counsellor.id}?name=${Uri.encodeComponent(counsellor.name)}',
                        );
                      },
                      icon: const Icon(Icons.chat_bubble_outline, size: 18),
                      label: const Text('Message'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBio(CounsellorModel counsellor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'About',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            counsellor.bio ?? 'No bio provided.',
            style: const TextStyle(fontSize: 15, height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildAvailability(CounsellorModel counsellor) {
    final availability = counsellor.availability;

    List<dynamic> slotsList = [];
    if (availability is List) {
      slotsList = availability;
    } else if (availability is Map && availability.isNotEmpty) {
      // Legacy data is usually not shown anymore in this screen since it's strictly date-based now.
      // But we can just show an empty state if it's not a list.
    }

    if (slotsList.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(24),
        child: Text('No availability slots set yet.'),
      );
    }

    final slots = slotsList
        .whereType<Map>()
        .map((s) => Map<String, dynamic>.from(s))
        .toList();

    // Group slots by date
    final Map<String, List<Map<String, dynamic>>> groupedSlots = {};
    for (var slot in slots) {
      final date = slot['date'];
      if (date != null) {
        groupedSlots.putIfAbsent(date, () => []).add(slot);
      }
    }

    final sortedDates = groupedSlots.keys.toList()..sort();

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Select a Slot',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          if (sortedDates.isEmpty)
            const Text(
              'No future slots available.',
              style: TextStyle(color: Colors.grey),
            ),
          ...sortedDates.map((dateStr) {
            final date = DateTime.parse(dateStr);
            final daySlots = groupedSlots[dateStr]!;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text(
                    DateFormat('EEEE, MMM d').format(date),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ),
                Wrap(
                  spacing: 8,
                  children: daySlots.map((slot) {
                    final time = '${slot['start']} - ${slot['end']}';
                    final isSelected =
                        _selectedDate == date && _selectedTime == time;

                    return ChoiceChip(
                      label: Text(time),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          if (selected) {
                            _selectedDate = date;
                            _selectedTime = time;
                          } else {
                            _selectedDate = null;
                            _selectedTime = null;
                          }
                        });
                      },
                      selectedColor: AppColors.primary.withOpacity(0.2),
                      checkmarkColor: AppColors.primary,
                    );
                  }).toList(),
                ),
                const Divider(),
              ],
            );
          }),
        ],
      ),
    );
  }

  Future<void> _bookAppointment(CounsellorModel counsellor) async {
    final user = ref.read(authStateNotifierProvider).value;
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please log in to book an appointment')),
      );
      return;
    }

    setState(() => _isBooking = true);

    try {
      await SupabaseConfig.client.from('appointments').insert({
        'counsellor_id': counsellor.id,
        'counsellee_id': user.id,
        'appointment_date': DateFormat('yyyy-MM-dd').format(_selectedDate!),
        'appointment_time': _selectedTime,
        'status': 'pending',
      });

      if (mounted) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Success!'),
            content: const Text('Your appointment request has been sent.'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context); // Close dialog
                  Navigator.pop(context); // Go back from details
                },
                child: const Text('OK'),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Booking failed: $e')));
      }
    } finally {
      if (mounted) setState(() => _isBooking = false);
    }
  }
}

final counsellorByIdProvider = FutureProvider.family<CounsellorModel, String>((
  ref,
  id,
) async {
  final repository = ref.watch(counsellorRepositoryProvider);
  return await repository.getCounsellorById(id);
});
