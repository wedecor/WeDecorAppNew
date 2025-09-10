// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'financial_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

FinancialData _$FinancialDataFromJson(Map<String, dynamic> json) {
  return _FinancialData.fromJson(json);
}

/// @nodoc
mixin _$FinancialData {
  String get id => throw _privateConstructorUsedError;
  String get enquiryId => throw _privateConstructorUsedError;
  double get subtotal => throw _privateConstructorUsedError;
  double get discountAmount => throw _privateConstructorUsedError;
  double get discountPercentage => throw _privateConstructorUsedError;
  double get gstAmount => throw _privateConstructorUsedError;
  double get gstPercentage => throw _privateConstructorUsedError;
  double get totalAmount => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  String? get createdBy => throw _privateConstructorUsedError;
  String? get updatedBy => throw _privateConstructorUsedError;

  /// Serializes this FinancialData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FinancialData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FinancialDataCopyWith<FinancialData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FinancialDataCopyWith<$Res> {
  factory $FinancialDataCopyWith(
    FinancialData value,
    $Res Function(FinancialData) then,
  ) = _$FinancialDataCopyWithImpl<$Res, FinancialData>;
  @useResult
  $Res call({
    String id,
    String enquiryId,
    double subtotal,
    double discountAmount,
    double discountPercentage,
    double gstAmount,
    double gstPercentage,
    double totalAmount,
    String currency,
    DateTime createdAt,
    DateTime updatedAt,
    String? notes,
    String? createdBy,
    String? updatedBy,
  });
}

/// @nodoc
class _$FinancialDataCopyWithImpl<$Res, $Val extends FinancialData>
    implements $FinancialDataCopyWith<$Res> {
  _$FinancialDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FinancialData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? enquiryId = null,
    Object? subtotal = null,
    Object? discountAmount = null,
    Object? discountPercentage = null,
    Object? gstAmount = null,
    Object? gstPercentage = null,
    Object? totalAmount = null,
    Object? currency = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? notes = freezed,
    Object? createdBy = freezed,
    Object? updatedBy = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            enquiryId: null == enquiryId
                ? _value.enquiryId
                : enquiryId // ignore: cast_nullable_to_non_nullable
                      as String,
            subtotal: null == subtotal
                ? _value.subtotal
                : subtotal // ignore: cast_nullable_to_non_nullable
                      as double,
            discountAmount: null == discountAmount
                ? _value.discountAmount
                : discountAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            discountPercentage: null == discountPercentage
                ? _value.discountPercentage
                : discountPercentage // ignore: cast_nullable_to_non_nullable
                      as double,
            gstAmount: null == gstAmount
                ? _value.gstAmount
                : gstAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            gstPercentage: null == gstPercentage
                ? _value.gstPercentage
                : gstPercentage // ignore: cast_nullable_to_non_nullable
                      as double,
            totalAmount: null == totalAmount
                ? _value.totalAmount
                : totalAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdBy: freezed == createdBy
                ? _value.createdBy
                : createdBy // ignore: cast_nullable_to_non_nullable
                      as String?,
            updatedBy: freezed == updatedBy
                ? _value.updatedBy
                : updatedBy // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FinancialDataImplCopyWith<$Res>
    implements $FinancialDataCopyWith<$Res> {
  factory _$$FinancialDataImplCopyWith(
    _$FinancialDataImpl value,
    $Res Function(_$FinancialDataImpl) then,
  ) = __$$FinancialDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String enquiryId,
    double subtotal,
    double discountAmount,
    double discountPercentage,
    double gstAmount,
    double gstPercentage,
    double totalAmount,
    String currency,
    DateTime createdAt,
    DateTime updatedAt,
    String? notes,
    String? createdBy,
    String? updatedBy,
  });
}

/// @nodoc
class __$$FinancialDataImplCopyWithImpl<$Res>
    extends _$FinancialDataCopyWithImpl<$Res, _$FinancialDataImpl>
    implements _$$FinancialDataImplCopyWith<$Res> {
  __$$FinancialDataImplCopyWithImpl(
    _$FinancialDataImpl _value,
    $Res Function(_$FinancialDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FinancialData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? enquiryId = null,
    Object? subtotal = null,
    Object? discountAmount = null,
    Object? discountPercentage = null,
    Object? gstAmount = null,
    Object? gstPercentage = null,
    Object? totalAmount = null,
    Object? currency = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? notes = freezed,
    Object? createdBy = freezed,
    Object? updatedBy = freezed,
  }) {
    return _then(
      _$FinancialDataImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        enquiryId: null == enquiryId
            ? _value.enquiryId
            : enquiryId // ignore: cast_nullable_to_non_nullable
                  as String,
        subtotal: null == subtotal
            ? _value.subtotal
            : subtotal // ignore: cast_nullable_to_non_nullable
                  as double,
        discountAmount: null == discountAmount
            ? _value.discountAmount
            : discountAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        discountPercentage: null == discountPercentage
            ? _value.discountPercentage
            : discountPercentage // ignore: cast_nullable_to_non_nullable
                  as double,
        gstAmount: null == gstAmount
            ? _value.gstAmount
            : gstAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        gstPercentage: null == gstPercentage
            ? _value.gstPercentage
            : gstPercentage // ignore: cast_nullable_to_non_nullable
                  as double,
        totalAmount: null == totalAmount
            ? _value.totalAmount
            : totalAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdBy: freezed == createdBy
            ? _value.createdBy
            : createdBy // ignore: cast_nullable_to_non_nullable
                  as String?,
        updatedBy: freezed == updatedBy
            ? _value.updatedBy
            : updatedBy // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FinancialDataImpl extends _FinancialData {
  const _$FinancialDataImpl({
    required this.id,
    required this.enquiryId,
    required this.subtotal,
    required this.discountAmount,
    required this.discountPercentage,
    required this.gstAmount,
    required this.gstPercentage,
    required this.totalAmount,
    required this.currency,
    required this.createdAt,
    required this.updatedAt,
    this.notes,
    this.createdBy,
    this.updatedBy,
  }) : super._();

  factory _$FinancialDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$FinancialDataImplFromJson(json);

  @override
  final String id;
  @override
  final String enquiryId;
  @override
  final double subtotal;
  @override
  final double discountAmount;
  @override
  final double discountPercentage;
  @override
  final double gstAmount;
  @override
  final double gstPercentage;
  @override
  final double totalAmount;
  @override
  final String currency;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  final String? notes;
  @override
  final String? createdBy;
  @override
  final String? updatedBy;

  @override
  String toString() {
    return 'FinancialData(id: $id, enquiryId: $enquiryId, subtotal: $subtotal, discountAmount: $discountAmount, discountPercentage: $discountPercentage, gstAmount: $gstAmount, gstPercentage: $gstPercentage, totalAmount: $totalAmount, currency: $currency, createdAt: $createdAt, updatedAt: $updatedAt, notes: $notes, createdBy: $createdBy, updatedBy: $updatedBy)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FinancialDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.enquiryId, enquiryId) ||
                other.enquiryId == enquiryId) &&
            (identical(other.subtotal, subtotal) ||
                other.subtotal == subtotal) &&
            (identical(other.discountAmount, discountAmount) ||
                other.discountAmount == discountAmount) &&
            (identical(other.discountPercentage, discountPercentage) ||
                other.discountPercentage == discountPercentage) &&
            (identical(other.gstAmount, gstAmount) ||
                other.gstAmount == gstAmount) &&
            (identical(other.gstPercentage, gstPercentage) ||
                other.gstPercentage == gstPercentage) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.updatedBy, updatedBy) ||
                other.updatedBy == updatedBy));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    enquiryId,
    subtotal,
    discountAmount,
    discountPercentage,
    gstAmount,
    gstPercentage,
    totalAmount,
    currency,
    createdAt,
    updatedAt,
    notes,
    createdBy,
    updatedBy,
  );

  /// Create a copy of FinancialData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FinancialDataImplCopyWith<_$FinancialDataImpl> get copyWith =>
      __$$FinancialDataImplCopyWithImpl<_$FinancialDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FinancialDataImplToJson(this);
  }
}

abstract class _FinancialData extends FinancialData {
  const factory _FinancialData({
    required final String id,
    required final String enquiryId,
    required final double subtotal,
    required final double discountAmount,
    required final double discountPercentage,
    required final double gstAmount,
    required final double gstPercentage,
    required final double totalAmount,
    required final String currency,
    required final DateTime createdAt,
    required final DateTime updatedAt,
    final String? notes,
    final String? createdBy,
    final String? updatedBy,
  }) = _$FinancialDataImpl;
  const _FinancialData._() : super._();

  factory _FinancialData.fromJson(Map<String, dynamic> json) =
      _$FinancialDataImpl.fromJson;

  @override
  String get id;
  @override
  String get enquiryId;
  @override
  double get subtotal;
  @override
  double get discountAmount;
  @override
  double get discountPercentage;
  @override
  double get gstAmount;
  @override
  double get gstPercentage;
  @override
  double get totalAmount;
  @override
  String get currency;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  String? get notes;
  @override
  String? get createdBy;
  @override
  String? get updatedBy;

  /// Create a copy of FinancialData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FinancialDataImplCopyWith<_$FinancialDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FinancialSummary _$FinancialSummaryFromJson(Map<String, dynamic> json) {
  return _FinancialSummary.fromJson(json);
}

/// @nodoc
mixin _$FinancialSummary {
  double get totalSubtotal => throw _privateConstructorUsedError;
  double get totalDiscount => throw _privateConstructorUsedError;
  double get totalGst => throw _privateConstructorUsedError;
  double get totalAmount => throw _privateConstructorUsedError;
  int get enquiryCount => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  DateTime get periodStart => throw _privateConstructorUsedError;
  DateTime get periodEnd => throw _privateConstructorUsedError;

  /// Serializes this FinancialSummary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FinancialSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FinancialSummaryCopyWith<FinancialSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FinancialSummaryCopyWith<$Res> {
  factory $FinancialSummaryCopyWith(
    FinancialSummary value,
    $Res Function(FinancialSummary) then,
  ) = _$FinancialSummaryCopyWithImpl<$Res, FinancialSummary>;
  @useResult
  $Res call({
    double totalSubtotal,
    double totalDiscount,
    double totalGst,
    double totalAmount,
    int enquiryCount,
    String currency,
    DateTime periodStart,
    DateTime periodEnd,
  });
}

/// @nodoc
class _$FinancialSummaryCopyWithImpl<$Res, $Val extends FinancialSummary>
    implements $FinancialSummaryCopyWith<$Res> {
  _$FinancialSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FinancialSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalSubtotal = null,
    Object? totalDiscount = null,
    Object? totalGst = null,
    Object? totalAmount = null,
    Object? enquiryCount = null,
    Object? currency = null,
    Object? periodStart = null,
    Object? periodEnd = null,
  }) {
    return _then(
      _value.copyWith(
            totalSubtotal: null == totalSubtotal
                ? _value.totalSubtotal
                : totalSubtotal // ignore: cast_nullable_to_non_nullable
                      as double,
            totalDiscount: null == totalDiscount
                ? _value.totalDiscount
                : totalDiscount // ignore: cast_nullable_to_non_nullable
                      as double,
            totalGst: null == totalGst
                ? _value.totalGst
                : totalGst // ignore: cast_nullable_to_non_nullable
                      as double,
            totalAmount: null == totalAmount
                ? _value.totalAmount
                : totalAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            enquiryCount: null == enquiryCount
                ? _value.enquiryCount
                : enquiryCount // ignore: cast_nullable_to_non_nullable
                      as int,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            periodStart: null == periodStart
                ? _value.periodStart
                : periodStart // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            periodEnd: null == periodEnd
                ? _value.periodEnd
                : periodEnd // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FinancialSummaryImplCopyWith<$Res>
    implements $FinancialSummaryCopyWith<$Res> {
  factory _$$FinancialSummaryImplCopyWith(
    _$FinancialSummaryImpl value,
    $Res Function(_$FinancialSummaryImpl) then,
  ) = __$$FinancialSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    double totalSubtotal,
    double totalDiscount,
    double totalGst,
    double totalAmount,
    int enquiryCount,
    String currency,
    DateTime periodStart,
    DateTime periodEnd,
  });
}

/// @nodoc
class __$$FinancialSummaryImplCopyWithImpl<$Res>
    extends _$FinancialSummaryCopyWithImpl<$Res, _$FinancialSummaryImpl>
    implements _$$FinancialSummaryImplCopyWith<$Res> {
  __$$FinancialSummaryImplCopyWithImpl(
    _$FinancialSummaryImpl _value,
    $Res Function(_$FinancialSummaryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FinancialSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalSubtotal = null,
    Object? totalDiscount = null,
    Object? totalGst = null,
    Object? totalAmount = null,
    Object? enquiryCount = null,
    Object? currency = null,
    Object? periodStart = null,
    Object? periodEnd = null,
  }) {
    return _then(
      _$FinancialSummaryImpl(
        totalSubtotal: null == totalSubtotal
            ? _value.totalSubtotal
            : totalSubtotal // ignore: cast_nullable_to_non_nullable
                  as double,
        totalDiscount: null == totalDiscount
            ? _value.totalDiscount
            : totalDiscount // ignore: cast_nullable_to_non_nullable
                  as double,
        totalGst: null == totalGst
            ? _value.totalGst
            : totalGst // ignore: cast_nullable_to_non_nullable
                  as double,
        totalAmount: null == totalAmount
            ? _value.totalAmount
            : totalAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        enquiryCount: null == enquiryCount
            ? _value.enquiryCount
            : enquiryCount // ignore: cast_nullable_to_non_nullable
                  as int,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        periodStart: null == periodStart
            ? _value.periodStart
            : periodStart // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        periodEnd: null == periodEnd
            ? _value.periodEnd
            : periodEnd // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FinancialSummaryImpl extends _FinancialSummary {
  const _$FinancialSummaryImpl({
    required this.totalSubtotal,
    required this.totalDiscount,
    required this.totalGst,
    required this.totalAmount,
    required this.enquiryCount,
    required this.currency,
    required this.periodStart,
    required this.periodEnd,
  }) : super._();

  factory _$FinancialSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$FinancialSummaryImplFromJson(json);

  @override
  final double totalSubtotal;
  @override
  final double totalDiscount;
  @override
  final double totalGst;
  @override
  final double totalAmount;
  @override
  final int enquiryCount;
  @override
  final String currency;
  @override
  final DateTime periodStart;
  @override
  final DateTime periodEnd;

  @override
  String toString() {
    return 'FinancialSummary(totalSubtotal: $totalSubtotal, totalDiscount: $totalDiscount, totalGst: $totalGst, totalAmount: $totalAmount, enquiryCount: $enquiryCount, currency: $currency, periodStart: $periodStart, periodEnd: $periodEnd)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FinancialSummaryImpl &&
            (identical(other.totalSubtotal, totalSubtotal) ||
                other.totalSubtotal == totalSubtotal) &&
            (identical(other.totalDiscount, totalDiscount) ||
                other.totalDiscount == totalDiscount) &&
            (identical(other.totalGst, totalGst) ||
                other.totalGst == totalGst) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.enquiryCount, enquiryCount) ||
                other.enquiryCount == enquiryCount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.periodStart, periodStart) ||
                other.periodStart == periodStart) &&
            (identical(other.periodEnd, periodEnd) ||
                other.periodEnd == periodEnd));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    totalSubtotal,
    totalDiscount,
    totalGst,
    totalAmount,
    enquiryCount,
    currency,
    periodStart,
    periodEnd,
  );

  /// Create a copy of FinancialSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FinancialSummaryImplCopyWith<_$FinancialSummaryImpl> get copyWith =>
      __$$FinancialSummaryImplCopyWithImpl<_$FinancialSummaryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FinancialSummaryImplToJson(this);
  }
}

abstract class _FinancialSummary extends FinancialSummary {
  const factory _FinancialSummary({
    required final double totalSubtotal,
    required final double totalDiscount,
    required final double totalGst,
    required final double totalAmount,
    required final int enquiryCount,
    required final String currency,
    required final DateTime periodStart,
    required final DateTime periodEnd,
  }) = _$FinancialSummaryImpl;
  const _FinancialSummary._() : super._();

  factory _FinancialSummary.fromJson(Map<String, dynamic> json) =
      _$FinancialSummaryImpl.fromJson;

  @override
  double get totalSubtotal;
  @override
  double get totalDiscount;
  @override
  double get totalGst;
  @override
  double get totalAmount;
  @override
  int get enquiryCount;
  @override
  String get currency;
  @override
  DateTime get periodStart;
  @override
  DateTime get periodEnd;

  /// Create a copy of FinancialSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FinancialSummaryImplCopyWith<_$FinancialSummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FinancialSettings _$FinancialSettingsFromJson(Map<String, dynamic> json) {
  return _FinancialSettings.fromJson(json);
}

/// @nodoc
mixin _$FinancialSettings {
  String get id => throw _privateConstructorUsedError;
  double get defaultGstPercentage => throw _privateConstructorUsedError;
  String get defaultCurrency => throw _privateConstructorUsedError;
  bool get gstEnabled => throw _privateConstructorUsedError;
  bool get discountEnabled => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  String? get updatedBy => throw _privateConstructorUsedError;

  /// Serializes this FinancialSettings to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FinancialSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FinancialSettingsCopyWith<FinancialSettings> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FinancialSettingsCopyWith<$Res> {
  factory $FinancialSettingsCopyWith(
    FinancialSettings value,
    $Res Function(FinancialSettings) then,
  ) = _$FinancialSettingsCopyWithImpl<$Res, FinancialSettings>;
  @useResult
  $Res call({
    String id,
    double defaultGstPercentage,
    String defaultCurrency,
    bool gstEnabled,
    bool discountEnabled,
    DateTime createdAt,
    DateTime updatedAt,
    String? updatedBy,
  });
}

/// @nodoc
class _$FinancialSettingsCopyWithImpl<$Res, $Val extends FinancialSettings>
    implements $FinancialSettingsCopyWith<$Res> {
  _$FinancialSettingsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FinancialSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? defaultGstPercentage = null,
    Object? defaultCurrency = null,
    Object? gstEnabled = null,
    Object? discountEnabled = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? updatedBy = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            defaultGstPercentage: null == defaultGstPercentage
                ? _value.defaultGstPercentage
                : defaultGstPercentage // ignore: cast_nullable_to_non_nullable
                      as double,
            defaultCurrency: null == defaultCurrency
                ? _value.defaultCurrency
                : defaultCurrency // ignore: cast_nullable_to_non_nullable
                      as String,
            gstEnabled: null == gstEnabled
                ? _value.gstEnabled
                : gstEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            discountEnabled: null == discountEnabled
                ? _value.discountEnabled
                : discountEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedBy: freezed == updatedBy
                ? _value.updatedBy
                : updatedBy // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FinancialSettingsImplCopyWith<$Res>
    implements $FinancialSettingsCopyWith<$Res> {
  factory _$$FinancialSettingsImplCopyWith(
    _$FinancialSettingsImpl value,
    $Res Function(_$FinancialSettingsImpl) then,
  ) = __$$FinancialSettingsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    double defaultGstPercentage,
    String defaultCurrency,
    bool gstEnabled,
    bool discountEnabled,
    DateTime createdAt,
    DateTime updatedAt,
    String? updatedBy,
  });
}

/// @nodoc
class __$$FinancialSettingsImplCopyWithImpl<$Res>
    extends _$FinancialSettingsCopyWithImpl<$Res, _$FinancialSettingsImpl>
    implements _$$FinancialSettingsImplCopyWith<$Res> {
  __$$FinancialSettingsImplCopyWithImpl(
    _$FinancialSettingsImpl _value,
    $Res Function(_$FinancialSettingsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FinancialSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? defaultGstPercentage = null,
    Object? defaultCurrency = null,
    Object? gstEnabled = null,
    Object? discountEnabled = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? updatedBy = freezed,
  }) {
    return _then(
      _$FinancialSettingsImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        defaultGstPercentage: null == defaultGstPercentage
            ? _value.defaultGstPercentage
            : defaultGstPercentage // ignore: cast_nullable_to_non_nullable
                  as double,
        defaultCurrency: null == defaultCurrency
            ? _value.defaultCurrency
            : defaultCurrency // ignore: cast_nullable_to_non_nullable
                  as String,
        gstEnabled: null == gstEnabled
            ? _value.gstEnabled
            : gstEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        discountEnabled: null == discountEnabled
            ? _value.discountEnabled
            : discountEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedBy: freezed == updatedBy
            ? _value.updatedBy
            : updatedBy // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FinancialSettingsImpl extends _FinancialSettings {
  const _$FinancialSettingsImpl({
    required this.id,
    required this.defaultGstPercentage,
    required this.defaultCurrency,
    required this.gstEnabled,
    required this.discountEnabled,
    required this.createdAt,
    required this.updatedAt,
    this.updatedBy,
  }) : super._();

  factory _$FinancialSettingsImpl.fromJson(Map<String, dynamic> json) =>
      _$$FinancialSettingsImplFromJson(json);

  @override
  final String id;
  @override
  final double defaultGstPercentage;
  @override
  final String defaultCurrency;
  @override
  final bool gstEnabled;
  @override
  final bool discountEnabled;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  final String? updatedBy;

  @override
  String toString() {
    return 'FinancialSettings(id: $id, defaultGstPercentage: $defaultGstPercentage, defaultCurrency: $defaultCurrency, gstEnabled: $gstEnabled, discountEnabled: $discountEnabled, createdAt: $createdAt, updatedAt: $updatedAt, updatedBy: $updatedBy)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FinancialSettingsImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.defaultGstPercentage, defaultGstPercentage) ||
                other.defaultGstPercentage == defaultGstPercentage) &&
            (identical(other.defaultCurrency, defaultCurrency) ||
                other.defaultCurrency == defaultCurrency) &&
            (identical(other.gstEnabled, gstEnabled) ||
                other.gstEnabled == gstEnabled) &&
            (identical(other.discountEnabled, discountEnabled) ||
                other.discountEnabled == discountEnabled) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.updatedBy, updatedBy) ||
                other.updatedBy == updatedBy));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    defaultGstPercentage,
    defaultCurrency,
    gstEnabled,
    discountEnabled,
    createdAt,
    updatedAt,
    updatedBy,
  );

  /// Create a copy of FinancialSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FinancialSettingsImplCopyWith<_$FinancialSettingsImpl> get copyWith =>
      __$$FinancialSettingsImplCopyWithImpl<_$FinancialSettingsImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FinancialSettingsImplToJson(this);
  }
}

abstract class _FinancialSettings extends FinancialSettings {
  const factory _FinancialSettings({
    required final String id,
    required final double defaultGstPercentage,
    required final String defaultCurrency,
    required final bool gstEnabled,
    required final bool discountEnabled,
    required final DateTime createdAt,
    required final DateTime updatedAt,
    final String? updatedBy,
  }) = _$FinancialSettingsImpl;
  const _FinancialSettings._() : super._();

  factory _FinancialSettings.fromJson(Map<String, dynamic> json) =
      _$FinancialSettingsImpl.fromJson;

  @override
  String get id;
  @override
  double get defaultGstPercentage;
  @override
  String get defaultCurrency;
  @override
  bool get gstEnabled;
  @override
  bool get discountEnabled;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  String? get updatedBy;

  /// Create a copy of FinancialSettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FinancialSettingsImplCopyWith<_$FinancialSettingsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

EstimateBadge _$EstimateBadgeFromJson(Map<String, dynamic> json) {
  return _EstimateBadge.fromJson(json);
}

/// @nodoc
mixin _$EstimateBadge {
  String get text => throw _privateConstructorUsedError;
  EstimateType get type => throw _privateConstructorUsedError;
  String get color => throw _privateConstructorUsedError;

  /// Serializes this EstimateBadge to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EstimateBadge
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EstimateBadgeCopyWith<EstimateBadge> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EstimateBadgeCopyWith<$Res> {
  factory $EstimateBadgeCopyWith(
    EstimateBadge value,
    $Res Function(EstimateBadge) then,
  ) = _$EstimateBadgeCopyWithImpl<$Res, EstimateBadge>;
  @useResult
  $Res call({String text, EstimateType type, String color});
}

/// @nodoc
class _$EstimateBadgeCopyWithImpl<$Res, $Val extends EstimateBadge>
    implements $EstimateBadgeCopyWith<$Res> {
  _$EstimateBadgeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EstimateBadge
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? text = null, Object? type = null, Object? color = null}) {
    return _then(
      _value.copyWith(
            text: null == text
                ? _value.text
                : text // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as EstimateType,
            color: null == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EstimateBadgeImplCopyWith<$Res>
    implements $EstimateBadgeCopyWith<$Res> {
  factory _$$EstimateBadgeImplCopyWith(
    _$EstimateBadgeImpl value,
    $Res Function(_$EstimateBadgeImpl) then,
  ) = __$$EstimateBadgeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String text, EstimateType type, String color});
}

/// @nodoc
class __$$EstimateBadgeImplCopyWithImpl<$Res>
    extends _$EstimateBadgeCopyWithImpl<$Res, _$EstimateBadgeImpl>
    implements _$$EstimateBadgeImplCopyWith<$Res> {
  __$$EstimateBadgeImplCopyWithImpl(
    _$EstimateBadgeImpl _value,
    $Res Function(_$EstimateBadgeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EstimateBadge
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? text = null, Object? type = null, Object? color = null}) {
    return _then(
      _$EstimateBadgeImpl(
        text: null == text
            ? _value.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as EstimateType,
        color: null == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EstimateBadgeImpl extends _EstimateBadge {
  const _$EstimateBadgeImpl({
    required this.text,
    required this.type,
    required this.color,
  }) : super._();

  factory _$EstimateBadgeImpl.fromJson(Map<String, dynamic> json) =>
      _$$EstimateBadgeImplFromJson(json);

  @override
  final String text;
  @override
  final EstimateType type;
  @override
  final String color;

  @override
  String toString() {
    return 'EstimateBadge(text: $text, type: $type, color: $color)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EstimateBadgeImpl &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.color, color) || other.color == color));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, text, type, color);

  /// Create a copy of EstimateBadge
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EstimateBadgeImplCopyWith<_$EstimateBadgeImpl> get copyWith =>
      __$$EstimateBadgeImplCopyWithImpl<_$EstimateBadgeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EstimateBadgeImplToJson(this);
  }
}

abstract class _EstimateBadge extends EstimateBadge {
  const factory _EstimateBadge({
    required final String text,
    required final EstimateType type,
    required final String color,
  }) = _$EstimateBadgeImpl;
  const _EstimateBadge._() : super._();

  factory _EstimateBadge.fromJson(Map<String, dynamic> json) =
      _$EstimateBadgeImpl.fromJson;

  @override
  String get text;
  @override
  EstimateType get type;
  @override
  String get color;

  /// Create a copy of EstimateBadge
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EstimateBadgeImplCopyWith<_$EstimateBadgeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
