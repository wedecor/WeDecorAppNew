// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enquiry_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$allEnquiriesHash() => r'dc32ad5d7eb9dab93529131e5ef7e7d095dd6b5d';

/// See also [allEnquiries].
@ProviderFor(allEnquiries)
final allEnquiriesProvider = AutoDisposeStreamProvider<List<Enquiry>>.internal(
  allEnquiries,
  name: r'allEnquiriesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$allEnquiriesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AllEnquiriesRef = AutoDisposeStreamProviderRef<List<Enquiry>>;
String _$userEnquiriesHash() => r'4f9d66c481fd74c2ac7f9e5b12f2d9a5e04346a9';

/// See also [userEnquiries].
@ProviderFor(userEnquiries)
final userEnquiriesProvider = AutoDisposeStreamProvider<List<Enquiry>>.internal(
  userEnquiries,
  name: r'userEnquiriesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$userEnquiriesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef UserEnquiriesRef = AutoDisposeStreamProviderRef<List<Enquiry>>;
String _$assignedEnquiriesHash() => r'e51a8fa2efea2808193f1bc848ab5de58244d54b';

/// See also [assignedEnquiries].
@ProviderFor(assignedEnquiries)
final assignedEnquiriesProvider =
    AutoDisposeStreamProvider<List<Enquiry>>.internal(
      assignedEnquiries,
      name: r'assignedEnquiriesProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$assignedEnquiriesHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AssignedEnquiriesRef = AutoDisposeStreamProviderRef<List<Enquiry>>;
String _$enquiriesByStatusHash() => r'641f389c127afdd5062f100cf98d61cd5bbf5e35';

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

/// See also [enquiriesByStatus].
@ProviderFor(enquiriesByStatus)
const enquiriesByStatusProvider = EnquiriesByStatusFamily();

/// See also [enquiriesByStatus].
class EnquiriesByStatusFamily extends Family<AsyncValue<List<Enquiry>>> {
  /// See also [enquiriesByStatus].
  const EnquiriesByStatusFamily();

  /// See also [enquiriesByStatus].
  EnquiriesByStatusProvider call(String status) {
    return EnquiriesByStatusProvider(status);
  }

  @override
  EnquiriesByStatusProvider getProviderOverride(
    covariant EnquiriesByStatusProvider provider,
  ) {
    return call(provider.status);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'enquiriesByStatusProvider';
}

/// See also [enquiriesByStatus].
class EnquiriesByStatusProvider
    extends AutoDisposeStreamProvider<List<Enquiry>> {
  /// See also [enquiriesByStatus].
  EnquiriesByStatusProvider(String status)
    : this._internal(
        (ref) => enquiriesByStatus(ref as EnquiriesByStatusRef, status),
        from: enquiriesByStatusProvider,
        name: r'enquiriesByStatusProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$enquiriesByStatusHash,
        dependencies: EnquiriesByStatusFamily._dependencies,
        allTransitiveDependencies:
            EnquiriesByStatusFamily._allTransitiveDependencies,
        status: status,
      );

  EnquiriesByStatusProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.status,
  }) : super.internal();

  final String status;

  @override
  Override overrideWith(
    Stream<List<Enquiry>> Function(EnquiriesByStatusRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: EnquiriesByStatusProvider._internal(
        (ref) => create(ref as EnquiriesByStatusRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        status: status,
      ),
    );
  }

  @override
  AutoDisposeStreamProviderElement<List<Enquiry>> createElement() {
    return _EnquiriesByStatusProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is EnquiriesByStatusProvider && other.status == status;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, status.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin EnquiriesByStatusRef on AutoDisposeStreamProviderRef<List<Enquiry>> {
  /// The parameter `status` of this provider.
  String get status;
}

class _EnquiriesByStatusProviderElement
    extends AutoDisposeStreamProviderElement<List<Enquiry>>
    with EnquiriesByStatusRef {
  _EnquiriesByStatusProviderElement(super.provider);

  @override
  String get status => (origin as EnquiriesByStatusProvider).status;
}

String _$enquiryByIdHash() => r'b3afb17f0243e535a4dbcce0c7cca5b7cbe1e9ce';

/// See also [enquiryById].
@ProviderFor(enquiryById)
const enquiryByIdProvider = EnquiryByIdFamily();

/// See also [enquiryById].
class EnquiryByIdFamily extends Family<AsyncValue<Enquiry?>> {
  /// See also [enquiryById].
  const EnquiryByIdFamily();

  /// See also [enquiryById].
  EnquiryByIdProvider call(String id) {
    return EnquiryByIdProvider(id);
  }

  @override
  EnquiryByIdProvider getProviderOverride(
    covariant EnquiryByIdProvider provider,
  ) {
    return call(provider.id);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'enquiryByIdProvider';
}

/// See also [enquiryById].
class EnquiryByIdProvider extends AutoDisposeFutureProvider<Enquiry?> {
  /// See also [enquiryById].
  EnquiryByIdProvider(String id)
    : this._internal(
        (ref) => enquiryById(ref as EnquiryByIdRef, id),
        from: enquiryByIdProvider,
        name: r'enquiryByIdProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$enquiryByIdHash,
        dependencies: EnquiryByIdFamily._dependencies,
        allTransitiveDependencies: EnquiryByIdFamily._allTransitiveDependencies,
        id: id,
      );

  EnquiryByIdProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.id,
  }) : super.internal();

  final String id;

  @override
  Override overrideWith(
    FutureOr<Enquiry?> Function(EnquiryByIdRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: EnquiryByIdProvider._internal(
        (ref) => create(ref as EnquiryByIdRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        id: id,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<Enquiry?> createElement() {
    return _EnquiryByIdProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is EnquiryByIdProvider && other.id == id;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, id.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin EnquiryByIdRef on AutoDisposeFutureProviderRef<Enquiry?> {
  /// The parameter `id` of this provider.
  String get id;
}

class _EnquiryByIdProviderElement
    extends AutoDisposeFutureProviderElement<Enquiry?>
    with EnquiryByIdRef {
  _EnquiryByIdProviderElement(super.provider);

  @override
  String get id => (origin as EnquiryByIdProvider).id;
}

String _$activityLogsHash() => r'29a36127af0a76eca1e30594e594d8fd86c03836';

/// See also [activityLogs].
@ProviderFor(activityLogs)
const activityLogsProvider = ActivityLogsFamily();

/// See also [activityLogs].
class ActivityLogsFamily extends Family<AsyncValue<List<ActivityLog>>> {
  /// See also [activityLogs].
  const ActivityLogsFamily();

  /// See also [activityLogs].
  ActivityLogsProvider call(String enquiryId) {
    return ActivityLogsProvider(enquiryId);
  }

  @override
  ActivityLogsProvider getProviderOverride(
    covariant ActivityLogsProvider provider,
  ) {
    return call(provider.enquiryId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'activityLogsProvider';
}

/// See also [activityLogs].
class ActivityLogsProvider
    extends AutoDisposeStreamProvider<List<ActivityLog>> {
  /// See also [activityLogs].
  ActivityLogsProvider(String enquiryId)
    : this._internal(
        (ref) => activityLogs(ref as ActivityLogsRef, enquiryId),
        from: activityLogsProvider,
        name: r'activityLogsProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$activityLogsHash,
        dependencies: ActivityLogsFamily._dependencies,
        allTransitiveDependencies:
            ActivityLogsFamily._allTransitiveDependencies,
        enquiryId: enquiryId,
      );

  ActivityLogsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.enquiryId,
  }) : super.internal();

  final String enquiryId;

  @override
  Override overrideWith(
    Stream<List<ActivityLog>> Function(ActivityLogsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ActivityLogsProvider._internal(
        (ref) => create(ref as ActivityLogsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        enquiryId: enquiryId,
      ),
    );
  }

  @override
  AutoDisposeStreamProviderElement<List<ActivityLog>> createElement() {
    return _ActivityLogsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ActivityLogsProvider && other.enquiryId == enquiryId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, enquiryId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ActivityLogsRef on AutoDisposeStreamProviderRef<List<ActivityLog>> {
  /// The parameter `enquiryId` of this provider.
  String get enquiryId;
}

class _ActivityLogsProviderElement
    extends AutoDisposeStreamProviderElement<List<ActivityLog>>
    with ActivityLogsRef {
  _ActivityLogsProviderElement(super.provider);

  @override
  String get enquiryId => (origin as ActivityLogsProvider).enquiryId;
}

String _$enquiryControllerHash() => r'a6a1001418a46c26c1fedf79287ddaea82b1df71';

/// See also [EnquiryController].
@ProviderFor(EnquiryController)
final enquiryControllerProvider =
    AutoDisposeNotifierProvider<EnquiryController, EnquiryState>.internal(
      EnquiryController.new,
      name: r'enquiryControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$enquiryControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$EnquiryController = AutoDisposeNotifier<EnquiryState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
