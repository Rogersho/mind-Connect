// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'appointment_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AppointmentModel _$AppointmentModelFromJson(Map<String, dynamic> json) {
  return _AppointmentModel.fromJson(json);
}

/// @nodoc
mixin _$AppointmentModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'counsellor_id')
  String get counsellorId => throw _privateConstructorUsedError;
  @JsonKey(name: 'counsellee_id')
  String get counselleeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'appointment_date')
  DateTime get appointmentDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'appointment_time')
  String get appointmentTime => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  @JsonKey(name: 'counsellor_notes')
  String? get counsellorNotes => throw _privateConstructorUsedError;
  CounsellorModel? get counsellor => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this AppointmentModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AppointmentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AppointmentModelCopyWith<AppointmentModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AppointmentModelCopyWith<$Res> {
  factory $AppointmentModelCopyWith(
    AppointmentModel value,
    $Res Function(AppointmentModel) then,
  ) = _$AppointmentModelCopyWithImpl<$Res, AppointmentModel>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'counsellor_id') String counsellorId,
    @JsonKey(name: 'counsellee_id') String counselleeId,
    @JsonKey(name: 'appointment_date') DateTime appointmentDate,
    @JsonKey(name: 'appointment_time') String appointmentTime,
    String status,
    String? notes,
    @JsonKey(name: 'counsellor_notes') String? counsellorNotes,
    CounsellorModel? counsellor,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  });

  $CounsellorModelCopyWith<$Res>? get counsellor;
}

/// @nodoc
class _$AppointmentModelCopyWithImpl<$Res, $Val extends AppointmentModel>
    implements $AppointmentModelCopyWith<$Res> {
  _$AppointmentModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AppointmentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? counsellorId = null,
    Object? counselleeId = null,
    Object? appointmentDate = null,
    Object? appointmentTime = null,
    Object? status = null,
    Object? notes = freezed,
    Object? counsellorNotes = freezed,
    Object? counsellor = freezed,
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
            counselleeId: null == counselleeId
                ? _value.counselleeId
                : counselleeId // ignore: cast_nullable_to_non_nullable
                      as String,
            appointmentDate: null == appointmentDate
                ? _value.appointmentDate
                : appointmentDate // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            appointmentTime: null == appointmentTime
                ? _value.appointmentTime
                : appointmentTime // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            counsellorNotes: freezed == counsellorNotes
                ? _value.counsellorNotes
                : counsellorNotes // ignore: cast_nullable_to_non_nullable
                      as String?,
            counsellor: freezed == counsellor
                ? _value.counsellor
                : counsellor // ignore: cast_nullable_to_non_nullable
                      as CounsellorModel?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }

  /// Create a copy of AppointmentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CounsellorModelCopyWith<$Res>? get counsellor {
    if (_value.counsellor == null) {
      return null;
    }

    return $CounsellorModelCopyWith<$Res>(_value.counsellor!, (value) {
      return _then(_value.copyWith(counsellor: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AppointmentModelImplCopyWith<$Res>
    implements $AppointmentModelCopyWith<$Res> {
  factory _$$AppointmentModelImplCopyWith(
    _$AppointmentModelImpl value,
    $Res Function(_$AppointmentModelImpl) then,
  ) = __$$AppointmentModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'counsellor_id') String counsellorId,
    @JsonKey(name: 'counsellee_id') String counselleeId,
    @JsonKey(name: 'appointment_date') DateTime appointmentDate,
    @JsonKey(name: 'appointment_time') String appointmentTime,
    String status,
    String? notes,
    @JsonKey(name: 'counsellor_notes') String? counsellorNotes,
    CounsellorModel? counsellor,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  });

  @override
  $CounsellorModelCopyWith<$Res>? get counsellor;
}

/// @nodoc
class __$$AppointmentModelImplCopyWithImpl<$Res>
    extends _$AppointmentModelCopyWithImpl<$Res, _$AppointmentModelImpl>
    implements _$$AppointmentModelImplCopyWith<$Res> {
  __$$AppointmentModelImplCopyWithImpl(
    _$AppointmentModelImpl _value,
    $Res Function(_$AppointmentModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AppointmentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? counsellorId = null,
    Object? counselleeId = null,
    Object? appointmentDate = null,
    Object? appointmentTime = null,
    Object? status = null,
    Object? notes = freezed,
    Object? counsellorNotes = freezed,
    Object? counsellor = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$AppointmentModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        counsellorId: null == counsellorId
            ? _value.counsellorId
            : counsellorId // ignore: cast_nullable_to_non_nullable
                  as String,
        counselleeId: null == counselleeId
            ? _value.counselleeId
            : counselleeId // ignore: cast_nullable_to_non_nullable
                  as String,
        appointmentDate: null == appointmentDate
            ? _value.appointmentDate
            : appointmentDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        appointmentTime: null == appointmentTime
            ? _value.appointmentTime
            : appointmentTime // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        counsellorNotes: freezed == counsellorNotes
            ? _value.counsellorNotes
            : counsellorNotes // ignore: cast_nullable_to_non_nullable
                  as String?,
        counsellor: freezed == counsellor
            ? _value.counsellor
            : counsellor // ignore: cast_nullable_to_non_nullable
                  as CounsellorModel?,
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
class _$AppointmentModelImpl implements _AppointmentModel {
  const _$AppointmentModelImpl({
    required this.id,
    @JsonKey(name: 'counsellor_id') required this.counsellorId,
    @JsonKey(name: 'counsellee_id') required this.counselleeId,
    @JsonKey(name: 'appointment_date') required this.appointmentDate,
    @JsonKey(name: 'appointment_time') required this.appointmentTime,
    this.status = 'pending',
    this.notes,
    @JsonKey(name: 'counsellor_notes') this.counsellorNotes,
    this.counsellor,
    @JsonKey(name: 'created_at') this.createdAt,
  });

  factory _$AppointmentModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AppointmentModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'counsellor_id')
  final String counsellorId;
  @override
  @JsonKey(name: 'counsellee_id')
  final String counselleeId;
  @override
  @JsonKey(name: 'appointment_date')
  final DateTime appointmentDate;
  @override
  @JsonKey(name: 'appointment_time')
  final String appointmentTime;
  @override
  @JsonKey()
  final String status;
  @override
  final String? notes;
  @override
  @JsonKey(name: 'counsellor_notes')
  final String? counsellorNotes;
  @override
  final CounsellorModel? counsellor;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;

  @override
  String toString() {
    return 'AppointmentModel(id: $id, counsellorId: $counsellorId, counselleeId: $counselleeId, appointmentDate: $appointmentDate, appointmentTime: $appointmentTime, status: $status, notes: $notes, counsellorNotes: $counsellorNotes, counsellor: $counsellor, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AppointmentModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.counsellorId, counsellorId) ||
                other.counsellorId == counsellorId) &&
            (identical(other.counselleeId, counselleeId) ||
                other.counselleeId == counselleeId) &&
            (identical(other.appointmentDate, appointmentDate) ||
                other.appointmentDate == appointmentDate) &&
            (identical(other.appointmentTime, appointmentTime) ||
                other.appointmentTime == appointmentTime) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.counsellorNotes, counsellorNotes) ||
                other.counsellorNotes == counsellorNotes) &&
            (identical(other.counsellor, counsellor) ||
                other.counsellor == counsellor) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    counsellorId,
    counselleeId,
    appointmentDate,
    appointmentTime,
    status,
    notes,
    counsellorNotes,
    counsellor,
    createdAt,
  );

  /// Create a copy of AppointmentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AppointmentModelImplCopyWith<_$AppointmentModelImpl> get copyWith =>
      __$$AppointmentModelImplCopyWithImpl<_$AppointmentModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AppointmentModelImplToJson(this);
  }
}

abstract class _AppointmentModel implements AppointmentModel {
  const factory _AppointmentModel({
    required final String id,
    @JsonKey(name: 'counsellor_id') required final String counsellorId,
    @JsonKey(name: 'counsellee_id') required final String counselleeId,
    @JsonKey(name: 'appointment_date') required final DateTime appointmentDate,
    @JsonKey(name: 'appointment_time') required final String appointmentTime,
    final String status,
    final String? notes,
    @JsonKey(name: 'counsellor_notes') final String? counsellorNotes,
    final CounsellorModel? counsellor,
    @JsonKey(name: 'created_at') final DateTime? createdAt,
  }) = _$AppointmentModelImpl;

  factory _AppointmentModel.fromJson(Map<String, dynamic> json) =
      _$AppointmentModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'counsellor_id')
  String get counsellorId;
  @override
  @JsonKey(name: 'counsellee_id')
  String get counselleeId;
  @override
  @JsonKey(name: 'appointment_date')
  DateTime get appointmentDate;
  @override
  @JsonKey(name: 'appointment_time')
  String get appointmentTime;
  @override
  String get status;
  @override
  String? get notes;
  @override
  @JsonKey(name: 'counsellor_notes')
  String? get counsellorNotes;
  @override
  CounsellorModel? get counsellor;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;

  /// Create a copy of AppointmentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AppointmentModelImplCopyWith<_$AppointmentModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
