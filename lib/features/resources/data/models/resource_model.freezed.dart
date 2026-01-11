// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'resource_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ResourceModel _$ResourceModelFromJson(Map<String, dynamic> json) {
  return _ResourceModel.fromJson(json);
}

/// @nodoc
mixin _$ResourceModel {
  String get id => throw _privateConstructorUsedError;
  String get counsellorId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String get fileUrl => throw _privateConstructorUsedError;
  String? get fileType => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this ResourceModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ResourceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ResourceModelCopyWith<ResourceModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ResourceModelCopyWith<$Res> {
  factory $ResourceModelCopyWith(
    ResourceModel value,
    $Res Function(ResourceModel) then,
  ) = _$ResourceModelCopyWithImpl<$Res, ResourceModel>;
  @useResult
  $Res call({
    String id,
    String counsellorId,
    String title,
    String? description,
    String fileUrl,
    String? fileType,
    DateTime? createdAt,
  });
}

/// @nodoc
class _$ResourceModelCopyWithImpl<$Res, $Val extends ResourceModel>
    implements $ResourceModelCopyWith<$Res> {
  _$ResourceModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ResourceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? counsellorId = null,
    Object? title = null,
    Object? description = freezed,
    Object? fileUrl = null,
    Object? fileType = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            counsellorId: null == counsellorId
                ? _value.counsellorId
                : counsellorId // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            fileUrl: null == fileUrl
                ? _value.fileUrl
                : fileUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            fileType: freezed == fileType
                ? _value.fileType
                : fileType // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ResourceModelImplCopyWith<$Res>
    implements $ResourceModelCopyWith<$Res> {
  factory _$$ResourceModelImplCopyWith(
    _$ResourceModelImpl value,
    $Res Function(_$ResourceModelImpl) then,
  ) = __$$ResourceModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String counsellorId,
    String title,
    String? description,
    String fileUrl,
    String? fileType,
    DateTime? createdAt,
  });
}

/// @nodoc
class __$$ResourceModelImplCopyWithImpl<$Res>
    extends _$ResourceModelCopyWithImpl<$Res, _$ResourceModelImpl>
    implements _$$ResourceModelImplCopyWith<$Res> {
  __$$ResourceModelImplCopyWithImpl(
    _$ResourceModelImpl _value,
    $Res Function(_$ResourceModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ResourceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? counsellorId = null,
    Object? title = null,
    Object? description = freezed,
    Object? fileUrl = null,
    Object? fileType = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$ResourceModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        counsellorId: null == counsellorId
            ? _value.counsellorId
            : counsellorId // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        fileUrl: null == fileUrl
            ? _value.fileUrl
            : fileUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        fileType: freezed == fileType
            ? _value.fileType
            : fileType // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ResourceModelImpl implements _ResourceModel {
  const _$ResourceModelImpl({
    required this.id,
    required this.counsellorId,
    required this.title,
    this.description,
    required this.fileUrl,
    this.fileType,
    this.createdAt,
  });

  factory _$ResourceModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ResourceModelImplFromJson(json);

  @override
  final String id;
  @override
  final String counsellorId;
  @override
  final String title;
  @override
  final String? description;
  @override
  final String fileUrl;
  @override
  final String? fileType;
  @override
  final DateTime? createdAt;

  @override
  String toString() {
    return 'ResourceModel(id: $id, counsellorId: $counsellorId, title: $title, description: $description, fileUrl: $fileUrl, fileType: $fileType, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ResourceModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.counsellorId, counsellorId) ||
                other.counsellorId == counsellorId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.fileUrl, fileUrl) || other.fileUrl == fileUrl) &&
            (identical(other.fileType, fileType) ||
                other.fileType == fileType) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    counsellorId,
    title,
    description,
    fileUrl,
    fileType,
    createdAt,
  );

  /// Create a copy of ResourceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ResourceModelImplCopyWith<_$ResourceModelImpl> get copyWith =>
      __$$ResourceModelImplCopyWithImpl<_$ResourceModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ResourceModelImplToJson(this);
  }
}

abstract class _ResourceModel implements ResourceModel {
  const factory _ResourceModel({
    required final String id,
    required final String counsellorId,
    required final String title,
    final String? description,
    required final String fileUrl,
    final String? fileType,
    final DateTime? createdAt,
  }) = _$ResourceModelImpl;

  factory _ResourceModel.fromJson(Map<String, dynamic> json) =
      _$ResourceModelImpl.fromJson;

  @override
  String get id;
  @override
  String get counsellorId;
  @override
  String get title;
  @override
  String? get description;
  @override
  String get fileUrl;
  @override
  String? get fileType;
  @override
  DateTime? get createdAt;

  /// Create a copy of ResourceModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ResourceModelImplCopyWith<_$ResourceModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
