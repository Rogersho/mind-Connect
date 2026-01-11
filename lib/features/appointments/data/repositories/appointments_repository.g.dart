// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appointments_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$appointmentsRepositoryHash() =>
    r'ad9c3e3fc565489d38f351f1a29694013bf58b96';

/// See also [appointmentsRepository].
@ProviderFor(appointmentsRepository)
final appointmentsRepositoryProvider =
    AutoDisposeProvider<AppointmentsRepository>.internal(
      appointmentsRepository,
      name: r'appointmentsRepositoryProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$appointmentsRepositoryHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AppointmentsRepositoryRef =
    AutoDisposeProviderRef<AppointmentsRepository>;
String _$counsellorAppointmentsHash() =>
    r'7faeaa0c2c43a304b3b7576ef13d7bb36b700aaf';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [counsellorAppointments].
@ProviderFor(counsellorAppointments)
const counsellorAppointmentsProvider = CounsellorAppointmentsFamily();

/// See also [counsellorAppointments].
class CounsellorAppointmentsFamily
    extends Family<AsyncValue<List<AppointmentModel>>> {
  /// See also [counsellorAppointments].
  const CounsellorAppointmentsFamily();

  /// See also [counsellorAppointments].
  CounsellorAppointmentsProvider call(String counsellorId) {
    return CounsellorAppointmentsProvider(counsellorId);
  }

  @override
  CounsellorAppointmentsProvider getProviderOverride(
    covariant CounsellorAppointmentsProvider provider,
  ) {
    return call(provider.counsellorId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'counsellorAppointmentsProvider';
}

/// See also [counsellorAppointments].
class CounsellorAppointmentsProvider
    extends AutoDisposeFutureProvider<List<AppointmentModel>> {
  /// See also [counsellorAppointments].
  CounsellorAppointmentsProvider(String counsellorId)
    : this._internal(
        (ref) => counsellorAppointments(
          ref as CounsellorAppointmentsRef,
          counsellorId,
        ),
        from: counsellorAppointmentsProvider,
        name: r'counsellorAppointmentsProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$counsellorAppointmentsHash,
        dependencies: CounsellorAppointmentsFamily._dependencies,
        allTransitiveDependencies:
            CounsellorAppointmentsFamily._allTransitiveDependencies,
        counsellorId: counsellorId,
      );

  CounsellorAppointmentsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.counsellorId,
  }) : super.internal();

  final String counsellorId;

  @override
  Override overrideWith(
    FutureOr<List<AppointmentModel>> Function(
      CounsellorAppointmentsRef provider,
    )
    create,
  ) {
    return ProviderOverride(
      origin: this,
      override: CounsellorAppointmentsProvider._internal(
        (ref) => create(ref as CounsellorAppointmentsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        counsellorId: counsellorId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<AppointmentModel>> createElement() {
    return _CounsellorAppointmentsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is CounsellorAppointmentsProvider &&
        other.counsellorId == counsellorId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, counsellorId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin CounsellorAppointmentsRef
    on AutoDisposeFutureProviderRef<List<AppointmentModel>> {
  /// The parameter `counsellorId` of this provider.
  String get counsellorId;
}

class _CounsellorAppointmentsProviderElement
    extends AutoDisposeFutureProviderElement<List<AppointmentModel>>
    with CounsellorAppointmentsRef {
  _CounsellorAppointmentsProviderElement(super.provider);

  @override
  String get counsellorId =>
      (origin as CounsellorAppointmentsProvider).counsellorId;
}

String _$counselleeAppointmentsHash() =>
    r'd7da211bd30f56758218607df630369a5153db62';

/// See also [counselleeAppointments].
@ProviderFor(counselleeAppointments)
const counselleeAppointmentsProvider = CounselleeAppointmentsFamily();

/// See also [counselleeAppointments].
class CounselleeAppointmentsFamily
    extends Family<AsyncValue<List<AppointmentModel>>> {
  /// See also [counselleeAppointments].
  const CounselleeAppointmentsFamily();

  /// See also [counselleeAppointments].
  CounselleeAppointmentsProvider call(String counselleeId) {
    return CounselleeAppointmentsProvider(counselleeId);
  }

  @override
  CounselleeAppointmentsProvider getProviderOverride(
    covariant CounselleeAppointmentsProvider provider,
  ) {
    return call(provider.counselleeId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'counselleeAppointmentsProvider';
}

/// See also [counselleeAppointments].
class CounselleeAppointmentsProvider
    extends AutoDisposeFutureProvider<List<AppointmentModel>> {
  /// See also [counselleeAppointments].
  CounselleeAppointmentsProvider(String counselleeId)
    : this._internal(
        (ref) => counselleeAppointments(
          ref as CounselleeAppointmentsRef,
          counselleeId,
        ),
        from: counselleeAppointmentsProvider,
        name: r'counselleeAppointmentsProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$counselleeAppointmentsHash,
        dependencies: CounselleeAppointmentsFamily._dependencies,
        allTransitiveDependencies:
            CounselleeAppointmentsFamily._allTransitiveDependencies,
        counselleeId: counselleeId,
      );

  CounselleeAppointmentsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.counselleeId,
  }) : super.internal();

  final String counselleeId;

  @override
  Override overrideWith(
    FutureOr<List<AppointmentModel>> Function(
      CounselleeAppointmentsRef provider,
    )
    create,
  ) {
    return ProviderOverride(
      origin: this,
      override: CounselleeAppointmentsProvider._internal(
        (ref) => create(ref as CounselleeAppointmentsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        counselleeId: counselleeId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<AppointmentModel>> createElement() {
    return _CounselleeAppointmentsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is CounselleeAppointmentsProvider &&
        other.counselleeId == counselleeId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, counselleeId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin CounselleeAppointmentsRef
    on AutoDisposeFutureProviderRef<List<AppointmentModel>> {
  /// The parameter `counselleeId` of this provider.
  String get counselleeId;
}

class _CounselleeAppointmentsProviderElement
    extends AutoDisposeFutureProviderElement<List<AppointmentModel>>
    with CounselleeAppointmentsRef {
  _CounselleeAppointmentsProviderElement(super.provider);

  @override
  String get counselleeId =>
      (origin as CounselleeAppointmentsProvider).counselleeId;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
