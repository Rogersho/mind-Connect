import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:counsellor_anna/core/constants.dart';
import 'package:counsellor_anna/features/auth/presentation/auth_state_provider.dart';
import 'package:counsellor_anna/core/supabase_config.dart';
import 'package:intl/intl.dart';

class AvailabilitySlot {
  DateTime date;
  TimeOfDay start;
  TimeOfDay end;

  AvailabilitySlot({
    required this.date,
    required this.start,
    required this.end,
  });

  Map<String, dynamic> toJson() => {
    'date': DateFormat('yyyy-MM-dd').format(date),
    'start':
        '${start.hour.toString().padLeft(2, '0')}:${start.minute.toString().padLeft(2, '0')}',
    'end':
        '${end.hour.toString().padLeft(2, '0')}:${end.minute.toString().padLeft(2, '0')}',
  };

  factory AvailabilitySlot.fromJson(Map<String, dynamic> json) {
    final startParts = (json['start'] as String).split(':');
    final endParts = (json['end'] as String).split(':');

    DateTime? date;
    if (json['date'] != null) {
      date = DateTime.parse(json['date'] as String);
    } else if (json['day'] != null) {
      // Migrate old day-based format: find the next occurrence of that day
      final dayStr = (json['day'] as String).toLowerCase();
      final weekdays = [
        'monday',
        'tuesday',
        'wednesday',
        'thursday',
        'friday',
        'saturday',
        'sunday',
      ];
      final targetWeekday = weekdays.indexOf(dayStr) + 1;

      if (targetWeekday > 0) {
        DateTime now = DateTime.now();
        int daysUntil = targetWeekday - now.weekday;
        if (daysUntil < 0) daysUntil += 7;
        date = now.add(Duration(days: daysUntil));
      }
    }

    // Fallback to today if no date or day was found
    date ??= DateTime.now();

    return AvailabilitySlot(
      date: date,
      start: TimeOfDay(
        hour: int.parse(startParts[0]),
        minute: int.parse(startParts[1]),
      ),
      end: TimeOfDay(
        hour: int.parse(endParts[0]),
        minute: int.parse(endParts[1]),
      ),
    );
  }

  @override
  String toString() => '${_formatTime(start)} - ${_formatTime(end)}';

  static String _formatTime(TimeOfDay time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  String get displayTitle => DateFormat('EEEE, MMM d, yyyy').format(date);
}

class AvailabilityScreen extends ConsumerStatefulWidget {
  const AvailabilityScreen({super.key});

  @override
  ConsumerState<AvailabilityScreen> createState() => _AvailabilityScreenState();
}

class _AvailabilityScreenState extends ConsumerState<AvailabilityScreen> {
  List<AvailabilitySlot> _slots = [];
  bool _isLoading = true;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _loadAvailability();
  }

  Future<void> _loadAvailability() async {
    final authState = ref.read(authStateNotifierProvider);
    final user = authState.value;

    if (user == null) {
      if (authState.isLoading) {
        Future.delayed(const Duration(milliseconds: 500), _loadAvailability);
        return;
      }
      setState(() => _isLoading = false);
      return;
    }

    try {
      final response = await SupabaseConfig.client
          .from('counsellors')
          .select('availability')
          .eq('id', user.id)
          .maybeSingle();

      if (response != null && response['availability'] != null) {
        final rawData = response['availability'];
        List<AvailabilitySlot> loadedSlots = [];

        if (rawData is List) {
          for (var item in rawData) {
            try {
              if (item is Map) {
                loadedSlots.add(
                  AvailabilitySlot.fromJson(Map<String, dynamic>.from(item)),
                );
              }
            } catch (e) {}
          }
        }

        final today = DateTime.now().copyWith(
          hour: 0,
          minute: 0,
          second: 0,
          millisecond: 0,
        );

        if (loadedSlots.isNotEmpty) {
          loadedSlots = loadedSlots
              .where((slot) => !slot.date.isBefore(today))
              .toList();
        }

        setState(() {
          _slots = loadedSlots;
          _isLoading = false;
        });
      } else {
        setState(() => _isLoading = false);
      }
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _saveAvailability() async {
    final user = ref.read(authStateNotifierProvider).value;
    if (user == null) return;

    setState(() => _isSaving = true);
    try {
      final jsonSlots = _slots.map((s) => s.toJson()).toList();

      await SupabaseConfig.client
          .from('counsellors')
          .update({'availability': jsonSlots})
          .eq('id', user.id);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Availability synced!'),
            duration: Duration(seconds: 1),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Sync failed: $e')));
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _showSlotDialog([
    AvailabilitySlot? existingSlot,
    int? index,
  ]) async {
    DateTime selectedDate = existingSlot?.date ?? DateTime.now();
    TimeOfDay startTime =
        existingSlot?.start ?? const TimeOfDay(hour: 9, minute: 0);
    TimeOfDay endTime =
        existingSlot?.end ?? const TimeOfDay(hour: 17, minute: 0);

    await showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(
            existingSlot == null ? 'Add Availability' : 'Edit Availability',
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: const Text('Date'),
                subtitle: Text(DateFormat('yyyy-MM-dd').format(selectedDate)),
                trailing: const Icon(Icons.calendar_today),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: selectedDate,
                    firstDate: DateTime.now(),
                    lastDate: DateTime.now().add(const Duration(days: 365)),
                  );
                  if (picked != null)
                    setDialogState(() => selectedDate = picked);
                },
              ),
              const SizedBox(height: 16),
              ListTile(
                title: const Text('Start Time'),
                subtitle: Text(startTime.format(context)),
                trailing: const Icon(Icons.access_time),
                onTap: () async {
                  final picked = await showTimePicker(
                    context: context,
                    initialTime: startTime,
                  );
                  if (picked != null) setDialogState(() => startTime = picked);
                },
              ),
              ListTile(
                title: const Text('End Time'),
                subtitle: Text(endTime.format(context)),
                trailing: const Icon(Icons.access_time),
                onTap: () async {
                  final picked = await showTimePicker(
                    context: context,
                    initialTime: endTime,
                  );
                  if (picked != null) setDialogState(() => endTime = picked);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: _isSaving
                  ? null
                  : () async {
                      final newSlot = AvailabilitySlot(
                        date: selectedDate,
                        start: startTime,
                        end: endTime,
                      );

                      setState(() {
                        if (existingSlot != null && index != null) {
                          _slots[index] = newSlot;
                        } else {
                          _slots.add(newSlot);
                        }
                        _slots.sort((a, b) {
                          int dateComp = a.date.compareTo(b.date);
                          if (dateComp != 0) return dateComp;
                          return a.start.hour.compareTo(b.start.hour);
                        });
                      });

                      Navigator.pop(context);
                      await _saveAvailability(); // Auto-save after adding/editing
                    },
              child: _isSaving
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Text('Confirm & Save'),
            ),
          ],
        ),
      ),
    );
  }

  void _deleteSlot(int index) async {
    setState(() {
      _slots.removeAt(index);
    });
    await _saveAvailability(); // Auto-save after deleting
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Set Availability'),
        actions: [
          if (_isSaving)
            const Padding(
              padding: EdgeInsets.only(right: 16.0),
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
        ],
      ),
      body: _slots.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.event_note, size: 64, color: Colors.grey),
                  const SizedBox(height: 16),
                  const Text(
                    'No dates set for availability',
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () => _showSlotDialog(),
                    child: const Text('Add Availability by Date'),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _slots.length,
              itemBuilder: (context, index) {
                final slot = _slots[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: AppColors.primary.withOpacity(0.1),
                      child: const Icon(Icons.calendar_today, size: 20),
                    ),
                    title: Text(
                      slot.displayTitle,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(slot.toString()),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => _showSlotDialog(slot, index),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteSlot(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showSlotDialog(),
        label: const Text('New Available Date'),
        icon: const Icon(Icons.add),
      ),
    );
  }
}
