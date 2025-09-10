// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$searchResultsHash() => r'9adbe42a4a6ddd679ff4c74afecb7343ae384250';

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

/// See also [searchResults].
@ProviderFor(searchResults)
const searchResultsProvider = SearchResultsFamily();

/// See also [searchResults].
class SearchResultsFamily extends Family<AsyncValue<List<Enquiry>>> {
  /// See also [searchResults].
  const SearchResultsFamily();

  /// See also [searchResults].
  SearchResultsProvider call(SearchFilters filters) {
    return SearchResultsProvider(filters);
  }

  @override
  SearchResultsProvider getProviderOverride(
    covariant SearchResultsProvider provider,
  ) {
    return call(provider.filters);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'searchResultsProvider';
}

/// See also [searchResults].
class SearchResultsProvider extends AutoDisposeFutureProvider<List<Enquiry>> {
  /// See also [searchResults].
  SearchResultsProvider(SearchFilters filters)
    : this._internal(
        (ref) => searchResults(ref as SearchResultsRef, filters),
        from: searchResultsProvider,
        name: r'searchResultsProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$searchResultsHash,
        dependencies: SearchResultsFamily._dependencies,
        allTransitiveDependencies:
            SearchResultsFamily._allTransitiveDependencies,
        filters: filters,
      );

  SearchResultsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.filters,
  }) : super.internal();

  final SearchFilters filters;

  @override
  Override overrideWith(
    FutureOr<List<Enquiry>> Function(SearchResultsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: SearchResultsProvider._internal(
        (ref) => create(ref as SearchResultsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        filters: filters,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<Enquiry>> createElement() {
    return _SearchResultsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is SearchResultsProvider && other.filters == filters;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, filters.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin SearchResultsRef on AutoDisposeFutureProviderRef<List<Enquiry>> {
  /// The parameter `filters` of this provider.
  SearchFilters get filters;
}

class _SearchResultsProviderElement
    extends AutoDisposeFutureProviderElement<List<Enquiry>>
    with SearchResultsRef {
  _SearchResultsProviderElement(super.provider);

  @override
  SearchFilters get filters => (origin as SearchResultsProvider).filters;
}

String _$searchResultsWithPaginationHash() =>
    r'd0238d45c783b7454956135b083328517d913143';

/// See also [searchResultsWithPagination].
@ProviderFor(searchResultsWithPagination)
const searchResultsWithPaginationProvider = SearchResultsWithPaginationFamily();

/// See also [searchResultsWithPagination].
class SearchResultsWithPaginationFamily
    extends Family<AsyncValue<SearchResult>> {
  /// See also [searchResultsWithPagination].
  const SearchResultsWithPaginationFamily();

  /// See also [searchResultsWithPagination].
  SearchResultsWithPaginationProvider call(SearchFilters filters) {
    return SearchResultsWithPaginationProvider(filters);
  }

  @override
  SearchResultsWithPaginationProvider getProviderOverride(
    covariant SearchResultsWithPaginationProvider provider,
  ) {
    return call(provider.filters);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'searchResultsWithPaginationProvider';
}

/// See also [searchResultsWithPagination].
class SearchResultsWithPaginationProvider
    extends AutoDisposeFutureProvider<SearchResult> {
  /// See also [searchResultsWithPagination].
  SearchResultsWithPaginationProvider(SearchFilters filters)
    : this._internal(
        (ref) => searchResultsWithPagination(
          ref as SearchResultsWithPaginationRef,
          filters,
        ),
        from: searchResultsWithPaginationProvider,
        name: r'searchResultsWithPaginationProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$searchResultsWithPaginationHash,
        dependencies: SearchResultsWithPaginationFamily._dependencies,
        allTransitiveDependencies:
            SearchResultsWithPaginationFamily._allTransitiveDependencies,
        filters: filters,
      );

  SearchResultsWithPaginationProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.filters,
  }) : super.internal();

  final SearchFilters filters;

  @override
  Override overrideWith(
    FutureOr<SearchResult> Function(SearchResultsWithPaginationRef provider)
    create,
  ) {
    return ProviderOverride(
      origin: this,
      override: SearchResultsWithPaginationProvider._internal(
        (ref) => create(ref as SearchResultsWithPaginationRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        filters: filters,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<SearchResult> createElement() {
    return _SearchResultsWithPaginationProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is SearchResultsWithPaginationProvider &&
        other.filters == filters;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, filters.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin SearchResultsWithPaginationRef
    on AutoDisposeFutureProviderRef<SearchResult> {
  /// The parameter `filters` of this provider.
  SearchFilters get filters;
}

class _SearchResultsWithPaginationProviderElement
    extends AutoDisposeFutureProviderElement<SearchResult>
    with SearchResultsWithPaginationRef {
  _SearchResultsWithPaginationProviderElement(super.provider);

  @override
  SearchFilters get filters =>
      (origin as SearchResultsWithPaginationProvider).filters;
}

String _$filterOptionsHash() => r'e5839933f5f5668da9bf02422dd87e1592df6e81';

/// See also [filterOptions].
@ProviderFor(filterOptions)
final filterOptionsProvider =
    AutoDisposeFutureProvider<List<FilterGroup>>.internal(
      filterOptions,
      name: r'filterOptionsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$filterOptionsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FilterOptionsRef = AutoDisposeFutureProviderRef<List<FilterGroup>>;
String _$enquiriesByStatusHash() => r'32ad8c9cd9f730365442239bcaaec950111a0ba2';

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
    extends AutoDisposeFutureProvider<List<Enquiry>> {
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
    FutureOr<List<Enquiry>> Function(EnquiriesByStatusRef provider) create,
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
  AutoDisposeFutureProviderElement<List<Enquiry>> createElement() {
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
mixin EnquiriesByStatusRef on AutoDisposeFutureProviderRef<List<Enquiry>> {
  /// The parameter `status` of this provider.
  String get status;
}

class _EnquiriesByStatusProviderElement
    extends AutoDisposeFutureProviderElement<List<Enquiry>>
    with EnquiriesByStatusRef {
  _EnquiriesByStatusProviderElement(super.provider);

  @override
  String get status => (origin as EnquiriesByStatusProvider).status;
}

String _$enquiriesByEventTypeHash() =>
    r'1196e66b1a14be9d23a216fc2e44577eee226395';

/// See also [enquiriesByEventType].
@ProviderFor(enquiriesByEventType)
const enquiriesByEventTypeProvider = EnquiriesByEventTypeFamily();

/// See also [enquiriesByEventType].
class EnquiriesByEventTypeFamily extends Family<AsyncValue<List<Enquiry>>> {
  /// See also [enquiriesByEventType].
  const EnquiriesByEventTypeFamily();

  /// See also [enquiriesByEventType].
  EnquiriesByEventTypeProvider call(String eventType) {
    return EnquiriesByEventTypeProvider(eventType);
  }

  @override
  EnquiriesByEventTypeProvider getProviderOverride(
    covariant EnquiriesByEventTypeProvider provider,
  ) {
    return call(provider.eventType);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'enquiriesByEventTypeProvider';
}

/// See also [enquiriesByEventType].
class EnquiriesByEventTypeProvider
    extends AutoDisposeFutureProvider<List<Enquiry>> {
  /// See also [enquiriesByEventType].
  EnquiriesByEventTypeProvider(String eventType)
    : this._internal(
        (ref) =>
            enquiriesByEventType(ref as EnquiriesByEventTypeRef, eventType),
        from: enquiriesByEventTypeProvider,
        name: r'enquiriesByEventTypeProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$enquiriesByEventTypeHash,
        dependencies: EnquiriesByEventTypeFamily._dependencies,
        allTransitiveDependencies:
            EnquiriesByEventTypeFamily._allTransitiveDependencies,
        eventType: eventType,
      );

  EnquiriesByEventTypeProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.eventType,
  }) : super.internal();

  final String eventType;

  @override
  Override overrideWith(
    FutureOr<List<Enquiry>> Function(EnquiriesByEventTypeRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: EnquiriesByEventTypeProvider._internal(
        (ref) => create(ref as EnquiriesByEventTypeRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        eventType: eventType,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<Enquiry>> createElement() {
    return _EnquiriesByEventTypeProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is EnquiriesByEventTypeProvider &&
        other.eventType == eventType;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, eventType.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin EnquiriesByEventTypeRef on AutoDisposeFutureProviderRef<List<Enquiry>> {
  /// The parameter `eventType` of this provider.
  String get eventType;
}

class _EnquiriesByEventTypeProviderElement
    extends AutoDisposeFutureProviderElement<List<Enquiry>>
    with EnquiriesByEventTypeRef {
  _EnquiriesByEventTypeProviderElement(super.provider);

  @override
  String get eventType => (origin as EnquiriesByEventTypeProvider).eventType;
}

String _$enquiriesByAssigneeHash() =>
    r'81283a22681853fdf0dcf8809112596400333498';

/// See also [enquiriesByAssignee].
@ProviderFor(enquiriesByAssignee)
const enquiriesByAssigneeProvider = EnquiriesByAssigneeFamily();

/// See also [enquiriesByAssignee].
class EnquiriesByAssigneeFamily extends Family<AsyncValue<List<Enquiry>>> {
  /// See also [enquiriesByAssignee].
  const EnquiriesByAssigneeFamily();

  /// See also [enquiriesByAssignee].
  EnquiriesByAssigneeProvider call(String assignee) {
    return EnquiriesByAssigneeProvider(assignee);
  }

  @override
  EnquiriesByAssigneeProvider getProviderOverride(
    covariant EnquiriesByAssigneeProvider provider,
  ) {
    return call(provider.assignee);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'enquiriesByAssigneeProvider';
}

/// See also [enquiriesByAssignee].
class EnquiriesByAssigneeProvider
    extends AutoDisposeFutureProvider<List<Enquiry>> {
  /// See also [enquiriesByAssignee].
  EnquiriesByAssigneeProvider(String assignee)
    : this._internal(
        (ref) => enquiriesByAssignee(ref as EnquiriesByAssigneeRef, assignee),
        from: enquiriesByAssigneeProvider,
        name: r'enquiriesByAssigneeProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$enquiriesByAssigneeHash,
        dependencies: EnquiriesByAssigneeFamily._dependencies,
        allTransitiveDependencies:
            EnquiriesByAssigneeFamily._allTransitiveDependencies,
        assignee: assignee,
      );

  EnquiriesByAssigneeProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.assignee,
  }) : super.internal();

  final String assignee;

  @override
  Override overrideWith(
    FutureOr<List<Enquiry>> Function(EnquiriesByAssigneeRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: EnquiriesByAssigneeProvider._internal(
        (ref) => create(ref as EnquiriesByAssigneeRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        assignee: assignee,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<Enquiry>> createElement() {
    return _EnquiriesByAssigneeProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is EnquiriesByAssigneeProvider && other.assignee == assignee;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, assignee.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin EnquiriesByAssigneeRef on AutoDisposeFutureProviderRef<List<Enquiry>> {
  /// The parameter `assignee` of this provider.
  String get assignee;
}

class _EnquiriesByAssigneeProviderElement
    extends AutoDisposeFutureProviderElement<List<Enquiry>>
    with EnquiriesByAssigneeRef {
  _EnquiriesByAssigneeProviderElement(super.provider);

  @override
  String get assignee => (origin as EnquiriesByAssigneeProvider).assignee;
}

String _$searchControllerHash() => r'c824a861ea43687b9ebfe8d1863c1b517de73df3';

/// See also [SearchController].
@ProviderFor(SearchController)
final searchControllerProvider =
    AutoDisposeNotifierProvider<SearchController, SearchState>.internal(
      SearchController.new,
      name: r'searchControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$searchControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$SearchController = AutoDisposeNotifier<SearchState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
