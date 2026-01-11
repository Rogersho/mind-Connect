// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'counsellor_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CounsellorModelImpl _$$CounsellorModelImplFromJson(
  Map<String, dynamic> json,
) => _$CounsellorModelImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  email: json['email'] as String,
  specialization: json['specialization'] as String?,
  qualifications: json['qualifications'] as String?,
  languages:
      (json['languages'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  bio: json['bio'] as String?,
  profilePhotoUrl: json['profile_photo_url'] as String?,
  availability: json['availability'] ?? const {},
  rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$$CounsellorModelImplToJson(
  _$CounsellorModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'email': instance.email,
  'specialization': instance.specialization,
  'qualifications': instance.qualifications,
  'languages': instance.languages,
  'bio': instance.bio,
  'profile_photo_url': instance.profilePhotoUrl,
  'availability': instance.availability,
  'rating': instance.rating,
  'created_at': instance.createdAt?.toIso8601String(),
};
