// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'financial_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$financialDataByEnquiryIdHash() =>
    r'd1a38247c0b65760b57b770fd8bcc6043a5c9800';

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

/// See also [financialDataByEnquiryId].
@ProviderFor(financialDataByEnquiryId)
const financialDataByEnquiryIdProvider = FinancialDataByEnquiryIdFamily();

/// See also [financialDataByEnquiryId].
class FinancialDataByEnquiryIdFamily
    extends Family<AsyncValue<FinancialData?>> {
  /// See also [financialDataByEnquiryId].
  const FinancialDataByEnquiryIdFamily();

  /// See also [financialDataByEnquiryId].
  FinancialDataByEnquiryIdProvider call(String enquiryId) {
    return FinancialDataByEnquiryIdProvider(enquiryId);
  }

  @override
  FinancialDataByEnquiryIdProvider getProviderOverride(
    covariant FinancialDataByEnquiryIdProvider provider,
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
  String? get name => r'financialDataByEnquiryIdProvider';
}

/// See also [financialDataByEnquiryId].
class FinancialDataByEnquiryIdProvider
    extends AutoDisposeStreamProvider<FinancialData?> {
  /// See also [financialDataByEnquiryId].
  FinancialDataByEnquiryIdProvider(String enquiryId)
    : this._internal(
        (ref) => financialDataByEnquiryId(
          ref as FinancialDataByEnquiryIdRef,
          enquiryId,
        ),
        from: financialDataByEnquiryIdProvider,
        name: r'financialDataByEnquiryIdProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$financialDataByEnquiryIdHash,
        dependencies: FinancialDataByEnquiryIdFamily._dependencies,
        allTransitiveDependencies:
            FinancialDataByEnquiryIdFamily._allTransitiveDependencies,
        enquiryId: enquiryId,
      );

  FinancialDataByEnquiryIdProvider._internal(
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
    Stream<FinancialData?> Function(FinancialDataByEnquiryIdRef provider)
    create,
  ) {
    return ProviderOverride(
      origin: this,
      override: FinancialDataByEnquiryIdProvider._internal(
        (ref) => create(ref as FinancialDataByEnquiryIdRef),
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
  AutoDisposeStreamProviderElement<FinancialData?> createElement() {
    return _FinancialDataByEnquiryIdProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is FinancialDataByEnquiryIdProvider &&
        other.enquiryId == enquiryId;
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
mixin FinancialDataByEnquiryIdRef
    on AutoDisposeStreamProviderRef<FinancialData?> {
  /// The parameter `enquiryId` of this provider.
  String get enquiryId;
}

class _FinancialDataByEnquiryIdProviderElement
    extends AutoDisposeStreamProviderElement<FinancialData?>
    with FinancialDataByEnquiryIdRef {
  _FinancialDataByEnquiryIdProviderElement(super.provider);

  @override
  String get enquiryId =>
      (origin as FinancialDataByEnquiryIdProvider).enquiryId;
}

String _$financialSettingsHash() => r'6e5105e32c584909550eb4dfe6e6b6ab535e582c';

/// See also [financialSettings].
@ProviderFor(financialSettings)
final financialSettingsProvider =
    AutoDisposeStreamProvider<FinancialSettings>.internal(
      financialSettings,
      name: r'financialSettingsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$financialSettingsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FinancialSettingsRef = AutoDisposeStreamProviderRef<FinancialSettings>;
String _$financialSummaryHash() => r'e97374f23bbe3b71cd3b8ddc6f4a57ede649c19b';

/// See also [financialSummary].
@ProviderFor(financialSummary)
const financialSummaryProvider = FinancialSummaryFamily();

/// See also [financialSummary].
class FinancialSummaryFamily extends Family<AsyncValue<FinancialSummary>> {
  /// See also [financialSummary].
  const FinancialSummaryFamily();

  /// See also [financialSummary].
  FinancialSummaryProvider call({
    required DateTime startDate,
    required DateTime endDate,
    String? userId,
  }) {
    return FinancialSummaryProvider(
      startDate: startDate,
      endDate: endDate,
      userId: userId,
    );
  }

  @override
  FinancialSummaryProvider getProviderOverride(
    covariant FinancialSummaryProvider provider,
  ) {
    return call(
      startDate: provider.startDate,
      endDate: provider.endDate,
      userId: provider.userId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'financialSummaryProvider';
}

/// See also [financialSummary].
class FinancialSummaryProvider
    extends AutoDisposeFutureProvider<FinancialSummary> {
  /// See also [financialSummary].
  FinancialSummaryProvider({
    required DateTime startDate,
    required DateTime endDate,
    String? userId,
  }) : this._internal(
         (ref) => financialSummary(
           ref as FinancialSummaryRef,
           startDate: startDate,
           endDate: endDate,
           userId: userId,
         ),
         from: financialSummaryProvider,
         name: r'financialSummaryProvider',
         debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
             ? null
             : _$financialSummaryHash,
         dependencies: FinancialSummaryFamily._dependencies,
         allTransitiveDependencies:
             FinancialSummaryFamily._allTransitiveDependencies,
         startDate: startDate,
         endDate: endDate,
         userId: userId,
       );

  FinancialSummaryProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.startDate,
    required this.endDate,
    required this.userId,
  }) : super.internal();

  final DateTime startDate;
  final DateTime endDate;
  final String? userId;

  @override
  Override overrideWith(
    FutureOr<FinancialSummary> Function(FinancialSummaryRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: FinancialSummaryProvider._internal(
        (ref) => create(ref as FinancialSummaryRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        startDate: startDate,
        endDate: endDate,
        userId: userId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<FinancialSummary> createElement() {
    return _FinancialSummaryProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is FinancialSummaryProvider &&
        other.startDate == startDate &&
        other.endDate == endDate &&
        other.userId == userId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, startDate.hashCode);
    hash = _SystemHash.combine(hash, endDate.hashCode);
    hash = _SystemHash.combine(hash, userId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin FinancialSummaryRef on AutoDisposeFutureProviderRef<FinancialSummary> {
  /// The parameter `startDate` of this provider.
  DateTime get startDate;

  /// The parameter `endDate` of this provider.
  DateTime get endDate;

  /// The parameter `userId` of this provider.
  String? get userId;
}

class _FinancialSummaryProviderElement
    extends AutoDisposeFutureProviderElement<FinancialSummary>
    with FinancialSummaryRef {
  _FinancialSummaryProviderElement(super.provider);

  @override
  DateTime get startDate => (origin as FinancialSummaryProvider).startDate;
  @override
  DateTime get endDate => (origin as FinancialSummaryProvider).endDate;
  @override
  String? get userId => (origin as FinancialSummaryProvider).userId;
}

String _$financialControllerHash() =>
    r'9463d10dcb11d0baf8d292d5b47ffee550201133';

/// See also [FinancialController].
@ProviderFor(FinancialController)
final financialControllerProvider =
    AutoDisposeNotifierProvider<FinancialController, FinancialState>.internal(
      FinancialController.new,
      name: r'financialControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$financialControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$FinancialController = AutoDisposeNotifier<FinancialState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
