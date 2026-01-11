// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$featuredCounsellorsHash() =>
    r'e6d79e271a45a869fac97aff9754234e006bafb8';

/// See also [featuredCounsellors].
@ProviderFor(featuredCounsellors)
final featuredCounsellorsProvider =
    AutoDisposeFutureProvider<List<CounsellorModel>>.internal(
      featuredCounsellors,
      name: r'featuredCounsellorsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$featuredCounsellorsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FeaturedCounsellorsRef =
    AutoDisposeFutureProviderRef<List<CounsellorModel>>;
String _$searchableCounsellorsHash() =>
    r'fe58986334ba0a69b177eab0dce665b714314465';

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

/// See also [searchableCounsellors].
@ProviderFor(searchableCounsellors)
const searchableCounsellorsProvider = SearchableCounsellorsFamily();

/// See also [searchableCounsellors].
class SearchableCounsellorsFamily
    extends Family<AsyncValue<List<CounsellorModel>>> {
  /// See also [searchableCounsellors].
  const SearchableCounsellorsFamily();

  /// See also [searchableCounsellors].
  SearchableCounsellorsProvider call({String? query}) {
    return SearchableCounsellorsProvider(query: query);
  }

  @override
  SearchableCounsellorsProvider getProviderOverride(
    covariant SearchableCounsellorsProvider provider,
  ) {
    return call(query: provider.query);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'searchableCounsellorsProvider';
}

/// See also [searchableCounsellors].
class SearchableCounsellorsProvider
    extends AutoDisposeFutureProvider<List<CounsellorModel>> {
  /// See also [searchableCounsellors].
  SearchableCounsellorsProvider({String? query})
    : this._internal(
        (ref) => searchableCounsellors(
          ref as SearchableCounsellorsRef,
          query: query,
        ),
        from: searchableCounsellorsProvider,
        name: r'searchableCounsellorsProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$searchableCounsellorsHash,
        dependencies: SearchableCounsellorsFamily._dependencies,
        allTransitiveDependencies:
            SearchableCounsellorsFamily._allTransitiveDependencies,
        query: query,
      );

  SearchableCounsellorsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.query,
  }) : super.internal();

  final String? query;

  @override
  Override overrideWith(
    FutureOr<List<CounsellorModel>> Function(SearchableCounsellorsRef provider)
    create,
  ) {
    return ProviderOverride(
      origin: this,
      override: SearchableCounsellorsProvider._internal(
        (ref) => create(ref as SearchableCounsellorsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        query: query,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<CounsellorModel>> createElement() {
    return _SearchableCounsellorsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is SearchableCounsellorsProvider && other.query == query;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, query.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin SearchableCounsellorsRef
    on AutoDisposeFutureProviderRef<List<CounsellorModel>> {
  /// The parameter `query` of this provider.
  String? get query;
}

class _SearchableCounsellorsProviderElement
    extends AutoDisposeFutureProviderElement<List<CounsellorModel>>
    with SearchableCounsellorsRef {
  _SearchableCounsellorsProviderElement(super.provider);

  @override
  String? get query => (origin as SearchableCounsellorsProvider).query;
}

String _$publicResourcesHash() => r'd58b2d9d1f4f55f767952fb15b58d3db4c1aa802';

/// See also [publicResources].
@ProviderFor(publicResources)
final publicResourcesProvider =
    AutoDisposeFutureProvider<List<ResourceModel>>.internal(
      publicResources,
      name: r'publicResourcesProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$publicResourcesHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef PublicResourcesRef = AutoDisposeFutureProviderRef<List<ResourceModel>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
