import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:counsellor_anna/core/supabase_config.dart';
import 'package:counsellor_anna/features/appointments/data/models/appointment_model.dart';

part 'appointments_repository.g.dart';

class AppointmentsRepository {
  final SupabaseClient _client;

  AppointmentsRepository(this._client);

  Future<List<AppointmentModel>> getCounsellorAppointments(
    String counsellorId,
  ) async {
    final response = await _client
        .from('appointments')
        .select()
        .eq('counsellor_id', counsellorId)
        .order('appointment_date', ascending: true);

    return (response as List)
        .map((json) => AppointmentModel.fromJson(json))
        .toList();
  }

  Future<List<AppointmentModel>> getCounselleeAppointments(
    String counselleeId,
  ) async {
    final response = await _client
        .from('appointments')
        .select('*, counsellor:counsellors(*)')
        .eq('counsellee_id', counselleeId)
        .order('appointment_date', ascending: true);

    return (response as List)
        .map((json) => AppointmentModel.fromJson(json))
        .toList();
  }

  Future<void> updateAppointmentStatus(
    String appointmentId,
    String status,
  ) async {
    await _client
        .from('appointments')
        .update({'status': status})
        .eq('id', appointmentId);
  }

  Future<void> updateAppointmentNotes(
    String appointmentId,
    String notes,
  ) async {
    await _client
        .from('appointments')
        .update({'counsellor_notes': notes})
        .eq('id', appointmentId);
  }

  Future<void> rescheduleAppointment({
    required String appointmentId,
    required DateTime newDate,
    required String newTime,
  }) async {
    await _client
        .from('appointments')
        .update({
          'appointment_date': newDate.toIso8601String().split('T')[0],
          'appointment_time': newTime,
          'status': 'rescheduled',
        })
        .eq('id', appointmentId);
  }

  Future<void> deleteAppointment(String appointmentId) async {
    await _client.from('appointments').delete().eq('id', appointmentId);
  }
}

@riverpod
AppointmentsRepository appointmentsRepository(AppointmentsRepositoryRef ref) {
  return AppointmentsRepository(SupabaseConfig.client);
}

@riverpod
Future<List<AppointmentModel>> counsellorAppointments(
  CounsellorAppointmentsRef ref,
  String counsellorId,
) async {
  return ref
      .watch(appointmentsRepositoryProvider)
      .getCounsellorAppointments(counsellorId);
}

@riverpod
Future<List<AppointmentModel>> counselleeAppointments(
  CounselleeAppointmentsRef ref,
  String counselleeId,
) async {
  return ref
      .watch(appointmentsRepositoryProvider)
      .getCounselleeAppointments(counselleeId);
}
