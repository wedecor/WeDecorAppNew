// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'options_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$allDropdownGroupsHash() => r'be35d2a26e776ec4942e9794281941e229e44ceb';

/// See also [allDropdownGroups].
@ProviderFor(allDropdownGroups)
final allDropdownGroupsProvider =
    AutoDisposeStreamProvider<List<DropdownGroup>>.internal(
      allDropdownGroups,
      name: r'allDropdownGroupsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$allDropdownGroupsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AllDropdownGroupsRef =
    AutoDisposeStreamProviderRef<List<DropdownGroup>>;
String _$dropdownGroupHash() => r'e13491f06bb707b37e7413d48083006a31a885c3';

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

/// See also [dropdownGroup].
@ProviderFor(dropdownGroup)
const dropdownGroupProvider = DropdownGroupFamily();

/// See also [dropdownGroup].
class DropdownGroupFamily extends Family<AsyncValue<DropdownGroup?>> {
  /// See also [dropdownGroup].
  const DropdownGroupFamily();

  /// See also [dropdownGroup].
  DropdownGroupProvider call(String groupId) {
    return DropdownGroupProvider(groupId);
  }

  @override
  DropdownGroupProvider getProviderOverride(
    covariant DropdownGroupProvider provider,
  ) {
    return call(provider.groupId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'dropdownGroupProvider';
}

/// See also [dropdownGroup].
class DropdownGroupProvider extends AutoDisposeFutureProvider<DropdownGroup?> {
  /// See also [dropdownGroup].
  DropdownGroupProvider(String groupId)
    : this._internal(
        (ref) => dropdownGroup(ref as DropdownGroupRef, groupId),
        from: dropdownGroupProvider,
        name: r'dropdownGroupProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$dropdownGroupHash,
        dependencies: DropdownGroupFamily._dependencies,
        allTransitiveDependencies:
            DropdownGroupFamily._allTransitiveDependencies,
        groupId: groupId,
      );

  DropdownGroupProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.groupId,
  }) : super.internal();

  final String groupId;

  @override
  Override overrideWith(
    FutureOr<DropdownGroup?> Function(DropdownGroupRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: DropdownGroupProvider._internal(
        (ref) => create(ref as DropdownGroupRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        groupId: groupId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<DropdownGroup?> createElement() {
    return _DropdownGroupProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is DropdownGroupProvider && other.groupId == groupId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, groupId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin DropdownGroupRef on AutoDisposeFutureProviderRef<DropdownGroup?> {
  /// The parameter `groupId` of this provider.
  String get groupId;
}

class _DropdownGroupProviderElement
    extends AutoDisposeFutureProviderElement<DropdownGroup?>
    with DropdownGroupRef {
  _DropdownGroupProviderElement(super.provider);

  @override
  String get groupId => (origin as DropdownGroupProvider).groupId;
}

String _$dropdownGroupByTypeHash() =>
    r'60c46ef09c9fde6089eb23f52c0dca0f39a63a17';

/// See also [dropdownGroupByType].
@ProviderFor(dropdownGroupByType)
const dropdownGroupByTypeProvider = DropdownGroupByTypeFamily();

/// See also [dropdownGroupByType].
class DropdownGroupByTypeFamily extends Family<AsyncValue<DropdownGroup?>> {
  /// See also [dropdownGroupByType].
  const DropdownGroupByTypeFamily();

  /// See also [dropdownGroupByType].
  DropdownGroupByTypeProvider call(DropdownGroupType type) {
    return DropdownGroupByTypeProvider(type);
  }

  @override
  DropdownGroupByTypeProvider getProviderOverride(
    covariant DropdownGroupByTypeProvider provider,
  ) {
    return call(provider.type);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'dropdownGroupByTypeProvider';
}

/// See also [dropdownGroupByType].
class DropdownGroupByTypeProvider
    extends AutoDisposeFutureProvider<DropdownGroup?> {
  /// See also [dropdownGroupByType].
  DropdownGroupByTypeProvider(DropdownGroupType type)
    : this._internal(
        (ref) => dropdownGroupByType(ref as DropdownGroupByTypeRef, type),
        from: dropdownGroupByTypeProvider,
        name: r'dropdownGroupByTypeProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$dropdownGroupByTypeHash,
        dependencies: DropdownGroupByTypeFamily._dependencies,
        allTransitiveDependencies:
            DropdownGroupByTypeFamily._allTransitiveDependencies,
        type: type,
      );

  DropdownGroupByTypeProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.type,
  }) : super.internal();

  final DropdownGroupType type;

  @override
  Override overrideWith(
    FutureOr<DropdownGroup?> Function(DropdownGroupByTypeRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: DropdownGroupByTypeProvider._internal(
        (ref) => create(ref as DropdownGroupByTypeRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        type: type,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<DropdownGroup?> createElement() {
    return _DropdownGroupByTypeProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is DropdownGroupByTypeProvider && other.type == type;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, type.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin DropdownGroupByTypeRef on AutoDisposeFutureProviderRef<DropdownGroup?> {
  /// The parameter `type` of this provider.
  DropdownGroupType get type;
}

class _DropdownGroupByTypeProviderElement
    extends AutoDisposeFutureProviderElement<DropdownGroup?>
    with DropdownGroupByTypeRef {
  _DropdownGroupByTypeProviderElement(super.provider);

  @override
  DropdownGroupType get type => (origin as DropdownGroupByTypeProvider).type;
}

String _$eventTypeOptionsHash() => r'8006f521d49e1814030a14fdfb328384a61b8db4';

/// See also [eventTypeOptions].
@ProviderFor(eventTypeOptions)
final eventTypeOptionsProvider =
    AutoDisposeFutureProvider<List<DropdownOption>>.internal(
      eventTypeOptions,
      name: r'eventTypeOptionsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$eventTypeOptionsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef EventTypeOptionsRef =
    AutoDisposeFutureProviderRef<List<DropdownOption>>;
String _$statusOptionsHash() => r'c4d2513c4f9459c74024b3dca98904ef80c9f178';

/// See also [statusOptions].
@ProviderFor(statusOptions)
final statusOptionsProvider =
    AutoDisposeFutureProvider<List<DropdownOption>>.internal(
      statusOptions,
      name: r'statusOptionsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$statusOptionsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef StatusOptionsRef = AutoDisposeFutureProviderRef<List<DropdownOption>>;
String _$paymentStatusOptionsHash() =>
    r'643499949f052aff7043986102da018d60984b2f';

/// See also [paymentStatusOptions].
@ProviderFor(paymentStatusOptions)
final paymentStatusOptionsProvider =
    AutoDisposeFutureProvider<List<DropdownOption>>.internal(
      paymentStatusOptions,
      name: r'paymentStatusOptionsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$paymentStatusOptionsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef PaymentStatusOptionsRef =
    AutoDisposeFutureProviderRef<List<DropdownOption>>;
String _$sourceOptionsHash() => r'0b3155bd92b7a7ed288e3e87a5bd2937c79ac890';

/// See also [sourceOptions].
@ProviderFor(sourceOptions)
final sourceOptionsProvider =
    AutoDisposeFutureProvider<List<DropdownOption>>.internal(
      sourceOptions,
      name: r'sourceOptionsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$sourceOptionsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef SourceOptionsRef = AutoDisposeFutureProviderRef<List<DropdownOption>>;
String _$locationOptionsHash() => r'e870eaba0787cbadefd529776e8c7ab6bccc9793';

/// See also [locationOptions].
@ProviderFor(locationOptions)
final locationOptionsProvider =
    AutoDisposeFutureProvider<List<DropdownOption>>.internal(
      locationOptions,
      name: r'locationOptionsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$locationOptionsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef LocationOptionsRef = AutoDisposeFutureProviderRef<List<DropdownOption>>;
String _$optionsControllerHash() => r'8d12dd9deb81f0c1747e1387f625fd56038f03b3';

/// See also [OptionsController].
@ProviderFor(OptionsController)
final optionsControllerProvider =
    AutoDisposeNotifierProvider<OptionsController, OptionsState>.internal(
      OptionsController.new,
      name: r'optionsControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$optionsControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$OptionsController = AutoDisposeNotifier<OptionsState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
