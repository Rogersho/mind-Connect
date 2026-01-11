// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'counsellor_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

CounsellorModel _$CounsellorModelFromJson(Map<String, dynamic> json) {
  return _CounsellorModel.fromJson(json);
}

/// @nodoc
mixin _$CounsellorModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String? get specialization => throw _privateConstructorUsedError;
  String? get qualifications => throw _privateConstructorUsedError;
  List<String> get languages => throw _privateConstructorUsedError;
  String? get bio => throw _privateConstructorUsedError;
  @JsonKey(name: 'profile_photo_url')
  String? get profilePhotoUrl => throw _privateConstructorUsedError;
  dynamic get availability => throw _privateConstructorUsedError;
  double get rating => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this CounsellorModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CounsellorModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CounsellorModelCopyWith<CounsellorModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CounsellorModelCopyWith<$Res> {
  factory $CounsellorModelCopyWith(
    CounsellorModel value,
    $Res Function(CounsellorModel) then,
  ) = _$CounsellorModelCopyWithImpl<$Res, CounsellorModel>;
  @useResult
  $Res call({
    String id,
    String name,
    String email,
    String? specialization,
    String? qualifications,
    List<String> languages,
    String? bio,
    @JsonKey(name: 'profile_photo_url') String? profilePhotoUrl,
    dynamic availability,
    double rating,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  });
}

/// @nodoc
class _$CounsellorModelCopyWithImpl<$Res, $Val extends CounsellorModel>
    implements $CounsellorModelCopyWith<$Res> {
  _$CounsellorModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CounsellorModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? email = null,
    Object? specialization = freezed,
    Object? qualifications = freezed,
    Object? languages = null,
    Object? bio = freezed,
    Object? profilePhotoUrl = freezed,
    Object? availability = freezed,
    Object? rating = null,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
            specialization: freezed == specialization
                ? _value.specialization
                : specialization // ignore: cast_nullable_to_non_nullable
                      as String?,
            qualifications: freezed == qualifications
                ? _value.qualifications
                : qualifications // ignore: cast_nullable_to_non_nullable
                      as String?,
            languages: null == languages
                ? _value.languages
                : languages // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            bio: freezed == bio
                ? _value.bio
                : bio // ignore: cast_nullable_to_non_nullable
                      as String?,
            profilePhotoUrl: freezed == profilePhotoUrl
                ? _value.profilePhotoUrl
                : profilePhotoUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            availability: freezed == availability
                ? _value.availability
                : availability // ignore: cast_nullable_to_non_nullable
                      as dynamic,
            rating: null == rating
                ? _value.rating
                : rating // ignore: cast_nullable_to_non_nullable
                      as double,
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
abstract class _$$CounsellorModelImplCopyWith<$Res>
    implements $CounsellorModelCopyWith<$Res> {
  factory _$$CounsellorModelImplCopyWith(
    _$CounsellorModelImpl value,
    $Res Function(_$CounsellorModelImpl) then,
  ) = __$$CounsellorModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String email,
    String? specialization,
    String? qualifications,
    List<String> languages,
    String? bio,
    @JsonKey(name: 'profile_photo_url') String? profilePhotoUrl,
    dynamic availability,
    double rating,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  });
}

/// @nodoc
class __$$CounsellorModelImplCopyWithImpl<$Res>
    extends _$CounsellorModelCopyWithImpl<$Res, _$CounsellorModelImpl>
    implements _$$CounsellorModelImplCopyWith<$Res> {
  __$$CounsellorModelImplCopyWithImpl(
    _$CounsellorModelImpl _value,
    $Res Function(_$CounsellorModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CounsellorModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? email = null,
    Object? specialization = freezed,
    Object? qualifications = freezed,
    Object? languages = null,
    Object? bio = freezed,
    Object? profilePhotoUrl = freezed,
    Object? availability = freezed,
    Object? rating = null,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$CounsellorModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        specialization: freezed == specialization
            ? _value.specialization
            : specialization // ignore: cast_nullable_to_non_nullable
                  as String?,
        qualifications: freezed == qualifications
            ? _value.qualifications
            : qualifications // ignore: cast_nullable_to_non_nullable
                  as String?,
        languages: null == languages
            ? _value._languages
            : languages // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        bio: freezed == bio
            ? _value.bio
            : bio // ignore: cast_nullable_to_non_nullable
                  as String?,
        profilePhotoUrl: freezed == profilePhotoUrl
            ? _value.profilePhotoUrl
            : profilePhotoUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        availability: freezed == availability
            ? _value.availability
            : availability // ignore: cast_nullable_to_non_nullable
                  as dynamic,
        rating: null == rating
            ? _value.rating
            : rating // ignore: cast_nullable_to_non_nullable
                  as double,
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
class _$CounsellorModelImpl implements _CounsellorModel {
  const _$CounsellorModelImpl({
    required this.id,
    required this.name,
    required this.email,
    this.specialization,
    this.qualifications,
    final List<String> languages = const [],
    this.bio,
    @JsonKey(name: 'profile_photo_url') this.profilePhotoUrl,
    this.availability = const {},
    this.rating = 0.0,
    @JsonKey(name: 'created_at') this.createdAt,
  }) : _languages = languages;

  factory _$CounsellorModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CounsellorModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String email;
  @override
  final String? specialization;
  @override
  final String? qualifications;
  final List<String> _languages;
  @override
  @JsonKey()
  List<String> get languages {
    if (_languages is EqualUnmodifiableListView) return _languages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_languages);
  }

  @override
  final String? bio;
  @override
  @JsonKey(name: 'profile_photo_url')
  final String? profilePhotoUrl;
  @override
  @JsonKey()
  final dynamic availability;
  @override
  @JsonKey()
  final double rating;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;

  @override
  String toString() {
    return 'CounsellorModel(id: $id, name: $name, email: $email, specialization: $specialization, qualifications: $qualifications, languages: $languages, bio: $bio, profilePhotoUrl: $profilePhotoUrl, availability: $availability, rating: $rating, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CounsellorModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.specialization, specialization) ||
                other.specialization == specialization) &&
            (identical(other.qualifications, qualifications) ||
                other.qualifications == qualifications) &&
            const DeepCollectionEquality().equals(
              other._languages,
              _languages,
            ) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            (identical(other.profilePhotoUrl, profilePhotoUrl) ||
                other.profilePhotoUrl == profilePhotoUrl) &&
            const DeepCollectionEquality().equals(
              other.availability,
              availability,
            ) &&
            (identical(other.rating, rating) || other.rating == rating) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    email,
    specialization,
    qualifications,
    const DeepCollectionEquality().hash(_languages),
    bio,
    profilePhotoUrl,
    const DeepCollectionEquality().hash(availability),
    rating,
    createdAt,
  );

  /// Create a copy of CounsellorModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CounsellorModelImplCopyWith<_$CounsellorModelImpl> get copyWith =>
      __$$CounsellorModelImplCopyWithImpl<_$CounsellorModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CounsellorModelImplToJson(this);
  }
}

abstract class _CounsellorModel implements CounsellorModel {
  const factory _CounsellorModel({
    required final String id,
    required final String name,
    required final String email,
    final String? specialization,
    final String? qualifications,
    final List<String> languages,
    final String? bio,
    @JsonKey(name: 'profile_photo_url') final String? profilePhotoUrl,
    final dynamic availability,
    final double rating,
    @JsonKey(name: 'created_at') final DateTime? createdAt,
  }) = _$CounsellorModelImpl;

  factory _CounsellorModel.fromJson(Map<String, dynamic> json) =
      _$CounsellorModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get email;
  @override
  String? get specialization;
  @override
  String? get qualifications;
  @override
  List<String> get languages;
  @override
  String? get bio;
  @override
  @JsonKey(name: 'profile_photo_url')
  String? get profilePhotoUrl;
  @override
  dynamic get availability;
  @override
  double get rating;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;

  /// Create a copy of CounsellorModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CounsellorModelImplCopyWith<_$CounsellorModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
