import 'package:freezed_annotation/freezed_annotation.dart';

part 'resource_model.freezed.dart';
part 'resource_model.g.dart';

@freezed
class ResourceModel with _$ResourceModel {
  const factory ResourceModel({
    required String id,
    required String counsellorId,
    required String title,
    String? description,
    required String fileUrl,
    String? fileType,
    DateTime? createdAt,
  }) = _ResourceModel;

  factory ResourceModel.fromJson(Map<String, dynamic> json) =>
      _$ResourceModelFromJson(json);
}
