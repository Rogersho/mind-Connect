// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resource_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ResourceModelImpl _$$ResourceModelImplFromJson(Map<String, dynamic> json) =>
    _$ResourceModelImpl(
      id: json['id'] as String,
      counsellorId: json['counsellorId'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      fileUrl: json['fileUrl'] as String,
      fileType: json['fileType'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$ResourceModelImplToJson(_$ResourceModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'counsellorId': instance.counsellorId,
      'title': instance.title,
      'description': instance.description,
      'fileUrl': instance.fileUrl,
      'fileType': instance.fileType,
      'createdAt': instance.createdAt?.toIso8601String(),
    };
