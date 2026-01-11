import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';

part 'counsellee_model.freezed.dart';
part 'counsellee_model.g.dart';

@freezed
class CounselleeModel with _$CounselleeModel {
  const factory CounselleeModel({
    required String id,
    required String name,
    String? email,
    @JsonKey(name: 'profile_photo_url') String? profilePhotoUrl,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  }) = _CounselleeModel;

  factory CounselleeModel.fromJson(Map<String, dynamic> json) =>
      _$CounselleeModelFromJson(json);
}
