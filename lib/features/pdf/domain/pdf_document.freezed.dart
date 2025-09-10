// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pdf_document.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PdfDocument _$PdfDocumentFromJson(Map<String, dynamic> json) {
  return _PdfDocument.fromJson(json);
}

/// @nodoc
mixin _$PdfDocument {
  String get id => throw _privateConstructorUsedError;
  String get enquiryId => throw _privateConstructorUsedError;
  PdfDocumentType get type => throw _privateConstructorUsedError;
  String get documentNumber => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  PdfStatus get status => throw _privateConstructorUsedError;
  String get filePath => throw _privateConstructorUsedError;
  int get fileSize => throw _privateConstructorUsedError;
  String get mimeType => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  String? get createdBy => throw _privateConstructorUsedError;
  String? get updatedBy => throw _privateConstructorUsedError;
  Map<String, dynamic>? get metadata => throw _privateConstructorUsedError;

  /// Serializes this PdfDocument to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PdfDocument
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PdfDocumentCopyWith<PdfDocument> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PdfDocumentCopyWith<$Res> {
  factory $PdfDocumentCopyWith(
    PdfDocument value,
    $Res Function(PdfDocument) then,
  ) = _$PdfDocumentCopyWithImpl<$Res, PdfDocument>;
  @useResult
  $Res call({
    String id,
    String enquiryId,
    PdfDocumentType type,
    String documentNumber,
    DateTime createdAt,
    DateTime updatedAt,
    PdfStatus status,
    String filePath,
    int fileSize,
    String mimeType,
    String? notes,
    String? createdBy,
    String? updatedBy,
    Map<String, dynamic>? metadata,
  });
}

/// @nodoc
class _$PdfDocumentCopyWithImpl<$Res, $Val extends PdfDocument>
    implements $PdfDocumentCopyWith<$Res> {
  _$PdfDocumentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PdfDocument
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? enquiryId = null,
    Object? type = null,
    Object? documentNumber = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? status = null,
    Object? filePath = null,
    Object? fileSize = null,
    Object? mimeType = null,
    Object? notes = freezed,
    Object? createdBy = freezed,
    Object? updatedBy = freezed,
    Object? metadata = freezed,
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
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as PdfDocumentType,
            documentNumber: null == documentNumber
                ? _value.documentNumber
                : documentNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as PdfStatus,
            filePath: null == filePath
                ? _value.filePath
                : filePath // ignore: cast_nullable_to_non_nullable
                      as String,
            fileSize: null == fileSize
                ? _value.fileSize
                : fileSize // ignore: cast_nullable_to_non_nullable
                      as int,
            mimeType: null == mimeType
                ? _value.mimeType
                : mimeType // ignore: cast_nullable_to_non_nullable
                      as String,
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
            metadata: freezed == metadata
                ? _value.metadata
                : metadata // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PdfDocumentImplCopyWith<$Res>
    implements $PdfDocumentCopyWith<$Res> {
  factory _$$PdfDocumentImplCopyWith(
    _$PdfDocumentImpl value,
    $Res Function(_$PdfDocumentImpl) then,
  ) = __$$PdfDocumentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String enquiryId,
    PdfDocumentType type,
    String documentNumber,
    DateTime createdAt,
    DateTime updatedAt,
    PdfStatus status,
    String filePath,
    int fileSize,
    String mimeType,
    String? notes,
    String? createdBy,
    String? updatedBy,
    Map<String, dynamic>? metadata,
  });
}

/// @nodoc
class __$$PdfDocumentImplCopyWithImpl<$Res>
    extends _$PdfDocumentCopyWithImpl<$Res, _$PdfDocumentImpl>
    implements _$$PdfDocumentImplCopyWith<$Res> {
  __$$PdfDocumentImplCopyWithImpl(
    _$PdfDocumentImpl _value,
    $Res Function(_$PdfDocumentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PdfDocument
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? enquiryId = null,
    Object? type = null,
    Object? documentNumber = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? status = null,
    Object? filePath = null,
    Object? fileSize = null,
    Object? mimeType = null,
    Object? notes = freezed,
    Object? createdBy = freezed,
    Object? updatedBy = freezed,
    Object? metadata = freezed,
  }) {
    return _then(
      _$PdfDocumentImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        enquiryId: null == enquiryId
            ? _value.enquiryId
            : enquiryId // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as PdfDocumentType,
        documentNumber: null == documentNumber
            ? _value.documentNumber
            : documentNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as PdfStatus,
        filePath: null == filePath
            ? _value.filePath
            : filePath // ignore: cast_nullable_to_non_nullable
                  as String,
        fileSize: null == fileSize
            ? _value.fileSize
            : fileSize // ignore: cast_nullable_to_non_nullable
                  as int,
        mimeType: null == mimeType
            ? _value.mimeType
            : mimeType // ignore: cast_nullable_to_non_nullable
                  as String,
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
        metadata: freezed == metadata
            ? _value._metadata
            : metadata // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PdfDocumentImpl extends _PdfDocument {
  const _$PdfDocumentImpl({
    required this.id,
    required this.enquiryId,
    required this.type,
    required this.documentNumber,
    required this.createdAt,
    required this.updatedAt,
    required this.status,
    required this.filePath,
    required this.fileSize,
    required this.mimeType,
    this.notes,
    this.createdBy,
    this.updatedBy,
    final Map<String, dynamic>? metadata,
  }) : _metadata = metadata,
       super._();

  factory _$PdfDocumentImpl.fromJson(Map<String, dynamic> json) =>
      _$$PdfDocumentImplFromJson(json);

  @override
  final String id;
  @override
  final String enquiryId;
  @override
  final PdfDocumentType type;
  @override
  final String documentNumber;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  final PdfStatus status;
  @override
  final String filePath;
  @override
  final int fileSize;
  @override
  final String mimeType;
  @override
  final String? notes;
  @override
  final String? createdBy;
  @override
  final String? updatedBy;
  final Map<String, dynamic>? _metadata;
  @override
  Map<String, dynamic>? get metadata {
    final value = _metadata;
    if (value == null) return null;
    if (_metadata is EqualUnmodifiableMapView) return _metadata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'PdfDocument(id: $id, enquiryId: $enquiryId, type: $type, documentNumber: $documentNumber, createdAt: $createdAt, updatedAt: $updatedAt, status: $status, filePath: $filePath, fileSize: $fileSize, mimeType: $mimeType, notes: $notes, createdBy: $createdBy, updatedBy: $updatedBy, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PdfDocumentImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.enquiryId, enquiryId) ||
                other.enquiryId == enquiryId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.documentNumber, documentNumber) ||
                other.documentNumber == documentNumber) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.filePath, filePath) ||
                other.filePath == filePath) &&
            (identical(other.fileSize, fileSize) ||
                other.fileSize == fileSize) &&
            (identical(other.mimeType, mimeType) ||
                other.mimeType == mimeType) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.updatedBy, updatedBy) ||
                other.updatedBy == updatedBy) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    enquiryId,
    type,
    documentNumber,
    createdAt,
    updatedAt,
    status,
    filePath,
    fileSize,
    mimeType,
    notes,
    createdBy,
    updatedBy,
    const DeepCollectionEquality().hash(_metadata),
  );

  /// Create a copy of PdfDocument
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PdfDocumentImplCopyWith<_$PdfDocumentImpl> get copyWith =>
      __$$PdfDocumentImplCopyWithImpl<_$PdfDocumentImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PdfDocumentImplToJson(this);
  }
}

abstract class _PdfDocument extends PdfDocument {
  const factory _PdfDocument({
    required final String id,
    required final String enquiryId,
    required final PdfDocumentType type,
    required final String documentNumber,
    required final DateTime createdAt,
    required final DateTime updatedAt,
    required final PdfStatus status,
    required final String filePath,
    required final int fileSize,
    required final String mimeType,
    final String? notes,
    final String? createdBy,
    final String? updatedBy,
    final Map<String, dynamic>? metadata,
  }) = _$PdfDocumentImpl;
  const _PdfDocument._() : super._();

  factory _PdfDocument.fromJson(Map<String, dynamic> json) =
      _$PdfDocumentImpl.fromJson;

  @override
  String get id;
  @override
  String get enquiryId;
  @override
  PdfDocumentType get type;
  @override
  String get documentNumber;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  PdfStatus get status;
  @override
  String get filePath;
  @override
  int get fileSize;
  @override
  String get mimeType;
  @override
  String? get notes;
  @override
  String? get createdBy;
  @override
  String? get updatedBy;
  @override
  Map<String, dynamic>? get metadata;

  /// Create a copy of PdfDocument
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PdfDocumentImplCopyWith<_$PdfDocumentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PdfTemplate _$PdfTemplateFromJson(Map<String, dynamic> json) {
  return _PdfTemplate.fromJson(json);
}

/// @nodoc
mixin _$PdfTemplate {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  PdfDocumentType get type => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  bool get isDefault => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get createdBy => throw _privateConstructorUsedError;
  String? get updatedBy => throw _privateConstructorUsedError;

  /// Serializes this PdfTemplate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PdfTemplate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PdfTemplateCopyWith<PdfTemplate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PdfTemplateCopyWith<$Res> {
  factory $PdfTemplateCopyWith(
    PdfTemplate value,
    $Res Function(PdfTemplate) then,
  ) = _$PdfTemplateCopyWithImpl<$Res, PdfTemplate>;
  @useResult
  $Res call({
    String id,
    String name,
    PdfDocumentType type,
    String content,
    bool isDefault,
    DateTime createdAt,
    DateTime updatedAt,
    String? description,
    String? createdBy,
    String? updatedBy,
  });
}

/// @nodoc
class _$PdfTemplateCopyWithImpl<$Res, $Val extends PdfTemplate>
    implements $PdfTemplateCopyWith<$Res> {
  _$PdfTemplateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PdfTemplate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? content = null,
    Object? isDefault = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? description = freezed,
    Object? createdBy = freezed,
    Object? updatedBy = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as PdfDocumentType,
            content: null == content
                ? _value.content
                : content // ignore: cast_nullable_to_non_nullable
                      as String,
            isDefault: null == isDefault
                ? _value.isDefault
                : isDefault // ignore: cast_nullable_to_non_nullable
                      as bool,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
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
abstract class _$$PdfTemplateImplCopyWith<$Res>
    implements $PdfTemplateCopyWith<$Res> {
  factory _$$PdfTemplateImplCopyWith(
    _$PdfTemplateImpl value,
    $Res Function(_$PdfTemplateImpl) then,
  ) = __$$PdfTemplateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    PdfDocumentType type,
    String content,
    bool isDefault,
    DateTime createdAt,
    DateTime updatedAt,
    String? description,
    String? createdBy,
    String? updatedBy,
  });
}

/// @nodoc
class __$$PdfTemplateImplCopyWithImpl<$Res>
    extends _$PdfTemplateCopyWithImpl<$Res, _$PdfTemplateImpl>
    implements _$$PdfTemplateImplCopyWith<$Res> {
  __$$PdfTemplateImplCopyWithImpl(
    _$PdfTemplateImpl _value,
    $Res Function(_$PdfTemplateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PdfTemplate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? content = null,
    Object? isDefault = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? description = freezed,
    Object? createdBy = freezed,
    Object? updatedBy = freezed,
  }) {
    return _then(
      _$PdfTemplateImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as PdfDocumentType,
        content: null == content
            ? _value.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String,
        isDefault: null == isDefault
            ? _value.isDefault
            : isDefault // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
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
class _$PdfTemplateImpl extends _PdfTemplate {
  const _$PdfTemplateImpl({
    required this.id,
    required this.name,
    required this.type,
    required this.content,
    required this.isDefault,
    required this.createdAt,
    required this.updatedAt,
    this.description,
    this.createdBy,
    this.updatedBy,
  }) : super._();

  factory _$PdfTemplateImpl.fromJson(Map<String, dynamic> json) =>
      _$$PdfTemplateImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final PdfDocumentType type;
  @override
  final String content;
  @override
  final bool isDefault;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  final String? description;
  @override
  final String? createdBy;
  @override
  final String? updatedBy;

  @override
  String toString() {
    return 'PdfTemplate(id: $id, name: $name, type: $type, content: $content, isDefault: $isDefault, createdAt: $createdAt, updatedAt: $updatedAt, description: $description, createdBy: $createdBy, updatedBy: $updatedBy)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PdfTemplateImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.description, description) ||
                other.description == description) &&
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
    name,
    type,
    content,
    isDefault,
    createdAt,
    updatedAt,
    description,
    createdBy,
    updatedBy,
  );

  /// Create a copy of PdfTemplate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PdfTemplateImplCopyWith<_$PdfTemplateImpl> get copyWith =>
      __$$PdfTemplateImplCopyWithImpl<_$PdfTemplateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PdfTemplateImplToJson(this);
  }
}

abstract class _PdfTemplate extends PdfTemplate {
  const factory _PdfTemplate({
    required final String id,
    required final String name,
    required final PdfDocumentType type,
    required final String content,
    required final bool isDefault,
    required final DateTime createdAt,
    required final DateTime updatedAt,
    final String? description,
    final String? createdBy,
    final String? updatedBy,
  }) = _$PdfTemplateImpl;
  const _PdfTemplate._() : super._();

  factory _PdfTemplate.fromJson(Map<String, dynamic> json) =
      _$PdfTemplateImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  PdfDocumentType get type;
  @override
  String get content;
  @override
  bool get isDefault;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  String? get description;
  @override
  String? get createdBy;
  @override
  String? get updatedBy;

  /// Create a copy of PdfTemplate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PdfTemplateImplCopyWith<_$PdfTemplateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PdfSettings _$PdfSettingsFromJson(Map<String, dynamic> json) {
  return _PdfSettings.fromJson(json);
}

/// @nodoc
mixin _$PdfSettings {
  String get id => throw _privateConstructorUsedError;
  String get companyName => throw _privateConstructorUsedError;
  String get companyAddress => throw _privateConstructorUsedError;
  String get companyPhone => throw _privateConstructorUsedError;
  String get companyEmail => throw _privateConstructorUsedError;
  String get companyWebsite => throw _privateConstructorUsedError;
  String get companyLogo => throw _privateConstructorUsedError;
  String get quotePrefix => throw _privateConstructorUsedError;
  String get invoicePrefix => throw _privateConstructorUsedError;
  int get nextQuoteNumber => throw _privateConstructorUsedError;
  int get nextInvoiceNumber => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  double get gstPercentage => throw _privateConstructorUsedError;
  bool get gstEnabled => throw _privateConstructorUsedError;
  String get gstNumber => throw _privateConstructorUsedError;
  String get abnNumber => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  String? get updatedBy => throw _privateConstructorUsedError;

  /// Serializes this PdfSettings to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PdfSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PdfSettingsCopyWith<PdfSettings> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PdfSettingsCopyWith<$Res> {
  factory $PdfSettingsCopyWith(
    PdfSettings value,
    $Res Function(PdfSettings) then,
  ) = _$PdfSettingsCopyWithImpl<$Res, PdfSettings>;
  @useResult
  $Res call({
    String id,
    String companyName,
    String companyAddress,
    String companyPhone,
    String companyEmail,
    String companyWebsite,
    String companyLogo,
    String quotePrefix,
    String invoicePrefix,
    int nextQuoteNumber,
    int nextInvoiceNumber,
    String currency,
    double gstPercentage,
    bool gstEnabled,
    String gstNumber,
    String abnNumber,
    DateTime createdAt,
    DateTime updatedAt,
    String? updatedBy,
  });
}

/// @nodoc
class _$PdfSettingsCopyWithImpl<$Res, $Val extends PdfSettings>
    implements $PdfSettingsCopyWith<$Res> {
  _$PdfSettingsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PdfSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? companyName = null,
    Object? companyAddress = null,
    Object? companyPhone = null,
    Object? companyEmail = null,
    Object? companyWebsite = null,
    Object? companyLogo = null,
    Object? quotePrefix = null,
    Object? invoicePrefix = null,
    Object? nextQuoteNumber = null,
    Object? nextInvoiceNumber = null,
    Object? currency = null,
    Object? gstPercentage = null,
    Object? gstEnabled = null,
    Object? gstNumber = null,
    Object? abnNumber = null,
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
            companyName: null == companyName
                ? _value.companyName
                : companyName // ignore: cast_nullable_to_non_nullable
                      as String,
            companyAddress: null == companyAddress
                ? _value.companyAddress
                : companyAddress // ignore: cast_nullable_to_non_nullable
                      as String,
            companyPhone: null == companyPhone
                ? _value.companyPhone
                : companyPhone // ignore: cast_nullable_to_non_nullable
                      as String,
            companyEmail: null == companyEmail
                ? _value.companyEmail
                : companyEmail // ignore: cast_nullable_to_non_nullable
                      as String,
            companyWebsite: null == companyWebsite
                ? _value.companyWebsite
                : companyWebsite // ignore: cast_nullable_to_non_nullable
                      as String,
            companyLogo: null == companyLogo
                ? _value.companyLogo
                : companyLogo // ignore: cast_nullable_to_non_nullable
                      as String,
            quotePrefix: null == quotePrefix
                ? _value.quotePrefix
                : quotePrefix // ignore: cast_nullable_to_non_nullable
                      as String,
            invoicePrefix: null == invoicePrefix
                ? _value.invoicePrefix
                : invoicePrefix // ignore: cast_nullable_to_non_nullable
                      as String,
            nextQuoteNumber: null == nextQuoteNumber
                ? _value.nextQuoteNumber
                : nextQuoteNumber // ignore: cast_nullable_to_non_nullable
                      as int,
            nextInvoiceNumber: null == nextInvoiceNumber
                ? _value.nextInvoiceNumber
                : nextInvoiceNumber // ignore: cast_nullable_to_non_nullable
                      as int,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            gstPercentage: null == gstPercentage
                ? _value.gstPercentage
                : gstPercentage // ignore: cast_nullable_to_non_nullable
                      as double,
            gstEnabled: null == gstEnabled
                ? _value.gstEnabled
                : gstEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            gstNumber: null == gstNumber
                ? _value.gstNumber
                : gstNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            abnNumber: null == abnNumber
                ? _value.abnNumber
                : abnNumber // ignore: cast_nullable_to_non_nullable
                      as String,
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
abstract class _$$PdfSettingsImplCopyWith<$Res>
    implements $PdfSettingsCopyWith<$Res> {
  factory _$$PdfSettingsImplCopyWith(
    _$PdfSettingsImpl value,
    $Res Function(_$PdfSettingsImpl) then,
  ) = __$$PdfSettingsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String companyName,
    String companyAddress,
    String companyPhone,
    String companyEmail,
    String companyWebsite,
    String companyLogo,
    String quotePrefix,
    String invoicePrefix,
    int nextQuoteNumber,
    int nextInvoiceNumber,
    String currency,
    double gstPercentage,
    bool gstEnabled,
    String gstNumber,
    String abnNumber,
    DateTime createdAt,
    DateTime updatedAt,
    String? updatedBy,
  });
}

/// @nodoc
class __$$PdfSettingsImplCopyWithImpl<$Res>
    extends _$PdfSettingsCopyWithImpl<$Res, _$PdfSettingsImpl>
    implements _$$PdfSettingsImplCopyWith<$Res> {
  __$$PdfSettingsImplCopyWithImpl(
    _$PdfSettingsImpl _value,
    $Res Function(_$PdfSettingsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PdfSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? companyName = null,
    Object? companyAddress = null,
    Object? companyPhone = null,
    Object? companyEmail = null,
    Object? companyWebsite = null,
    Object? companyLogo = null,
    Object? quotePrefix = null,
    Object? invoicePrefix = null,
    Object? nextQuoteNumber = null,
    Object? nextInvoiceNumber = null,
    Object? currency = null,
    Object? gstPercentage = null,
    Object? gstEnabled = null,
    Object? gstNumber = null,
    Object? abnNumber = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? updatedBy = freezed,
  }) {
    return _then(
      _$PdfSettingsImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        companyName: null == companyName
            ? _value.companyName
            : companyName // ignore: cast_nullable_to_non_nullable
                  as String,
        companyAddress: null == companyAddress
            ? _value.companyAddress
            : companyAddress // ignore: cast_nullable_to_non_nullable
                  as String,
        companyPhone: null == companyPhone
            ? _value.companyPhone
            : companyPhone // ignore: cast_nullable_to_non_nullable
                  as String,
        companyEmail: null == companyEmail
            ? _value.companyEmail
            : companyEmail // ignore: cast_nullable_to_non_nullable
                  as String,
        companyWebsite: null == companyWebsite
            ? _value.companyWebsite
            : companyWebsite // ignore: cast_nullable_to_non_nullable
                  as String,
        companyLogo: null == companyLogo
            ? _value.companyLogo
            : companyLogo // ignore: cast_nullable_to_non_nullable
                  as String,
        quotePrefix: null == quotePrefix
            ? _value.quotePrefix
            : quotePrefix // ignore: cast_nullable_to_non_nullable
                  as String,
        invoicePrefix: null == invoicePrefix
            ? _value.invoicePrefix
            : invoicePrefix // ignore: cast_nullable_to_non_nullable
                  as String,
        nextQuoteNumber: null == nextQuoteNumber
            ? _value.nextQuoteNumber
            : nextQuoteNumber // ignore: cast_nullable_to_non_nullable
                  as int,
        nextInvoiceNumber: null == nextInvoiceNumber
            ? _value.nextInvoiceNumber
            : nextInvoiceNumber // ignore: cast_nullable_to_non_nullable
                  as int,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        gstPercentage: null == gstPercentage
            ? _value.gstPercentage
            : gstPercentage // ignore: cast_nullable_to_non_nullable
                  as double,
        gstEnabled: null == gstEnabled
            ? _value.gstEnabled
            : gstEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        gstNumber: null == gstNumber
            ? _value.gstNumber
            : gstNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        abnNumber: null == abnNumber
            ? _value.abnNumber
            : abnNumber // ignore: cast_nullable_to_non_nullable
                  as String,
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
class _$PdfSettingsImpl extends _PdfSettings {
  const _$PdfSettingsImpl({
    required this.id,
    required this.companyName,
    required this.companyAddress,
    required this.companyPhone,
    required this.companyEmail,
    required this.companyWebsite,
    required this.companyLogo,
    required this.quotePrefix,
    required this.invoicePrefix,
    required this.nextQuoteNumber,
    required this.nextInvoiceNumber,
    required this.currency,
    required this.gstPercentage,
    required this.gstEnabled,
    required this.gstNumber,
    required this.abnNumber,
    required this.createdAt,
    required this.updatedAt,
    this.updatedBy,
  }) : super._();

  factory _$PdfSettingsImpl.fromJson(Map<String, dynamic> json) =>
      _$$PdfSettingsImplFromJson(json);

  @override
  final String id;
  @override
  final String companyName;
  @override
  final String companyAddress;
  @override
  final String companyPhone;
  @override
  final String companyEmail;
  @override
  final String companyWebsite;
  @override
  final String companyLogo;
  @override
  final String quotePrefix;
  @override
  final String invoicePrefix;
  @override
  final int nextQuoteNumber;
  @override
  final int nextInvoiceNumber;
  @override
  final String currency;
  @override
  final double gstPercentage;
  @override
  final bool gstEnabled;
  @override
  final String gstNumber;
  @override
  final String abnNumber;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  final String? updatedBy;

  @override
  String toString() {
    return 'PdfSettings(id: $id, companyName: $companyName, companyAddress: $companyAddress, companyPhone: $companyPhone, companyEmail: $companyEmail, companyWebsite: $companyWebsite, companyLogo: $companyLogo, quotePrefix: $quotePrefix, invoicePrefix: $invoicePrefix, nextQuoteNumber: $nextQuoteNumber, nextInvoiceNumber: $nextInvoiceNumber, currency: $currency, gstPercentage: $gstPercentage, gstEnabled: $gstEnabled, gstNumber: $gstNumber, abnNumber: $abnNumber, createdAt: $createdAt, updatedAt: $updatedAt, updatedBy: $updatedBy)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PdfSettingsImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.companyName, companyName) ||
                other.companyName == companyName) &&
            (identical(other.companyAddress, companyAddress) ||
                other.companyAddress == companyAddress) &&
            (identical(other.companyPhone, companyPhone) ||
                other.companyPhone == companyPhone) &&
            (identical(other.companyEmail, companyEmail) ||
                other.companyEmail == companyEmail) &&
            (identical(other.companyWebsite, companyWebsite) ||
                other.companyWebsite == companyWebsite) &&
            (identical(other.companyLogo, companyLogo) ||
                other.companyLogo == companyLogo) &&
            (identical(other.quotePrefix, quotePrefix) ||
                other.quotePrefix == quotePrefix) &&
            (identical(other.invoicePrefix, invoicePrefix) ||
                other.invoicePrefix == invoicePrefix) &&
            (identical(other.nextQuoteNumber, nextQuoteNumber) ||
                other.nextQuoteNumber == nextQuoteNumber) &&
            (identical(other.nextInvoiceNumber, nextInvoiceNumber) ||
                other.nextInvoiceNumber == nextInvoiceNumber) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.gstPercentage, gstPercentage) ||
                other.gstPercentage == gstPercentage) &&
            (identical(other.gstEnabled, gstEnabled) ||
                other.gstEnabled == gstEnabled) &&
            (identical(other.gstNumber, gstNumber) ||
                other.gstNumber == gstNumber) &&
            (identical(other.abnNumber, abnNumber) ||
                other.abnNumber == abnNumber) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.updatedBy, updatedBy) ||
                other.updatedBy == updatedBy));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    companyName,
    companyAddress,
    companyPhone,
    companyEmail,
    companyWebsite,
    companyLogo,
    quotePrefix,
    invoicePrefix,
    nextQuoteNumber,
    nextInvoiceNumber,
    currency,
    gstPercentage,
    gstEnabled,
    gstNumber,
    abnNumber,
    createdAt,
    updatedAt,
    updatedBy,
  ]);

  /// Create a copy of PdfSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PdfSettingsImplCopyWith<_$PdfSettingsImpl> get copyWith =>
      __$$PdfSettingsImplCopyWithImpl<_$PdfSettingsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PdfSettingsImplToJson(this);
  }
}

abstract class _PdfSettings extends PdfSettings {
  const factory _PdfSettings({
    required final String id,
    required final String companyName,
    required final String companyAddress,
    required final String companyPhone,
    required final String companyEmail,
    required final String companyWebsite,
    required final String companyLogo,
    required final String quotePrefix,
    required final String invoicePrefix,
    required final int nextQuoteNumber,
    required final int nextInvoiceNumber,
    required final String currency,
    required final double gstPercentage,
    required final bool gstEnabled,
    required final String gstNumber,
    required final String abnNumber,
    required final DateTime createdAt,
    required final DateTime updatedAt,
    final String? updatedBy,
  }) = _$PdfSettingsImpl;
  const _PdfSettings._() : super._();

  factory _PdfSettings.fromJson(Map<String, dynamic> json) =
      _$PdfSettingsImpl.fromJson;

  @override
  String get id;
  @override
  String get companyName;
  @override
  String get companyAddress;
  @override
  String get companyPhone;
  @override
  String get companyEmail;
  @override
  String get companyWebsite;
  @override
  String get companyLogo;
  @override
  String get quotePrefix;
  @override
  String get invoicePrefix;
  @override
  int get nextQuoteNumber;
  @override
  int get nextInvoiceNumber;
  @override
  String get currency;
  @override
  double get gstPercentage;
  @override
  bool get gstEnabled;
  @override
  String get gstNumber;
  @override
  String get abnNumber;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  String? get updatedBy;

  /// Create a copy of PdfSettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PdfSettingsImplCopyWith<_$PdfSettingsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PdfGenerationRequest _$PdfGenerationRequestFromJson(Map<String, dynamic> json) {
  return _PdfGenerationRequest.fromJson(json);
}

/// @nodoc
mixin _$PdfGenerationRequest {
  String get enquiryId => throw _privateConstructorUsedError;
  PdfDocumentType get type => throw _privateConstructorUsedError;
  String get customerName => throw _privateConstructorUsedError;
  String get customerEmail => throw _privateConstructorUsedError;
  String get customerPhone => throw _privateConstructorUsedError;
  String get customerAddress => throw _privateConstructorUsedError;
  String get eventType => throw _privateConstructorUsedError;
  String get eventDate => throw _privateConstructorUsedError;
  String get eventLocation => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  double get subtotal => throw _privateConstructorUsedError;
  double get discountAmount => throw _privateConstructorUsedError;
  double get discountPercentage => throw _privateConstructorUsedError;
  double get gstAmount => throw _privateConstructorUsedError;
  double get gstPercentage => throw _privateConstructorUsedError;
  double get totalAmount => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  String? get terms => throw _privateConstructorUsedError;
  String? get validUntil => throw _privateConstructorUsedError;
  Map<String, dynamic>? get customFields => throw _privateConstructorUsedError;

  /// Serializes this PdfGenerationRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PdfGenerationRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PdfGenerationRequestCopyWith<PdfGenerationRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PdfGenerationRequestCopyWith<$Res> {
  factory $PdfGenerationRequestCopyWith(
    PdfGenerationRequest value,
    $Res Function(PdfGenerationRequest) then,
  ) = _$PdfGenerationRequestCopyWithImpl<$Res, PdfGenerationRequest>;
  @useResult
  $Res call({
    String enquiryId,
    PdfDocumentType type,
    String customerName,
    String customerEmail,
    String customerPhone,
    String customerAddress,
    String eventType,
    String eventDate,
    String eventLocation,
    String description,
    double subtotal,
    double discountAmount,
    double discountPercentage,
    double gstAmount,
    double gstPercentage,
    double totalAmount,
    String currency,
    String? notes,
    String? terms,
    String? validUntil,
    Map<String, dynamic>? customFields,
  });
}

/// @nodoc
class _$PdfGenerationRequestCopyWithImpl<
  $Res,
  $Val extends PdfGenerationRequest
>
    implements $PdfGenerationRequestCopyWith<$Res> {
  _$PdfGenerationRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PdfGenerationRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? enquiryId = null,
    Object? type = null,
    Object? customerName = null,
    Object? customerEmail = null,
    Object? customerPhone = null,
    Object? customerAddress = null,
    Object? eventType = null,
    Object? eventDate = null,
    Object? eventLocation = null,
    Object? description = null,
    Object? subtotal = null,
    Object? discountAmount = null,
    Object? discountPercentage = null,
    Object? gstAmount = null,
    Object? gstPercentage = null,
    Object? totalAmount = null,
    Object? currency = null,
    Object? notes = freezed,
    Object? terms = freezed,
    Object? validUntil = freezed,
    Object? customFields = freezed,
  }) {
    return _then(
      _value.copyWith(
            enquiryId: null == enquiryId
                ? _value.enquiryId
                : enquiryId // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as PdfDocumentType,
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
            customerAddress: null == customerAddress
                ? _value.customerAddress
                : customerAddress // ignore: cast_nullable_to_non_nullable
                      as String,
            eventType: null == eventType
                ? _value.eventType
                : eventType // ignore: cast_nullable_to_non_nullable
                      as String,
            eventDate: null == eventDate
                ? _value.eventDate
                : eventDate // ignore: cast_nullable_to_non_nullable
                      as String,
            eventLocation: null == eventLocation
                ? _value.eventLocation
                : eventLocation // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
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
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            terms: freezed == terms
                ? _value.terms
                : terms // ignore: cast_nullable_to_non_nullable
                      as String?,
            validUntil: freezed == validUntil
                ? _value.validUntil
                : validUntil // ignore: cast_nullable_to_non_nullable
                      as String?,
            customFields: freezed == customFields
                ? _value.customFields
                : customFields // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PdfGenerationRequestImplCopyWith<$Res>
    implements $PdfGenerationRequestCopyWith<$Res> {
  factory _$$PdfGenerationRequestImplCopyWith(
    _$PdfGenerationRequestImpl value,
    $Res Function(_$PdfGenerationRequestImpl) then,
  ) = __$$PdfGenerationRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String enquiryId,
    PdfDocumentType type,
    String customerName,
    String customerEmail,
    String customerPhone,
    String customerAddress,
    String eventType,
    String eventDate,
    String eventLocation,
    String description,
    double subtotal,
    double discountAmount,
    double discountPercentage,
    double gstAmount,
    double gstPercentage,
    double totalAmount,
    String currency,
    String? notes,
    String? terms,
    String? validUntil,
    Map<String, dynamic>? customFields,
  });
}

/// @nodoc
class __$$PdfGenerationRequestImplCopyWithImpl<$Res>
    extends _$PdfGenerationRequestCopyWithImpl<$Res, _$PdfGenerationRequestImpl>
    implements _$$PdfGenerationRequestImplCopyWith<$Res> {
  __$$PdfGenerationRequestImplCopyWithImpl(
    _$PdfGenerationRequestImpl _value,
    $Res Function(_$PdfGenerationRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PdfGenerationRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? enquiryId = null,
    Object? type = null,
    Object? customerName = null,
    Object? customerEmail = null,
    Object? customerPhone = null,
    Object? customerAddress = null,
    Object? eventType = null,
    Object? eventDate = null,
    Object? eventLocation = null,
    Object? description = null,
    Object? subtotal = null,
    Object? discountAmount = null,
    Object? discountPercentage = null,
    Object? gstAmount = null,
    Object? gstPercentage = null,
    Object? totalAmount = null,
    Object? currency = null,
    Object? notes = freezed,
    Object? terms = freezed,
    Object? validUntil = freezed,
    Object? customFields = freezed,
  }) {
    return _then(
      _$PdfGenerationRequestImpl(
        enquiryId: null == enquiryId
            ? _value.enquiryId
            : enquiryId // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as PdfDocumentType,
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
        customerAddress: null == customerAddress
            ? _value.customerAddress
            : customerAddress // ignore: cast_nullable_to_non_nullable
                  as String,
        eventType: null == eventType
            ? _value.eventType
            : eventType // ignore: cast_nullable_to_non_nullable
                  as String,
        eventDate: null == eventDate
            ? _value.eventDate
            : eventDate // ignore: cast_nullable_to_non_nullable
                  as String,
        eventLocation: null == eventLocation
            ? _value.eventLocation
            : eventLocation // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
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
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        terms: freezed == terms
            ? _value.terms
            : terms // ignore: cast_nullable_to_non_nullable
                  as String?,
        validUntil: freezed == validUntil
            ? _value.validUntil
            : validUntil // ignore: cast_nullable_to_non_nullable
                  as String?,
        customFields: freezed == customFields
            ? _value._customFields
            : customFields // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PdfGenerationRequestImpl extends _PdfGenerationRequest {
  const _$PdfGenerationRequestImpl({
    required this.enquiryId,
    required this.type,
    required this.customerName,
    required this.customerEmail,
    required this.customerPhone,
    required this.customerAddress,
    required this.eventType,
    required this.eventDate,
    required this.eventLocation,
    required this.description,
    required this.subtotal,
    required this.discountAmount,
    required this.discountPercentage,
    required this.gstAmount,
    required this.gstPercentage,
    required this.totalAmount,
    required this.currency,
    this.notes,
    this.terms,
    this.validUntil,
    final Map<String, dynamic>? customFields,
  }) : _customFields = customFields,
       super._();

  factory _$PdfGenerationRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$PdfGenerationRequestImplFromJson(json);

  @override
  final String enquiryId;
  @override
  final PdfDocumentType type;
  @override
  final String customerName;
  @override
  final String customerEmail;
  @override
  final String customerPhone;
  @override
  final String customerAddress;
  @override
  final String eventType;
  @override
  final String eventDate;
  @override
  final String eventLocation;
  @override
  final String description;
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
  final String? notes;
  @override
  final String? terms;
  @override
  final String? validUntil;
  final Map<String, dynamic>? _customFields;
  @override
  Map<String, dynamic>? get customFields {
    final value = _customFields;
    if (value == null) return null;
    if (_customFields is EqualUnmodifiableMapView) return _customFields;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'PdfGenerationRequest(enquiryId: $enquiryId, type: $type, customerName: $customerName, customerEmail: $customerEmail, customerPhone: $customerPhone, customerAddress: $customerAddress, eventType: $eventType, eventDate: $eventDate, eventLocation: $eventLocation, description: $description, subtotal: $subtotal, discountAmount: $discountAmount, discountPercentage: $discountPercentage, gstAmount: $gstAmount, gstPercentage: $gstPercentage, totalAmount: $totalAmount, currency: $currency, notes: $notes, terms: $terms, validUntil: $validUntil, customFields: $customFields)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PdfGenerationRequestImpl &&
            (identical(other.enquiryId, enquiryId) ||
                other.enquiryId == enquiryId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.customerName, customerName) ||
                other.customerName == customerName) &&
            (identical(other.customerEmail, customerEmail) ||
                other.customerEmail == customerEmail) &&
            (identical(other.customerPhone, customerPhone) ||
                other.customerPhone == customerPhone) &&
            (identical(other.customerAddress, customerAddress) ||
                other.customerAddress == customerAddress) &&
            (identical(other.eventType, eventType) ||
                other.eventType == eventType) &&
            (identical(other.eventDate, eventDate) ||
                other.eventDate == eventDate) &&
            (identical(other.eventLocation, eventLocation) ||
                other.eventLocation == eventLocation) &&
            (identical(other.description, description) ||
                other.description == description) &&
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
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.terms, terms) || other.terms == terms) &&
            (identical(other.validUntil, validUntil) ||
                other.validUntil == validUntil) &&
            const DeepCollectionEquality().equals(
              other._customFields,
              _customFields,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    enquiryId,
    type,
    customerName,
    customerEmail,
    customerPhone,
    customerAddress,
    eventType,
    eventDate,
    eventLocation,
    description,
    subtotal,
    discountAmount,
    discountPercentage,
    gstAmount,
    gstPercentage,
    totalAmount,
    currency,
    notes,
    terms,
    validUntil,
    const DeepCollectionEquality().hash(_customFields),
  ]);

  /// Create a copy of PdfGenerationRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PdfGenerationRequestImplCopyWith<_$PdfGenerationRequestImpl>
  get copyWith =>
      __$$PdfGenerationRequestImplCopyWithImpl<_$PdfGenerationRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PdfGenerationRequestImplToJson(this);
  }
}

abstract class _PdfGenerationRequest extends PdfGenerationRequest {
  const factory _PdfGenerationRequest({
    required final String enquiryId,
    required final PdfDocumentType type,
    required final String customerName,
    required final String customerEmail,
    required final String customerPhone,
    required final String customerAddress,
    required final String eventType,
    required final String eventDate,
    required final String eventLocation,
    required final String description,
    required final double subtotal,
    required final double discountAmount,
    required final double discountPercentage,
    required final double gstAmount,
    required final double gstPercentage,
    required final double totalAmount,
    required final String currency,
    final String? notes,
    final String? terms,
    final String? validUntil,
    final Map<String, dynamic>? customFields,
  }) = _$PdfGenerationRequestImpl;
  const _PdfGenerationRequest._() : super._();

  factory _PdfGenerationRequest.fromJson(Map<String, dynamic> json) =
      _$PdfGenerationRequestImpl.fromJson;

  @override
  String get enquiryId;
  @override
  PdfDocumentType get type;
  @override
  String get customerName;
  @override
  String get customerEmail;
  @override
  String get customerPhone;
  @override
  String get customerAddress;
  @override
  String get eventType;
  @override
  String get eventDate;
  @override
  String get eventLocation;
  @override
  String get description;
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
  String? get notes;
  @override
  String? get terms;
  @override
  String? get validUntil;
  @override
  Map<String, dynamic>? get customFields;

  /// Create a copy of PdfGenerationRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PdfGenerationRequestImplCopyWith<_$PdfGenerationRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}
