import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:counsellor_anna/features/counsellor/data/models/counsellor_model.dart';

part 'appointment_model.freezed.dart';
part 'appointment_model.g.dart';

@freezed
class AppointmentModel with _$AppointmentModel {
  const factory AppointmentModel({
    required String id,
    @JsonKey(name: 'counsellor_id') required String counsellorId,
    @JsonKey(name: 'counsellee_id') required String counselleeId,
    @JsonKey(name: 'appointment_date') required DateTime appointmentDate,
    @JsonKey(name: 'appointment_time') required String appointmentTime,
    @Default('pending') String status,
    String? notes,
    @JsonKey(name: 'counsellor_notes') String? counsellorNotes,
    CounsellorModel? counsellor,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  }) = _AppointmentModel;

  factory AppointmentModel.fromJson(Map<String, dynamic> json) =>
      _$AppointmentModelFromJson(json);
}
