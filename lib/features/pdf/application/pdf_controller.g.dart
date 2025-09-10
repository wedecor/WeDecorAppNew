// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pdf_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$pdfDocumentsByEnquiryHash() =>
    r'd08691dcbad7211bcc4052193d2564b4ddd16f20';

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

/// See also [pdfDocumentsByEnquiry].
@ProviderFor(pdfDocumentsByEnquiry)
const pdfDocumentsByEnquiryProvider = PdfDocumentsByEnquiryFamily();

/// See also [pdfDocumentsByEnquiry].
class PdfDocumentsByEnquiryFamily
    extends Family<AsyncValue<List<PdfDocument>>> {
  /// See also [pdfDocumentsByEnquiry].
  const PdfDocumentsByEnquiryFamily();

  /// See also [pdfDocumentsByEnquiry].
  PdfDocumentsByEnquiryProvider call(String enquiryId) {
    return PdfDocumentsByEnquiryProvider(enquiryId);
  }

  @override
  PdfDocumentsByEnquiryProvider getProviderOverride(
    covariant PdfDocumentsByEnquiryProvider provider,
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
  String? get name => r'pdfDocumentsByEnquiryProvider';
}

/// See also [pdfDocumentsByEnquiry].
class PdfDocumentsByEnquiryProvider
    extends AutoDisposeStreamProvider<List<PdfDocument>> {
  /// See also [pdfDocumentsByEnquiry].
  PdfDocumentsByEnquiryProvider(String enquiryId)
    : this._internal(
        (ref) =>
            pdfDocumentsByEnquiry(ref as PdfDocumentsByEnquiryRef, enquiryId),
        from: pdfDocumentsByEnquiryProvider,
        name: r'pdfDocumentsByEnquiryProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$pdfDocumentsByEnquiryHash,
        dependencies: PdfDocumentsByEnquiryFamily._dependencies,
        allTransitiveDependencies:
            PdfDocumentsByEnquiryFamily._allTransitiveDependencies,
        enquiryId: enquiryId,
      );

  PdfDocumentsByEnquiryProvider._internal(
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
    Stream<List<PdfDocument>> Function(PdfDocumentsByEnquiryRef provider)
    create,
  ) {
    return ProviderOverride(
      origin: this,
      override: PdfDocumentsByEnquiryProvider._internal(
        (ref) => create(ref as PdfDocumentsByEnquiryRef),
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
  AutoDisposeStreamProviderElement<List<PdfDocument>> createElement() {
    return _PdfDocumentsByEnquiryProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is PdfDocumentsByEnquiryProvider &&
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
mixin PdfDocumentsByEnquiryRef
    on AutoDisposeStreamProviderRef<List<PdfDocument>> {
  /// The parameter `enquiryId` of this provider.
  String get enquiryId;
}

class _PdfDocumentsByEnquiryProviderElement
    extends AutoDisposeStreamProviderElement<List<PdfDocument>>
    with PdfDocumentsByEnquiryRef {
  _PdfDocumentsByEnquiryProviderElement(super.provider);

  @override
  String get enquiryId => (origin as PdfDocumentsByEnquiryProvider).enquiryId;
}

String _$pdfSettingsHash() => r'11f27acfe0467b4af7779627d4fb8f7e29fc6be3';

/// See also [pdfSettings].
@ProviderFor(pdfSettings)
final pdfSettingsProvider = AutoDisposeStreamProvider<PdfSettings>.internal(
  pdfSettings,
  name: r'pdfSettingsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$pdfSettingsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef PdfSettingsRef = AutoDisposeStreamProviderRef<PdfSettings>;
String _$pdfDocumentsByEnquiryFutureHash() =>
    r'9019457ae119ca1b70a789a8a4e0a1c5b8f83f67';

/// See also [pdfDocumentsByEnquiryFuture].
@ProviderFor(pdfDocumentsByEnquiryFuture)
const pdfDocumentsByEnquiryFutureProvider = PdfDocumentsByEnquiryFutureFamily();

/// See also [pdfDocumentsByEnquiryFuture].
class PdfDocumentsByEnquiryFutureFamily
    extends Family<AsyncValue<List<PdfDocument>>> {
  /// See also [pdfDocumentsByEnquiryFuture].
  const PdfDocumentsByEnquiryFutureFamily();

  /// See also [pdfDocumentsByEnquiryFuture].
  PdfDocumentsByEnquiryFutureProvider call(String enquiryId) {
    return PdfDocumentsByEnquiryFutureProvider(enquiryId);
  }

  @override
  PdfDocumentsByEnquiryFutureProvider getProviderOverride(
    covariant PdfDocumentsByEnquiryFutureProvider provider,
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
  String? get name => r'pdfDocumentsByEnquiryFutureProvider';
}

/// See also [pdfDocumentsByEnquiryFuture].
class PdfDocumentsByEnquiryFutureProvider
    extends AutoDisposeFutureProvider<List<PdfDocument>> {
  /// See also [pdfDocumentsByEnquiryFuture].
  PdfDocumentsByEnquiryFutureProvider(String enquiryId)
    : this._internal(
        (ref) => pdfDocumentsByEnquiryFuture(
          ref as PdfDocumentsByEnquiryFutureRef,
          enquiryId,
        ),
        from: pdfDocumentsByEnquiryFutureProvider,
        name: r'pdfDocumentsByEnquiryFutureProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$pdfDocumentsByEnquiryFutureHash,
        dependencies: PdfDocumentsByEnquiryFutureFamily._dependencies,
        allTransitiveDependencies:
            PdfDocumentsByEnquiryFutureFamily._allTransitiveDependencies,
        enquiryId: enquiryId,
      );

  PdfDocumentsByEnquiryFutureProvider._internal(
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
    FutureOr<List<PdfDocument>> Function(
      PdfDocumentsByEnquiryFutureRef provider,
    )
    create,
  ) {
    return ProviderOverride(
      origin: this,
      override: PdfDocumentsByEnquiryFutureProvider._internal(
        (ref) => create(ref as PdfDocumentsByEnquiryFutureRef),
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
  AutoDisposeFutureProviderElement<List<PdfDocument>> createElement() {
    return _PdfDocumentsByEnquiryFutureProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is PdfDocumentsByEnquiryFutureProvider &&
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
mixin PdfDocumentsByEnquiryFutureRef
    on AutoDisposeFutureProviderRef<List<PdfDocument>> {
  /// The parameter `enquiryId` of this provider.
  String get enquiryId;
}

class _PdfDocumentsByEnquiryFutureProviderElement
    extends AutoDisposeFutureProviderElement<List<PdfDocument>>
    with PdfDocumentsByEnquiryFutureRef {
  _PdfDocumentsByEnquiryFutureProviderElement(super.provider);

  @override
  String get enquiryId =>
      (origin as PdfDocumentsByEnquiryFutureProvider).enquiryId;
}

String _$pdfControllerHash() => r'dcbeee4b2564b49b6af5710eeab71c35e1f6f020';

/// See also [PdfController].
@ProviderFor(PdfController)
final pdfControllerProvider =
    AutoDisposeNotifierProvider<PdfController, PdfState>.internal(
      PdfController.new,
      name: r'pdfControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$pdfControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$PdfController = AutoDisposeNotifier<PdfState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
