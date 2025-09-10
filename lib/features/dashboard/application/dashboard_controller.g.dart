// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$dashboardDataHash() => r'ce6fc63e6fdfc0e2918e6d2e656bc78879005414';

/// See also [dashboardData].
@ProviderFor(dashboardData)
final dashboardDataProvider = AutoDisposeFutureProvider<DashboardData>.internal(
  dashboardData,
  name: r'dashboardDataProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$dashboardDataHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef DashboardDataRef = AutoDisposeFutureProviderRef<DashboardData>;
String _$enquiryTrendHash() => r'696eee88cd75dbb5a286e09287036a3f6c07840a';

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

/// See also [enquiryTrend].
@ProviderFor(enquiryTrend)
const enquiryTrendProvider = EnquiryTrendFamily();

/// See also [enquiryTrend].
class EnquiryTrendFamily extends Family<AsyncValue<List<DailyEnquiryCount>>> {
  /// See also [enquiryTrend].
  const EnquiryTrendFamily();

  /// See also [enquiryTrend].
  EnquiryTrendProvider call({
    required int days,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return EnquiryTrendProvider(
      days: days,
      startDate: startDate,
      endDate: endDate,
    );
  }

  @override
  EnquiryTrendProvider getProviderOverride(
    covariant EnquiryTrendProvider provider,
  ) {
    return call(
      days: provider.days,
      startDate: provider.startDate,
      endDate: provider.endDate,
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
  String? get name => r'enquiryTrendProvider';
}

/// See also [enquiryTrend].
class EnquiryTrendProvider
    extends AutoDisposeFutureProvider<List<DailyEnquiryCount>> {
  /// See also [enquiryTrend].
  EnquiryTrendProvider({
    required int days,
    DateTime? startDate,
    DateTime? endDate,
  }) : this._internal(
         (ref) => enquiryTrend(
           ref as EnquiryTrendRef,
           days: days,
           startDate: startDate,
           endDate: endDate,
         ),
         from: enquiryTrendProvider,
         name: r'enquiryTrendProvider',
         debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
             ? null
             : _$enquiryTrendHash,
         dependencies: EnquiryTrendFamily._dependencies,
         allTransitiveDependencies:
             EnquiryTrendFamily._allTransitiveDependencies,
         days: days,
         startDate: startDate,
         endDate: endDate,
       );

  EnquiryTrendProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.days,
    required this.startDate,
    required this.endDate,
  }) : super.internal();

  final int days;
  final DateTime? startDate;
  final DateTime? endDate;

  @override
  Override overrideWith(
    FutureOr<List<DailyEnquiryCount>> Function(EnquiryTrendRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: EnquiryTrendProvider._internal(
        (ref) => create(ref as EnquiryTrendRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        days: days,
        startDate: startDate,
        endDate: endDate,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<DailyEnquiryCount>> createElement() {
    return _EnquiryTrendProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is EnquiryTrendProvider &&
        other.days == days &&
        other.startDate == startDate &&
        other.endDate == endDate;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, days.hashCode);
    hash = _SystemHash.combine(hash, startDate.hashCode);
    hash = _SystemHash.combine(hash, endDate.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin EnquiryTrendRef on AutoDisposeFutureProviderRef<List<DailyEnquiryCount>> {
  /// The parameter `days` of this provider.
  int get days;

  /// The parameter `startDate` of this provider.
  DateTime? get startDate;

  /// The parameter `endDate` of this provider.
  DateTime? get endDate;
}

class _EnquiryTrendProviderElement
    extends AutoDisposeFutureProviderElement<List<DailyEnquiryCount>>
    with EnquiryTrendRef {
  _EnquiryTrendProviderElement(super.provider);

  @override
  int get days => (origin as EnquiryTrendProvider).days;
  @override
  DateTime? get startDate => (origin as EnquiryTrendProvider).startDate;
  @override
  DateTime? get endDate => (origin as EnquiryTrendProvider).endDate;
}

String _$dashboardKpisHash() => r'd4dc74a5367fab72ff91b2fafc7b6fea93a78081';

/// See also [dashboardKpis].
@ProviderFor(dashboardKpis)
final dashboardKpisProvider = AutoDisposeFutureProvider<DashboardKpis>.internal(
  dashboardKpis,
  name: r'dashboardKpisProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$dashboardKpisHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef DashboardKpisRef = AutoDisposeFutureProviderRef<DashboardKpis>;
String _$weeklyTrendHash() => r'ce5e70afb3e0560c668bb751461d5021f36b07a8';

/// See also [weeklyTrend].
@ProviderFor(weeklyTrend)
final weeklyTrendProvider =
    AutoDisposeFutureProvider<List<DailyEnquiryCount>>.internal(
      weeklyTrend,
      name: r'weeklyTrendProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$weeklyTrendHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef WeeklyTrendRef = AutoDisposeFutureProviderRef<List<DailyEnquiryCount>>;
String _$topEventTypesHash() => r'e81b25cda1c6f7bdfcda2ffd679757bc7cb1c511';

/// See also [topEventTypes].
@ProviderFor(topEventTypes)
final topEventTypesProvider =
    AutoDisposeFutureProvider<List<EventTypeCount>>.internal(
      topEventTypes,
      name: r'topEventTypesProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$topEventTypesHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef TopEventTypesRef = AutoDisposeFutureProviderRef<List<EventTypeCount>>;
String _$dashboardControllerHash() =>
    r'dd7f04ea979a91613750fe4d570658e6fd413738';

/// See also [DashboardController].
@ProviderFor(DashboardController)
final dashboardControllerProvider =
    AutoDisposeAsyncNotifierProvider<
      DashboardController,
      DashboardData
    >.internal(
      DashboardController.new,
      name: r'dashboardControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$dashboardControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$DashboardController = AutoDisposeAsyncNotifier<DashboardData>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
