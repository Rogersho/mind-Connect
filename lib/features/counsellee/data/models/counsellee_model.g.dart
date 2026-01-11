// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'counsellee_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CounselleeModelImpl _$$CounselleeModelImplFromJson(
  Map<String, dynamic> json,
) => _$CounselleeModelImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  email: json['email'] as String?,
  profilePhotoUrl: json['profile_photo_url'] as String?,
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$$CounselleeModelImplToJson(
  _$CounselleeModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'email': instance.email,
  'profile_photo_url': instance.profilePhotoUrl,
  'created_at': instance.createdAt?.toIso8601String(),
};
