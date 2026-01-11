import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';

part 'counsellor_model.freezed.dart';
part 'counsellor_model.g.dart';

@freezed
class CounsellorModel with _$CounsellorModel {
  const factory CounsellorModel({
    required String id,
    required String name,
    required String email,
    String? specialization,
    String? qualifications,
    @Default([]) List<String> languages,
    String? bio,
    @JsonKey(name: 'profile_photo_url') String? profilePhotoUrl,
    @Default({}) dynamic availability,
    @Default(0.0) double rating,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  }) = _CounsellorModel;

  factory CounsellorModel.fromJson(Map<String, dynamic> json) =>
      _$CounsellorModelFromJson(json);
}
