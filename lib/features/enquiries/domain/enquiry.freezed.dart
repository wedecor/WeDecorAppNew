// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'enquiry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Enquiry _$EnquiryFromJson(Map<String, dynamic> json) {
  return _Enquiry.fromJson(json);
}

/// @nodoc
mixin _$Enquiry {
  String get id => throw _privateConstructorUsedError;
  String get customerName => throw _privateConstructorUsedError;
  String get customerEmail => throw _privateConstructorUsedError;
  String get customerPhone => throw _privateConstructorUsedError;
  String get eventType => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  DateTime get eventDate => throw _privateConstructorUsedError;
  String get eventLocation => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get assignedTo => throw _privateConstructorUsedError;
  String? get assignedToName => throw _privateConstructorUsedError;
  int get estimatedBudget => throw _privateConstructorUsedError;
  int get actualCost => throw _privateConstructorUsedError;
  bool get isQuoteGenerated => throw _privateConstructorUsedError;
  bool get isInvoiceGenerated => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  String? get createdBy => throw _privateConstructorUsedError;
  String? get createdByName => throw _privateConstructorUsedError;
  String? get source => throw _privateConstructorUsedError;
  String? get location => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this Enquiry to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Enquiry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EnquiryCopyWith<Enquiry> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EnquiryCopyWith<$Res> {
  factory $EnquiryCopyWith(Enquiry value, $Res Function(Enquiry) then) =
      _$EnquiryCopyWithImpl<$Res, Enquiry>;
  @useResult
  $Res call({
    String id,
    String customerName,
    String customerEmail,
    String customerPhone,
    String eventType,
    String status,
    DateTime eventDate,
    String eventLocation,
    String? description,
    String? assignedTo,
    String? assignedToName,
    int estimatedBudget,
    int actualCost,
    bool isQuoteGenerated,
    bool isInvoiceGenerated,
    DateTime createdAt,
    DateTime updatedAt,
    String? createdBy,
    String? createdByName,
    String? source,
    String? location,
    String? notes,
  });
}

/// @nodoc
class _$EnquiryCopyWithImpl<$Res, $Val extends Enquiry>
    implements $EnquiryCopyWith<$Res> {
  _$EnquiryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Enquiry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? customerName = null,
    Object? customerEmail = null,
    Object? customerPhone = null,
    Object? eventType = null,
    Object? status = null,
    Object? eventDate = null,
    Object? eventLocation = null,
    Object? description = freezed,
    Object? assignedTo = freezed,
    Object? assignedToName = freezed,
    Object? estimatedBudget = null,
    Object? actualCost = null,
    Object? isQuoteGenerated = null,
    Object? isInvoiceGenerated = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? createdBy = freezed,
    Object? createdByName = freezed,
    Object? source = freezed,
    Object? location = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            customerName: null == customerName
                ? _value.customerName
                : customerName // ignore: cast_nullable_to_non_nullable
                      as String,
            customerEmail: null == customerEmail
                ? _value.customerEmail
                : customerEmail // ignore: cast_nullable_to_non_nullable
                      as String,
            customerPhone: null == customerPhone
                ? _value.customerPhone
                : customerPhone // ignore: cast_nullable_to_non_nullable
                      as String,
            eventType: null == eventType
                ? _value.eventType
                : eventType // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            eventDate: null == eventDate
                ? _value.eventDate
                : eventDate // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            eventLocation: null == eventLocation
                ? _value.eventLocation
                : eventLocation // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            assignedTo: freezed == assignedTo
                ? _value.assignedTo
                : assignedTo // ignore: cast_nullable_to_non_nullable
                      as String?,
            assignedToName: freezed == assignedToName
                ? _value.assignedToName
                : assignedToName // ignore: cast_nullable_to_non_nullable
                      as String?,
            estimatedBudget: null == estimatedBudget
                ? _value.estimatedBudget
                : estimatedBudget // ignore: cast_nullable_to_non_nullable
                      as int,
            actualCost: null == actualCost
                ? _value.actualCost
                : actualCost // ignore: cast_nullable_to_non_nullable
                      as int,
            isQuoteGenerated: null == isQuoteGenerated
                ? _value.isQuoteGenerated
                : isQuoteGenerated // ignore: cast_nullable_to_non_nullable
                      as bool,
            isInvoiceGenerated: null == isInvoiceGenerated
                ? _value.isInvoiceGenerated
                : isInvoiceGenerated // ignore: cast_nullable_to_non_nullable
                      as bool,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            createdBy: freezed == createdBy
                ? _value.createdBy
                : createdBy // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdByName: freezed == createdByName
                ? _value.createdByName
                : createdByName // ignore: cast_nullable_to_non_nullable
                      as String?,
            source: freezed == source
                ? _value.source
                : source // ignore: cast_nullable_to_non_nullable
                      as String?,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as String?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EnquiryImplCopyWith<$Res> implements $EnquiryCopyWith<$Res> {
  factory _$$EnquiryImplCopyWith(
    _$EnquiryImpl value,
    $Res Function(_$EnquiryImpl) then,
  ) = __$$EnquiryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String customerName,
    String customerEmail,
    String customerPhone,
    String eventType,
    String status,
    DateTime eventDate,
    String eventLocation,
    String? description,
    String? assignedTo,
    String? assignedToName,
    int estimatedBudget,
    int actualCost,
    bool isQuoteGenerated,
    bool isInvoiceGenerated,
    DateTime createdAt,
    DateTime updatedAt,
    String? createdBy,
    String? createdByName,
    String? source,
    String? location,
    String? notes,
  });
}

/// @nodoc
class __$$EnquiryImplCopyWithImpl<$Res>
    extends _$EnquiryCopyWithImpl<$Res, _$EnquiryImpl>
    implements _$$EnquiryImplCopyWith<$Res> {
  __$$EnquiryImplCopyWithImpl(
    _$EnquiryImpl _value,
    $Res Function(_$EnquiryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Enquiry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? customerName = null,
    Object? customerEmail = null,
    Object? customerPhone = null,
    Object? eventType = null,
    Object? status = null,
    Object? eventDate = null,
    Object? eventLocation = null,
    Object? description = freezed,
    Object? assignedTo = freezed,
    Object? assignedToName = freezed,
    Object? estimatedBudget = null,
    Object? actualCost = null,
    Object? isQuoteGenerated = null,
    Object? isInvoiceGenerated = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? createdBy = freezed,
    Object? createdByName = freezed,
    Object? source = freezed,
    Object? location = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _$EnquiryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        customerName: null == customerName
            ? _value.customerName
            : customerName // ignore: cast_nullable_to_non_nullable
                  as String,
        customerEmail: null == customerEmail
            ? _value.customerEmail
            : customerEmail // ignore: cast_nullable_to_non_nullable
                  as String,
        customerPhone: null == customerPhone
            ? _value.customerPhone
            : customerPhone // ignore: cast_nullable_to_non_nullable
                  as String,
        eventType: null == eventType
            ? _value.eventType
            : eventType // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        eventDate: null == eventDate
            ? _value.eventDate
            : eventDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        eventLocation: null == eventLocation
            ? _value.eventLocation
            : eventLocation // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        assignedTo: freezed == assignedTo
            ? _value.assignedTo
            : assignedTo // ignore: cast_nullable_to_non_nullable
                  as String?,
        assignedToName: freezed == assignedToName
            ? _value.assignedToName
            : assignedToName // ignore: cast_nullable_to_non_nullable
                  as String?,
        estimatedBudget: null == estimatedBudget
            ? _value.estimatedBudget
            : estimatedBudget // ignore: cast_nullable_to_non_nullable
                  as int,
        actualCost: null == actualCost
            ? _value.actualCost
            : actualCost // ignore: cast_nullable_to_non_nullable
                  as int,
        isQuoteGenerated: null == isQuoteGenerated
            ? _value.isQuoteGenerated
            : isQuoteGenerated // ignore: cast_nullable_to_non_nullable
                  as bool,
        isInvoiceGenerated: null == isInvoiceGenerated
            ? _value.isInvoiceGenerated
            : isInvoiceGenerated // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        createdBy: freezed == createdBy
            ? _value.createdBy
            : createdBy // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdByName: freezed == createdByName
            ? _value.createdByName
            : createdByName // ignore: cast_nullable_to_non_nullable
                  as String?,
        source: freezed == source
            ? _value.source
            : source // ignore: cast_nullable_to_non_nullable
                  as String?,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EnquiryImpl extends _Enquiry {
  const _$EnquiryImpl({
    required this.id,
    required this.customerName,
    required this.customerEmail,
    required this.customerPhone,
    required this.eventType,
    required this.status,
    required this.eventDate,
    required this.eventLocation,
    this.description,
    this.assignedTo,
    this.assignedToName,
    this.estimatedBudget = 0,
    this.actualCost = 0,
    this.isQuoteGenerated = false,
    this.isInvoiceGenerated = false,
    required this.createdAt,
    required this.updatedAt,
    this.createdBy,
    this.createdByName,
    this.source,
    this.location,
    this.notes,
  }) : super._();

  factory _$EnquiryImpl.fromJson(Map<String, dynamic> json) =>
      _$$EnquiryImplFromJson(json);

  @override
  final String id;
  @override
  final String customerName;
  @override
  final String customerEmail;
  @override
  final String customerPhone;
  @override
  final String eventType;
  @override
  final String status;
  @override
  final DateTime eventDate;
  @override
  final String eventLocation;
  @override
  final String? description;
  @override
  final String? assignedTo;
  @override
  final String? assignedToName;
  @override
  @JsonKey()
  final int estimatedBudget;
  @override
  @JsonKey()
  final int actualCost;
  @override
  @JsonKey()
  final bool isQuoteGenerated;
  @override
  @JsonKey()
  final bool isInvoiceGenerated;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  final String? createdBy;
  @override
  final String? createdByName;
  @override
  final String? source;
  @override
  final String? location;
  @override
  final String? notes;

  @override
  String toString() {
    return 'Enquiry(id: $id, customerName: $customerName, customerEmail: $customerEmail, customerPhone: $customerPhone, eventType: $eventType, status: $status, eventDate: $eventDate, eventLocation: $eventLocation, description: $description, assignedTo: $assignedTo, assignedToName: $assignedToName, estimatedBudget: $estimatedBudget, actualCost: $actualCost, isQuoteGenerated: $isQuoteGenerated, isInvoiceGenerated: $isInvoiceGenerated, createdAt: $createdAt, updatedAt: $updatedAt, createdBy: $createdBy, createdByName: $createdByName, source: $source, location: $location, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EnquiryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.customerName, customerName) ||
                other.customerName == customerName) &&
            (identical(other.customerEmail, customerEmail) ||
                other.customerEmail == customerEmail) &&
            (identical(other.customerPhone, customerPhone) ||
                other.customerPhone == customerPhone) &&
            (identical(other.eventType, eventType) ||
                other.eventType == eventType) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.eventDate, eventDate) ||
                other.eventDate == eventDate) &&
            (identical(other.eventLocation, eventLocation) ||
                other.eventLocation == eventLocation) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.assignedTo, assignedTo) ||
                other.assignedTo == assignedTo) &&
            (identical(other.assignedToName, assignedToName) ||
                other.assignedToName == assignedToName) &&
            (identical(other.estimatedBudget, estimatedBudget) ||
                other.estimatedBudget == estimatedBudget) &&
            (identical(other.actualCost, actualCost) ||
                other.actualCost == actualCost) &&
            (identical(other.isQuoteGenerated, isQuoteGenerated) ||
                other.isQuoteGenerated == isQuoteGenerated) &&
            (identical(other.isInvoiceGenerated, isInvoiceGenerated) ||
                other.isInvoiceGenerated == isInvoiceGenerated) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.createdByName, createdByName) ||
                other.createdByName == createdByName) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    customerName,
    customerEmail,
    customerPhone,
    eventType,
    status,
    eventDate,
    eventLocation,
    description,
    assignedTo,
    assignedToName,
    estimatedBudget,
    actualCost,
    isQuoteGenerated,
    isInvoiceGenerated,
    createdAt,
    updatedAt,
    createdBy,
    createdByName,
    source,
    location,
    notes,
  ]);

  /// Create a copy of Enquiry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EnquiryImplCopyWith<_$EnquiryImpl> get copyWith =>
      __$$EnquiryImplCopyWithImpl<_$EnquiryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EnquiryImplToJson(this);
  }
}

abstract class _Enquiry extends Enquiry {
  const factory _Enquiry({
    required final String id,
    required final String customerName,
    required final String customerEmail,
    required final String customerPhone,
    required final String eventType,
    required final String status,
    required final DateTime eventDate,
    required final String eventLocation,
    final String? description,
    final String? assignedTo,
    final String? assignedToName,
    final int estimatedBudget,
    final int actualCost,
    final bool isQuoteGenerated,
    final bool isInvoiceGenerated,
    required final DateTime createdAt,
    required final DateTime updatedAt,
    final String? createdBy,
    final String? createdByName,
    final String? source,
    final String? location,
    final String? notes,
  }) = _$EnquiryImpl;
  const _Enquiry._() : super._();

  factory _Enquiry.fromJson(Map<String, dynamic> json) = _$EnquiryImpl.fromJson;

  @override
  String get id;
  @override
  String get customerName;
  @override
  String get customerEmail;
  @override
  String get customerPhone;
  @override
  String get eventType;
  @override
  String get status;
  @override
  DateTime get eventDate;
  @override
  String get eventLocation;
  @override
  String? get description;
  @override
  String? get assignedTo;
  @override
  String? get assignedToName;
  @override
  int get estimatedBudget;
  @override
  int get actualCost;
  @override
  bool get isQuoteGenerated;
  @override
  bool get isInvoiceGenerated;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  String? get createdBy;
  @override
  String? get createdByName;
  @override
  String? get source;
  @override
  String? get location;
  @override
  String? get notes;

  /// Create a copy of Enquiry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EnquiryImplCopyWith<_$EnquiryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
