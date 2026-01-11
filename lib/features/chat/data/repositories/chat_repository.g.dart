// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$chatRepositoryHash() => r'c8b24c1ad7761dd41fdd43227f47b9db53eb0939';

/// See also [chatRepository].
@ProviderFor(chatRepository)
final chatRepositoryProvider = AutoDisposeProvider<ChatRepository>.internal(
  chatRepository,
  name: r'chatRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$chatRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ChatRepositoryRef = AutoDisposeProviderRef<ChatRepository>;
String _$counselleeConversationsHash() =>
    r'24808357a8ab84543e683158e35abc6437d4b49a';

/// See also [counselleeConversations].
@ProviderFor(counselleeConversations)
final counselleeConversationsProvider =
    AutoDisposeFutureProvider<List<Map<String, dynamic>>>.internal(
      counselleeConversations,
      name: r'counselleeConversationsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$counselleeConversationsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CounselleeConversationsRef =
    AutoDisposeFutureProviderRef<List<Map<String, dynamic>>>;
String _$counselleeConversationsStreamHash() =>
    r'e0ac6949fd9a21968ca922e4cc84d37cd2633ceb';

/// See also [counselleeConversationsStream].
@ProviderFor(counselleeConversationsStream)
final counselleeConversationsStreamProvider =
    AutoDisposeStreamProvider<List<Map<String, dynamic>>>.internal(
      counselleeConversationsStream,
      name: r'counselleeConversationsStreamProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$counselleeConversationsStreamHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CounselleeConversationsStreamRef =
    AutoDisposeStreamProviderRef<List<Map<String, dynamic>>>;
String _$chatMessagesStreamHash() =>
    r'2baf00125e8dfe24c59eb556a43da12fef495e8f';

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

/// See also [chatMessagesStream].
@ProviderFor(chatMessagesStream)
const chatMessagesStreamProvider = ChatMessagesStreamFamily();

/// See also [chatMessagesStream].
class ChatMessagesStreamFamily extends Family<AsyncValue<List<Message>>> {
  /// See also [chatMessagesStream].
  const ChatMessagesStreamFamily();

  /// See also [chatMessagesStream].
  ChatMessagesStreamProvider call(String otherUserId) {
    return ChatMessagesStreamProvider(otherUserId);
  }

  @override
  ChatMessagesStreamProvider getProviderOverride(
    covariant ChatMessagesStreamProvider provider,
  ) {
    return call(provider.otherUserId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'chatMessagesStreamProvider';
}

/// See also [chatMessagesStream].
class ChatMessagesStreamProvider
    extends AutoDisposeStreamProvider<List<Message>> {
  /// See also [chatMessagesStream].
  ChatMessagesStreamProvider(String otherUserId)
    : this._internal(
        (ref) => chatMessagesStream(ref as ChatMessagesStreamRef, otherUserId),
        from: chatMessagesStreamProvider,
        name: r'chatMessagesStreamProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$chatMessagesStreamHash,
        dependencies: ChatMessagesStreamFamily._dependencies,
        allTransitiveDependencies:
            ChatMessagesStreamFamily._allTransitiveDependencies,
        otherUserId: otherUserId,
      );

  ChatMessagesStreamProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.otherUserId,
  }) : super.internal();

  final String otherUserId;

  @override
  Override overrideWith(
    Stream<List<Message>> Function(ChatMessagesStreamRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ChatMessagesStreamProvider._internal(
        (ref) => create(ref as ChatMessagesStreamRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        otherUserId: otherUserId,
      ),
    );
  }

  @override
  AutoDisposeStreamProviderElement<List<Message>> createElement() {
    return _ChatMessagesStreamProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ChatMessagesStreamProvider &&
        other.otherUserId == otherUserId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, otherUserId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ChatMessagesStreamRef on AutoDisposeStreamProviderRef<List<Message>> {
  /// The parameter `otherUserId` of this provider.
  String get otherUserId;
}

class _ChatMessagesStreamProviderElement
    extends AutoDisposeStreamProviderElement<List<Message>>
    with ChatMessagesStreamRef {
  _ChatMessagesStreamProviderElement(super.provider);

  @override
  String get otherUserId => (origin as ChatMessagesStreamProvider).otherUserId;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
