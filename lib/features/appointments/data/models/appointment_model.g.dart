// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appointment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AppointmentModelImpl _$$AppointmentModelImplFromJson(
  Map<String, dynamic> json,
) => _$AppointmentModelImpl(
  id: json['id'] as String,
  counsellorId: json['counsellor_id'] as String,
  counselleeId: json['counsellee_id'] as String,
  appointmentDate: DateTime.parse(json['appointment_date'] as String),
  appointmentTime: json['appointment_time'] as String,
  status: json['status'] as String? ?? 'pending',
  notes: json['notes'] as String?,
  counsellorNotes: json['counsellor_notes'] as String?,
  counsellor: json['counsellor'] == null
      ? null
      : CounsellorModel.fromJson(json['counsellor'] as Map<String, dynamic>),
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$$AppointmentModelImplToJson(
  _$AppointmentModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'counsellor_id': instance.counsellorId,
  'counsellee_id': instance.counselleeId,
  'appointment_date': instance.appointmentDate.toIso8601String(),
  'appointment_time': instance.appointmentTime,
  'status': instance.status,
  'notes': instance.notes,
  'counsellor_notes': instance.counsellorNotes,
  'counsellor': instance.counsellor,
  'created_at': instance.createdAt?.toIso8601String(),
};
