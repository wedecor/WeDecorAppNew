// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AppNotification _$AppNotificationFromJson(Map<String, dynamic> json) {
  return _AppNotification.fromJson(json);
}

/// @nodoc
mixin _$AppNotification {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get body => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  String get recipientId => throw _privateConstructorUsedError;
  String get recipientName => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  bool get isRead => throw _privateConstructorUsedError;
  DateTime? get readAt => throw _privateConstructorUsedError;
  String? get enquiryId => throw _privateConstructorUsedError;
  String? get enquiryTitle => throw _privateConstructorUsedError;
  Map<String, dynamic>? get data => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;

  /// Serializes this AppNotification to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AppNotification
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AppNotificationCopyWith<AppNotification> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AppNotificationCopyWith<$Res> {
  factory $AppNotificationCopyWith(
    AppNotification value,
    $Res Function(AppNotification) then,
  ) = _$AppNotificationCopyWithImpl<$Res, AppNotification>;
  @useResult
  $Res call({
    String id,
    String title,
    String body,
    String type,
    String recipientId,
    String recipientName,
    DateTime createdAt,
    bool isRead,
    DateTime? readAt,
    String? enquiryId,
    String? enquiryTitle,
    Map<String, dynamic>? data,
    String? imageUrl,
  });
}

/// @nodoc
class _$AppNotificationCopyWithImpl<$Res, $Val extends AppNotification>
    implements $AppNotificationCopyWith<$Res> {
  _$AppNotificationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AppNotification
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? body = null,
    Object? type = null,
    Object? recipientId = null,
    Object? recipientName = null,
    Object? createdAt = null,
    Object? isRead = null,
    Object? readAt = freezed,
    Object? enquiryId = freezed,
    Object? enquiryTitle = freezed,
    Object? data = freezed,
    Object? imageUrl = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            body: null == body
                ? _value.body
                : body // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            recipientId: null == recipientId
                ? _value.recipientId
                : recipientId // ignore: cast_nullable_to_non_nullable
                      as String,
            recipientName: null == recipientName
                ? _value.recipientName
                : recipientName // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            isRead: null == isRead
                ? _value.isRead
                : isRead // ignore: cast_nullable_to_non_nullable
                      as bool,
            readAt: freezed == readAt
                ? _value.readAt
                : readAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            enquiryId: freezed == enquiryId
                ? _value.enquiryId
                : enquiryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            enquiryTitle: freezed == enquiryTitle
                ? _value.enquiryTitle
                : enquiryTitle // ignore: cast_nullable_to_non_nullable
                      as String?,
            data: freezed == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
            imageUrl: freezed == imageUrl
                ? _value.imageUrl
                : imageUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AppNotificationImplCopyWith<$Res>
    implements $AppNotificationCopyWith<$Res> {
  factory _$$AppNotificationImplCopyWith(
    _$AppNotificationImpl value,
    $Res Function(_$AppNotificationImpl) then,
  ) = __$$AppNotificationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String title,
    String body,
    String type,
    String recipientId,
    String recipientName,
    DateTime createdAt,
    bool isRead,
    DateTime? readAt,
    String? enquiryId,
    String? enquiryTitle,
    Map<String, dynamic>? data,
    String? imageUrl,
  });
}

/// @nodoc
class __$$AppNotificationImplCopyWithImpl<$Res>
    extends _$AppNotificationCopyWithImpl<$Res, _$AppNotificationImpl>
    implements _$$AppNotificationImplCopyWith<$Res> {
  __$$AppNotificationImplCopyWithImpl(
    _$AppNotificationImpl _value,
    $Res Function(_$AppNotificationImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AppNotification
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? body = null,
    Object? type = null,
    Object? recipientId = null,
    Object? recipientName = null,
    Object? createdAt = null,
    Object? isRead = null,
    Object? readAt = freezed,
    Object? enquiryId = freezed,
    Object? enquiryTitle = freezed,
    Object? data = freezed,
    Object? imageUrl = freezed,
  }) {
    return _then(
      _$AppNotificationImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        body: null == body
            ? _value.body
            : body // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        recipientId: null == recipientId
            ? _value.recipientId
            : recipientId // ignore: cast_nullable_to_non_nullable
                  as String,
        recipientName: null == recipientName
            ? _value.recipientName
            : recipientName // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        isRead: null == isRead
            ? _value.isRead
            : isRead // ignore: cast_nullable_to_non_nullable
                  as bool,
        readAt: freezed == readAt
            ? _value.readAt
            : readAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        enquiryId: freezed == enquiryId
            ? _value.enquiryId
            : enquiryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        enquiryTitle: freezed == enquiryTitle
            ? _value.enquiryTitle
            : enquiryTitle // ignore: cast_nullable_to_non_nullable
                  as String?,
        data: freezed == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        imageUrl: freezed == imageUrl
            ? _value.imageUrl
            : imageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AppNotificationImpl extends _AppNotification {
  const _$AppNotificationImpl({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    required this.recipientId,
    required this.recipientName,
    required this.createdAt,
    required this.isRead,
    this.readAt,
    this.enquiryId,
    this.enquiryTitle,
    final Map<String, dynamic>? data,
    this.imageUrl,
  }) : _data = data,
       super._();

  factory _$AppNotificationImpl.fromJson(Map<String, dynamic> json) =>
      _$$AppNotificationImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String body;
  @override
  final String type;
  @override
  final String recipientId;
  @override
  final String recipientName;
  @override
  final DateTime createdAt;
  @override
  final bool isRead;
  @override
  final DateTime? readAt;
  @override
  final String? enquiryId;
  @override
  final String? enquiryTitle;
  final Map<String, dynamic>? _data;
  @override
  Map<String, dynamic>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  final String? imageUrl;

  @override
  String toString() {
    return 'AppNotification(id: $id, title: $title, body: $body, type: $type, recipientId: $recipientId, recipientName: $recipientName, createdAt: $createdAt, isRead: $isRead, readAt: $readAt, enquiryId: $enquiryId, enquiryTitle: $enquiryTitle, data: $data, imageUrl: $imageUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AppNotificationImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.body, body) || other.body == body) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.recipientId, recipientId) ||
                other.recipientId == recipientId) &&
            (identical(other.recipientName, recipientName) ||
                other.recipientName == recipientName) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.isRead, isRead) || other.isRead == isRead) &&
            (identical(other.readAt, readAt) || other.readAt == readAt) &&
            (identical(other.enquiryId, enquiryId) ||
                other.enquiryId == enquiryId) &&
            (identical(other.enquiryTitle, enquiryTitle) ||
                other.enquiryTitle == enquiryTitle) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    title,
    body,
    type,
    recipientId,
    recipientName,
    createdAt,
    isRead,
    readAt,
    enquiryId,
    enquiryTitle,
    const DeepCollectionEquality().hash(_data),
    imageUrl,
  );

  /// Create a copy of AppNotification
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AppNotificationImplCopyWith<_$AppNotificationImpl> get copyWith =>
      __$$AppNotificationImplCopyWithImpl<_$AppNotificationImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AppNotificationImplToJson(this);
  }
}

abstract class _AppNotification extends AppNotification {
  const factory _AppNotification({
    required final String id,
    required final String title,
    required final String body,
    required final String type,
    required final String recipientId,
    required final String recipientName,
    required final DateTime createdAt,
    required final bool isRead,
    final DateTime? readAt,
    final String? enquiryId,
    final String? enquiryTitle,
    final Map<String, dynamic>? data,
    final String? imageUrl,
  }) = _$AppNotificationImpl;
  const _AppNotification._() : super._();

  factory _AppNotification.fromJson(Map<String, dynamic> json) =
      _$AppNotificationImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get body;
  @override
  String get type;
  @override
  String get recipientId;
  @override
  String get recipientName;
  @override
  DateTime get createdAt;
  @override
  bool get isRead;
  @override
  DateTime? get readAt;
  @override
  String? get enquiryId;
  @override
  String? get enquiryTitle;
  @override
  Map<String, dynamic>? get data;
  @override
  String? get imageUrl;

  /// Create a copy of AppNotification
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AppNotificationImplCopyWith<_$AppNotificationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$NotificationType {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String enquiryId,
      String enquiryTitle,
      String assignerName,
    )
    assignment,
    required TResult Function(
      String enquiryId,
      String enquiryTitle,
      String oldStatus,
      String newStatus,
      String changerName,
    )
    statusChange,
    required TResult Function(
      String enquiryId,
      String enquiryTitle,
      String customerName,
    )
    newEnquiry,
    required TResult Function(
      String enquiryId,
      String enquiryTitle,
      String reminderType,
      DateTime reminderDate,
    )
    reminder,
    required TResult Function(
      String title,
      String body,
      Map<String, dynamic>? data,
    )
    general,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String enquiryId,
      String enquiryTitle,
      String assignerName,
    )?
    assignment,
    TResult? Function(
      String enquiryId,
      String enquiryTitle,
      String oldStatus,
      String newStatus,
      String changerName,
    )?
    statusChange,
    TResult? Function(
      String enquiryId,
      String enquiryTitle,
      String customerName,
    )?
    newEnquiry,
    TResult? Function(
      String enquiryId,
      String enquiryTitle,
      String reminderType,
      DateTime reminderDate,
    )?
    reminder,
    TResult? Function(String title, String body, Map<String, dynamic>? data)?
    general,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String enquiryId,
      String enquiryTitle,
      String assignerName,
    )?
    assignment,
    TResult Function(
      String enquiryId,
      String enquiryTitle,
      String oldStatus,
      String newStatus,
      String changerName,
    )?
    statusChange,
    TResult Function(
      String enquiryId,
      String enquiryTitle,
      String customerName,
    )?
    newEnquiry,
    TResult Function(
      String enquiryId,
      String enquiryTitle,
      String reminderType,
      DateTime reminderDate,
    )?
    reminder,
    TResult Function(String title, String body, Map<String, dynamic>? data)?
    general,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AssignmentNotification value) assignment,
    required TResult Function(StatusChangeNotification value) statusChange,
    required TResult Function(NewEnquiryNotification value) newEnquiry,
    required TResult Function(ReminderNotification value) reminder,
    required TResult Function(GeneralNotification value) general,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AssignmentNotification value)? assignment,
    TResult? Function(StatusChangeNotification value)? statusChange,
    TResult? Function(NewEnquiryNotification value)? newEnquiry,
    TResult? Function(ReminderNotification value)? reminder,
    TResult? Function(GeneralNotification value)? general,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AssignmentNotification value)? assignment,
    TResult Function(StatusChangeNotification value)? statusChange,
    TResult Function(NewEnquiryNotification value)? newEnquiry,
    TResult Function(ReminderNotification value)? reminder,
    TResult Function(GeneralNotification value)? general,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NotificationTypeCopyWith<$Res> {
  factory $NotificationTypeCopyWith(
    NotificationType value,
    $Res Function(NotificationType) then,
  ) = _$NotificationTypeCopyWithImpl<$Res, NotificationType>;
}

/// @nodoc
class _$NotificationTypeCopyWithImpl<$Res, $Val extends NotificationType>
    implements $NotificationTypeCopyWith<$Res> {
  _$NotificationTypeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NotificationType
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$AssignmentNotificationImplCopyWith<$Res> {
  factory _$$AssignmentNotificationImplCopyWith(
    _$AssignmentNotificationImpl value,
    $Res Function(_$AssignmentNotificationImpl) then,
  ) = __$$AssignmentNotificationImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String enquiryId, String enquiryTitle, String assignerName});
}

/// @nodoc
class __$$AssignmentNotificationImplCopyWithImpl<$Res>
    extends _$NotificationTypeCopyWithImpl<$Res, _$AssignmentNotificationImpl>
    implements _$$AssignmentNotificationImplCopyWith<$Res> {
  __$$AssignmentNotificationImplCopyWithImpl(
    _$AssignmentNotificationImpl _value,
    $Res Function(_$AssignmentNotificationImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NotificationType
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? enquiryId = null,
    Object? enquiryTitle = null,
    Object? assignerName = null,
  }) {
    return _then(
      _$AssignmentNotificationImpl(
        enquiryId: null == enquiryId
            ? _value.enquiryId
            : enquiryId // ignore: cast_nullable_to_non_nullable
                  as String,
        enquiryTitle: null == enquiryTitle
            ? _value.enquiryTitle
            : enquiryTitle // ignore: cast_nullable_to_non_nullable
                  as String,
        assignerName: null == assignerName
            ? _value.assignerName
            : assignerName // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$AssignmentNotificationImpl extends AssignmentNotification {
  const _$AssignmentNotificationImpl({
    required this.enquiryId,
    required this.enquiryTitle,
    required this.assignerName,
  }) : super._();

  @override
  final String enquiryId;
  @override
  final String enquiryTitle;
  @override
  final String assignerName;

  @override
  String toString() {
    return 'NotificationType.assignment(enquiryId: $enquiryId, enquiryTitle: $enquiryTitle, assignerName: $assignerName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AssignmentNotificationImpl &&
            (identical(other.enquiryId, enquiryId) ||
                other.enquiryId == enquiryId) &&
            (identical(other.enquiryTitle, enquiryTitle) ||
                other.enquiryTitle == enquiryTitle) &&
            (identical(other.assignerName, assignerName) ||
                other.assignerName == assignerName));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, enquiryId, enquiryTitle, assignerName);

  /// Create a copy of NotificationType
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AssignmentNotificationImplCopyWith<_$AssignmentNotificationImpl>
  get copyWith =>
      __$$AssignmentNotificationImplCopyWithImpl<_$AssignmentNotificationImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String enquiryId,
      String enquiryTitle,
      String assignerName,
    )
    assignment,
    required TResult Function(
      String enquiryId,
      String enquiryTitle,
      String oldStatus,
      String newStatus,
      String changerName,
    )
    statusChange,
    required TResult Function(
      String enquiryId,
      String enquiryTitle,
      String customerName,
    )
    newEnquiry,
    required TResult Function(
      String enquiryId,
      String enquiryTitle,
      String reminderType,
      DateTime reminderDate,
    )
    reminder,
    required TResult Function(
      String title,
      String body,
      Map<String, dynamic>? data,
    )
    general,
  }) {
    return assignment(enquiryId, enquiryTitle, assignerName);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String enquiryId,
      String enquiryTitle,
      String assignerName,
    )?
    assignment,
    TResult? Function(
      String enquiryId,
      String enquiryTitle,
      String oldStatus,
      String newStatus,
      String changerName,
    )?
    statusChange,
    TResult? Function(
      String enquiryId,
      String enquiryTitle,
      String customerName,
    )?
    newEnquiry,
    TResult? Function(
      String enquiryId,
      String enquiryTitle,
      String reminderType,
      DateTime reminderDate,
    )?
    reminder,
    TResult? Function(String title, String body, Map<String, dynamic>? data)?
    general,
  }) {
    return assignment?.call(enquiryId, enquiryTitle, assignerName);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String enquiryId,
      String enquiryTitle,
      String assignerName,
    )?
    assignment,
    TResult Function(
      String enquiryId,
      String enquiryTitle,
      String oldStatus,
      String newStatus,
      String changerName,
    )?
    statusChange,
    TResult Function(
      String enquiryId,
      String enquiryTitle,
      String customerName,
    )?
    newEnquiry,
    TResult Function(
      String enquiryId,
      String enquiryTitle,
      String reminderType,
      DateTime reminderDate,
    )?
    reminder,
    TResult Function(String title, String body, Map<String, dynamic>? data)?
    general,
    required TResult orElse(),
  }) {
    if (assignment != null) {
      return assignment(enquiryId, enquiryTitle, assignerName);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AssignmentNotification value) assignment,
    required TResult Function(StatusChangeNotification value) statusChange,
    required TResult Function(NewEnquiryNotification value) newEnquiry,
    required TResult Function(ReminderNotification value) reminder,
    required TResult Function(GeneralNotification value) general,
  }) {
    return assignment(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AssignmentNotification value)? assignment,
    TResult? Function(StatusChangeNotification value)? statusChange,
    TResult? Function(NewEnquiryNotification value)? newEnquiry,
    TResult? Function(ReminderNotification value)? reminder,
    TResult? Function(GeneralNotification value)? general,
  }) {
    return assignment?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AssignmentNotification value)? assignment,
    TResult Function(StatusChangeNotification value)? statusChange,
    TResult Function(NewEnquiryNotification value)? newEnquiry,
    TResult Function(ReminderNotification value)? reminder,
    TResult Function(GeneralNotification value)? general,
    required TResult orElse(),
  }) {
    if (assignment != null) {
      return assignment(this);
    }
    return orElse();
  }
}

abstract class AssignmentNotification extends NotificationType {
  const factory AssignmentNotification({
    required final String enquiryId,
    required final String enquiryTitle,
    required final String assignerName,
  }) = _$AssignmentNotificationImpl;
  const AssignmentNotification._() : super._();

  String get enquiryId;
  String get enquiryTitle;
  String get assignerName;

  /// Create a copy of NotificationType
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AssignmentNotificationImplCopyWith<_$AssignmentNotificationImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$StatusChangeNotificationImplCopyWith<$Res> {
  factory _$$StatusChangeNotificationImplCopyWith(
    _$StatusChangeNotificationImpl value,
    $Res Function(_$StatusChangeNotificationImpl) then,
  ) = __$$StatusChangeNotificationImplCopyWithImpl<$Res>;
  @useResult
  $Res call({
    String enquiryId,
    String enquiryTitle,
    String oldStatus,
    String newStatus,
    String changerName,
  });
}

/// @nodoc
class __$$StatusChangeNotificationImplCopyWithImpl<$Res>
    extends _$NotificationTypeCopyWithImpl<$Res, _$StatusChangeNotificationImpl>
    implements _$$StatusChangeNotificationImplCopyWith<$Res> {
  __$$StatusChangeNotificationImplCopyWithImpl(
    _$StatusChangeNotificationImpl _value,
    $Res Function(_$StatusChangeNotificationImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NotificationType
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? enquiryId = null,
    Object? enquiryTitle = null,
    Object? oldStatus = null,
    Object? newStatus = null,
    Object? changerName = null,
  }) {
    return _then(
      _$StatusChangeNotificationImpl(
        enquiryId: null == enquiryId
            ? _value.enquiryId
            : enquiryId // ignore: cast_nullable_to_non_nullable
                  as String,
        enquiryTitle: null == enquiryTitle
            ? _value.enquiryTitle
            : enquiryTitle // ignore: cast_nullable_to_non_nullable
                  as String,
        oldStatus: null == oldStatus
            ? _value.oldStatus
            : oldStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        newStatus: null == newStatus
            ? _value.newStatus
            : newStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        changerName: null == changerName
            ? _value.changerName
            : changerName // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$StatusChangeNotificationImpl extends StatusChangeNotification {
  const _$StatusChangeNotificationImpl({
    required this.enquiryId,
    required this.enquiryTitle,
    required this.oldStatus,
    required this.newStatus,
    required this.changerName,
  }) : super._();

  @override
  final String enquiryId;
  @override
  final String enquiryTitle;
  @override
  final String oldStatus;
  @override
  final String newStatus;
  @override
  final String changerName;

  @override
  String toString() {
    return 'NotificationType.statusChange(enquiryId: $enquiryId, enquiryTitle: $enquiryTitle, oldStatus: $oldStatus, newStatus: $newStatus, changerName: $changerName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StatusChangeNotificationImpl &&
            (identical(other.enquiryId, enquiryId) ||
                other.enquiryId == enquiryId) &&
            (identical(other.enquiryTitle, enquiryTitle) ||
                other.enquiryTitle == enquiryTitle) &&
            (identical(other.oldStatus, oldStatus) ||
                other.oldStatus == oldStatus) &&
            (identical(other.newStatus, newStatus) ||
                other.newStatus == newStatus) &&
            (identical(other.changerName, changerName) ||
                other.changerName == changerName));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    enquiryId,
    enquiryTitle,
    oldStatus,
    newStatus,
    changerName,
  );

  /// Create a copy of NotificationType
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StatusChangeNotificationImplCopyWith<_$StatusChangeNotificationImpl>
  get copyWith =>
      __$$StatusChangeNotificationImplCopyWithImpl<
        _$StatusChangeNotificationImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String enquiryId,
      String enquiryTitle,
      String assignerName,
    )
    assignment,
    required TResult Function(
      String enquiryId,
      String enquiryTitle,
      String oldStatus,
      String newStatus,
      String changerName,
    )
    statusChange,
    required TResult Function(
      String enquiryId,
      String enquiryTitle,
      String customerName,
    )
    newEnquiry,
    required TResult Function(
      String enquiryId,
      String enquiryTitle,
      String reminderType,
      DateTime reminderDate,
    )
    reminder,
    required TResult Function(
      String title,
      String body,
      Map<String, dynamic>? data,
    )
    general,
  }) {
    return statusChange(
      enquiryId,
      enquiryTitle,
      oldStatus,
      newStatus,
      changerName,
    );
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String enquiryId,
      String enquiryTitle,
      String assignerName,
    )?
    assignment,
    TResult? Function(
      String enquiryId,
      String enquiryTitle,
      String oldStatus,
      String newStatus,
      String changerName,
    )?
    statusChange,
    TResult? Function(
      String enquiryId,
      String enquiryTitle,
      String customerName,
    )?
    newEnquiry,
    TResult? Function(
      String enquiryId,
      String enquiryTitle,
      String reminderType,
      DateTime reminderDate,
    )?
    reminder,
    TResult? Function(String title, String body, Map<String, dynamic>? data)?
    general,
  }) {
    return statusChange?.call(
      enquiryId,
      enquiryTitle,
      oldStatus,
      newStatus,
      changerName,
    );
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String enquiryId,
      String enquiryTitle,
      String assignerName,
    )?
    assignment,
    TResult Function(
      String enquiryId,
      String enquiryTitle,
      String oldStatus,
      String newStatus,
      String changerName,
    )?
    statusChange,
    TResult Function(
      String enquiryId,
      String enquiryTitle,
      String customerName,
    )?
    newEnquiry,
    TResult Function(
      String enquiryId,
      String enquiryTitle,
      String reminderType,
      DateTime reminderDate,
    )?
    reminder,
    TResult Function(String title, String body, Map<String, dynamic>? data)?
    general,
    required TResult orElse(),
  }) {
    if (statusChange != null) {
      return statusChange(
        enquiryId,
        enquiryTitle,
        oldStatus,
        newStatus,
        changerName,
      );
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AssignmentNotification value) assignment,
    required TResult Function(StatusChangeNotification value) statusChange,
    required TResult Function(NewEnquiryNotification value) newEnquiry,
    required TResult Function(ReminderNotification value) reminder,
    required TResult Function(GeneralNotification value) general,
  }) {
    return statusChange(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AssignmentNotification value)? assignment,
    TResult? Function(StatusChangeNotification value)? statusChange,
    TResult? Function(NewEnquiryNotification value)? newEnquiry,
    TResult? Function(ReminderNotification value)? reminder,
    TResult? Function(GeneralNotification value)? general,
  }) {
    return statusChange?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AssignmentNotification value)? assignment,
    TResult Function(StatusChangeNotification value)? statusChange,
    TResult Function(NewEnquiryNotification value)? newEnquiry,
    TResult Function(ReminderNotification value)? reminder,
    TResult Function(GeneralNotification value)? general,
    required TResult orElse(),
  }) {
    if (statusChange != null) {
      return statusChange(this);
    }
    return orElse();
  }
}

abstract class StatusChangeNotification extends NotificationType {
  const factory StatusChangeNotification({
    required final String enquiryId,
    required final String enquiryTitle,
    required final String oldStatus,
    required final String newStatus,
    required final String changerName,
  }) = _$StatusChangeNotificationImpl;
  const StatusChangeNotification._() : super._();

  String get enquiryId;
  String get enquiryTitle;
  String get oldStatus;
  String get newStatus;
  String get changerName;

  /// Create a copy of NotificationType
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StatusChangeNotificationImplCopyWith<_$StatusChangeNotificationImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$NewEnquiryNotificationImplCopyWith<$Res> {
  factory _$$NewEnquiryNotificationImplCopyWith(
    _$NewEnquiryNotificationImpl value,
    $Res Function(_$NewEnquiryNotificationImpl) then,
  ) = __$$NewEnquiryNotificationImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String enquiryId, String enquiryTitle, String customerName});
}

/// @nodoc
class __$$NewEnquiryNotificationImplCopyWithImpl<$Res>
    extends _$NotificationTypeCopyWithImpl<$Res, _$NewEnquiryNotificationImpl>
    implements _$$NewEnquiryNotificationImplCopyWith<$Res> {
  __$$NewEnquiryNotificationImplCopyWithImpl(
    _$NewEnquiryNotificationImpl _value,
    $Res Function(_$NewEnquiryNotificationImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NotificationType
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? enquiryId = null,
    Object? enquiryTitle = null,
    Object? customerName = null,
  }) {
    return _then(
      _$NewEnquiryNotificationImpl(
        enquiryId: null == enquiryId
            ? _value.enquiryId
            : enquiryId // ignore: cast_nullable_to_non_nullable
                  as String,
        enquiryTitle: null == enquiryTitle
            ? _value.enquiryTitle
            : enquiryTitle // ignore: cast_nullable_to_non_nullable
                  as String,
        customerName: null == customerName
            ? _value.customerName
            : customerName // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$NewEnquiryNotificationImpl extends NewEnquiryNotification {
  const _$NewEnquiryNotificationImpl({
    required this.enquiryId,
    required this.enquiryTitle,
    required this.customerName,
  }) : super._();

  @override
  final String enquiryId;
  @override
  final String enquiryTitle;
  @override
  final String customerName;

  @override
  String toString() {
    return 'NotificationType.newEnquiry(enquiryId: $enquiryId, enquiryTitle: $enquiryTitle, customerName: $customerName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NewEnquiryNotificationImpl &&
            (identical(other.enquiryId, enquiryId) ||
                other.enquiryId == enquiryId) &&
            (identical(other.enquiryTitle, enquiryTitle) ||
                other.enquiryTitle == enquiryTitle) &&
            (identical(other.customerName, customerName) ||
                other.customerName == customerName));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, enquiryId, enquiryTitle, customerName);

  /// Create a copy of NotificationType
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NewEnquiryNotificationImplCopyWith<_$NewEnquiryNotificationImpl>
  get copyWith =>
      __$$NewEnquiryNotificationImplCopyWithImpl<_$NewEnquiryNotificationImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String enquiryId,
      String enquiryTitle,
      String assignerName,
    )
    assignment,
    required TResult Function(
      String enquiryId,
      String enquiryTitle,
      String oldStatus,
      String newStatus,
      String changerName,
    )
    statusChange,
    required TResult Function(
      String enquiryId,
      String enquiryTitle,
      String customerName,
    )
    newEnquiry,
    required TResult Function(
      String enquiryId,
      String enquiryTitle,
      String reminderType,
      DateTime reminderDate,
    )
    reminder,
    required TResult Function(
      String title,
      String body,
      Map<String, dynamic>? data,
    )
    general,
  }) {
    return newEnquiry(enquiryId, enquiryTitle, customerName);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String enquiryId,
      String enquiryTitle,
      String assignerName,
    )?
    assignment,
    TResult? Function(
      String enquiryId,
      String enquiryTitle,
      String oldStatus,
      String newStatus,
      String changerName,
    )?
    statusChange,
    TResult? Function(
      String enquiryId,
      String enquiryTitle,
      String customerName,
    )?
    newEnquiry,
    TResult? Function(
      String enquiryId,
      String enquiryTitle,
      String reminderType,
      DateTime reminderDate,
    )?
    reminder,
    TResult? Function(String title, String body, Map<String, dynamic>? data)?
    general,
  }) {
    return newEnquiry?.call(enquiryId, enquiryTitle, customerName);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String enquiryId,
      String enquiryTitle,
      String assignerName,
    )?
    assignment,
    TResult Function(
      String enquiryId,
      String enquiryTitle,
      String oldStatus,
      String newStatus,
      String changerName,
    )?
    statusChange,
    TResult Function(
      String enquiryId,
      String enquiryTitle,
      String customerName,
    )?
    newEnquiry,
    TResult Function(
      String enquiryId,
      String enquiryTitle,
      String reminderType,
      DateTime reminderDate,
    )?
    reminder,
    TResult Function(String title, String body, Map<String, dynamic>? data)?
    general,
    required TResult orElse(),
  }) {
    if (newEnquiry != null) {
      return newEnquiry(enquiryId, enquiryTitle, customerName);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AssignmentNotification value) assignment,
    required TResult Function(StatusChangeNotification value) statusChange,
    required TResult Function(NewEnquiryNotification value) newEnquiry,
    required TResult Function(ReminderNotification value) reminder,
    required TResult Function(GeneralNotification value) general,
  }) {
    return newEnquiry(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AssignmentNotification value)? assignment,
    TResult? Function(StatusChangeNotification value)? statusChange,
    TResult? Function(NewEnquiryNotification value)? newEnquiry,
    TResult? Function(ReminderNotification value)? reminder,
    TResult? Function(GeneralNotification value)? general,
  }) {
    return newEnquiry?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AssignmentNotification value)? assignment,
    TResult Function(StatusChangeNotification value)? statusChange,
    TResult Function(NewEnquiryNotification value)? newEnquiry,
    TResult Function(ReminderNotification value)? reminder,
    TResult Function(GeneralNotification value)? general,
    required TResult orElse(),
  }) {
    if (newEnquiry != null) {
      return newEnquiry(this);
    }
    return orElse();
  }
}

abstract class NewEnquiryNotification extends NotificationType {
  const factory NewEnquiryNotification({
    required final String enquiryId,
    required final String enquiryTitle,
    required final String customerName,
  }) = _$NewEnquiryNotificationImpl;
  const NewEnquiryNotification._() : super._();

  String get enquiryId;
  String get enquiryTitle;
  String get customerName;

  /// Create a copy of NotificationType
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NewEnquiryNotificationImplCopyWith<_$NewEnquiryNotificationImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ReminderNotificationImplCopyWith<$Res> {
  factory _$$ReminderNotificationImplCopyWith(
    _$ReminderNotificationImpl value,
    $Res Function(_$ReminderNotificationImpl) then,
  ) = __$$ReminderNotificationImplCopyWithImpl<$Res>;
  @useResult
  $Res call({
    String enquiryId,
    String enquiryTitle,
    String reminderType,
    DateTime reminderDate,
  });
}

/// @nodoc
class __$$ReminderNotificationImplCopyWithImpl<$Res>
    extends _$NotificationTypeCopyWithImpl<$Res, _$ReminderNotificationImpl>
    implements _$$ReminderNotificationImplCopyWith<$Res> {
  __$$ReminderNotificationImplCopyWithImpl(
    _$ReminderNotificationImpl _value,
    $Res Function(_$ReminderNotificationImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NotificationType
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? enquiryId = null,
    Object? enquiryTitle = null,
    Object? reminderType = null,
    Object? reminderDate = null,
  }) {
    return _then(
      _$ReminderNotificationImpl(
        enquiryId: null == enquiryId
            ? _value.enquiryId
            : enquiryId // ignore: cast_nullable_to_non_nullable
                  as String,
        enquiryTitle: null == enquiryTitle
            ? _value.enquiryTitle
            : enquiryTitle // ignore: cast_nullable_to_non_nullable
                  as String,
        reminderType: null == reminderType
            ? _value.reminderType
            : reminderType // ignore: cast_nullable_to_non_nullable
                  as String,
        reminderDate: null == reminderDate
            ? _value.reminderDate
            : reminderDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc

class _$ReminderNotificationImpl extends ReminderNotification {
  const _$ReminderNotificationImpl({
    required this.enquiryId,
    required this.enquiryTitle,
    required this.reminderType,
    required this.reminderDate,
  }) : super._();

  @override
  final String enquiryId;
  @override
  final String enquiryTitle;
  @override
  final String reminderType;
  @override
  final DateTime reminderDate;

  @override
  String toString() {
    return 'NotificationType.reminder(enquiryId: $enquiryId, enquiryTitle: $enquiryTitle, reminderType: $reminderType, reminderDate: $reminderDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReminderNotificationImpl &&
            (identical(other.enquiryId, enquiryId) ||
                other.enquiryId == enquiryId) &&
            (identical(other.enquiryTitle, enquiryTitle) ||
                other.enquiryTitle == enquiryTitle) &&
            (identical(other.reminderType, reminderType) ||
                other.reminderType == reminderType) &&
            (identical(other.reminderDate, reminderDate) ||
                other.reminderDate == reminderDate));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    enquiryId,
    enquiryTitle,
    reminderType,
    reminderDate,
  );

  /// Create a copy of NotificationType
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReminderNotificationImplCopyWith<_$ReminderNotificationImpl>
  get copyWith =>
      __$$ReminderNotificationImplCopyWithImpl<_$ReminderNotificationImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String enquiryId,
      String enquiryTitle,
      String assignerName,
    )
    assignment,
    required TResult Function(
      String enquiryId,
      String enquiryTitle,
      String oldStatus,
      String newStatus,
      String changerName,
    )
    statusChange,
    required TResult Function(
      String enquiryId,
      String enquiryTitle,
      String customerName,
    )
    newEnquiry,
    required TResult Function(
      String enquiryId,
      String enquiryTitle,
      String reminderType,
      DateTime reminderDate,
    )
    reminder,
    required TResult Function(
      String title,
      String body,
      Map<String, dynamic>? data,
    )
    general,
  }) {
    return reminder(enquiryId, enquiryTitle, reminderType, reminderDate);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String enquiryId,
      String enquiryTitle,
      String assignerName,
    )?
    assignment,
    TResult? Function(
      String enquiryId,
      String enquiryTitle,
      String oldStatus,
      String newStatus,
      String changerName,
    )?
    statusChange,
    TResult? Function(
      String enquiryId,
      String enquiryTitle,
      String customerName,
    )?
    newEnquiry,
    TResult? Function(
      String enquiryId,
      String enquiryTitle,
      String reminderType,
      DateTime reminderDate,
    )?
    reminder,
    TResult? Function(String title, String body, Map<String, dynamic>? data)?
    general,
  }) {
    return reminder?.call(enquiryId, enquiryTitle, reminderType, reminderDate);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String enquiryId,
      String enquiryTitle,
      String assignerName,
    )?
    assignment,
    TResult Function(
      String enquiryId,
      String enquiryTitle,
      String oldStatus,
      String newStatus,
      String changerName,
    )?
    statusChange,
    TResult Function(
      String enquiryId,
      String enquiryTitle,
      String customerName,
    )?
    newEnquiry,
    TResult Function(
      String enquiryId,
      String enquiryTitle,
      String reminderType,
      DateTime reminderDate,
    )?
    reminder,
    TResult Function(String title, String body, Map<String, dynamic>? data)?
    general,
    required TResult orElse(),
  }) {
    if (reminder != null) {
      return reminder(enquiryId, enquiryTitle, reminderType, reminderDate);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AssignmentNotification value) assignment,
    required TResult Function(StatusChangeNotification value) statusChange,
    required TResult Function(NewEnquiryNotification value) newEnquiry,
    required TResult Function(ReminderNotification value) reminder,
    required TResult Function(GeneralNotification value) general,
  }) {
    return reminder(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AssignmentNotification value)? assignment,
    TResult? Function(StatusChangeNotification value)? statusChange,
    TResult? Function(NewEnquiryNotification value)? newEnquiry,
    TResult? Function(ReminderNotification value)? reminder,
    TResult? Function(GeneralNotification value)? general,
  }) {
    return reminder?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AssignmentNotification value)? assignment,
    TResult Function(StatusChangeNotification value)? statusChange,
    TResult Function(NewEnquiryNotification value)? newEnquiry,
    TResult Function(ReminderNotification value)? reminder,
    TResult Function(GeneralNotification value)? general,
    required TResult orElse(),
  }) {
    if (reminder != null) {
      return reminder(this);
    }
    return orElse();
  }
}

abstract class ReminderNotification extends NotificationType {
  const factory ReminderNotification({
    required final String enquiryId,
    required final String enquiryTitle,
    required final String reminderType,
    required final DateTime reminderDate,
  }) = _$ReminderNotificationImpl;
  const ReminderNotification._() : super._();

  String get enquiryId;
  String get enquiryTitle;
  String get reminderType;
  DateTime get reminderDate;

  /// Create a copy of NotificationType
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReminderNotificationImplCopyWith<_$ReminderNotificationImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GeneralNotificationImplCopyWith<$Res> {
  factory _$$GeneralNotificationImplCopyWith(
    _$GeneralNotificationImpl value,
    $Res Function(_$GeneralNotificationImpl) then,
  ) = __$$GeneralNotificationImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String title, String body, Map<String, dynamic>? data});
}

/// @nodoc
class __$$GeneralNotificationImplCopyWithImpl<$Res>
    extends _$NotificationTypeCopyWithImpl<$Res, _$GeneralNotificationImpl>
    implements _$$GeneralNotificationImplCopyWith<$Res> {
  __$$GeneralNotificationImplCopyWithImpl(
    _$GeneralNotificationImpl _value,
    $Res Function(_$GeneralNotificationImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NotificationType
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? body = null,
    Object? data = freezed,
  }) {
    return _then(
      _$GeneralNotificationImpl(
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        body: null == body
            ? _value.body
            : body // ignore: cast_nullable_to_non_nullable
                  as String,
        data: freezed == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
      ),
    );
  }
}

/// @nodoc

class _$GeneralNotificationImpl extends GeneralNotification {
  const _$GeneralNotificationImpl({
    required this.title,
    required this.body,
    final Map<String, dynamic>? data,
  }) : _data = data,
       super._();

  @override
  final String title;
  @override
  final String body;
  final Map<String, dynamic>? _data;
  @override
  Map<String, dynamic>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'NotificationType.general(title: $title, body: $body, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GeneralNotificationImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.body, body) || other.body == body) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    title,
    body,
    const DeepCollectionEquality().hash(_data),
  );

  /// Create a copy of NotificationType
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GeneralNotificationImplCopyWith<_$GeneralNotificationImpl> get copyWith =>
      __$$GeneralNotificationImplCopyWithImpl<_$GeneralNotificationImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String enquiryId,
      String enquiryTitle,
      String assignerName,
    )
    assignment,
    required TResult Function(
      String enquiryId,
      String enquiryTitle,
      String oldStatus,
      String newStatus,
      String changerName,
    )
    statusChange,
    required TResult Function(
      String enquiryId,
      String enquiryTitle,
      String customerName,
    )
    newEnquiry,
    required TResult Function(
      String enquiryId,
      String enquiryTitle,
      String reminderType,
      DateTime reminderDate,
    )
    reminder,
    required TResult Function(
      String title,
      String body,
      Map<String, dynamic>? data,
    )
    general,
  }) {
    return general(title, body, data);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String enquiryId,
      String enquiryTitle,
      String assignerName,
    )?
    assignment,
    TResult? Function(
      String enquiryId,
      String enquiryTitle,
      String oldStatus,
      String newStatus,
      String changerName,
    )?
    statusChange,
    TResult? Function(
      String enquiryId,
      String enquiryTitle,
      String customerName,
    )?
    newEnquiry,
    TResult? Function(
      String enquiryId,
      String enquiryTitle,
      String reminderType,
      DateTime reminderDate,
    )?
    reminder,
    TResult? Function(String title, String body, Map<String, dynamic>? data)?
    general,
  }) {
    return general?.call(title, body, data);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String enquiryId,
      String enquiryTitle,
      String assignerName,
    )?
    assignment,
    TResult Function(
      String enquiryId,
      String enquiryTitle,
      String oldStatus,
      String newStatus,
      String changerName,
    )?
    statusChange,
    TResult Function(
      String enquiryId,
      String enquiryTitle,
      String customerName,
    )?
    newEnquiry,
    TResult Function(
      String enquiryId,
      String enquiryTitle,
      String reminderType,
      DateTime reminderDate,
    )?
    reminder,
    TResult Function(String title, String body, Map<String, dynamic>? data)?
    general,
    required TResult orElse(),
  }) {
    if (general != null) {
      return general(title, body, data);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AssignmentNotification value) assignment,
    required TResult Function(StatusChangeNotification value) statusChange,
    required TResult Function(NewEnquiryNotification value) newEnquiry,
    required TResult Function(ReminderNotification value) reminder,
    required TResult Function(GeneralNotification value) general,
  }) {
    return general(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AssignmentNotification value)? assignment,
    TResult? Function(StatusChangeNotification value)? statusChange,
    TResult? Function(NewEnquiryNotification value)? newEnquiry,
    TResult? Function(ReminderNotification value)? reminder,
    TResult? Function(GeneralNotification value)? general,
  }) {
    return general?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AssignmentNotification value)? assignment,
    TResult Function(StatusChangeNotification value)? statusChange,
    TResult Function(NewEnquiryNotification value)? newEnquiry,
    TResult Function(ReminderNotification value)? reminder,
    TResult Function(GeneralNotification value)? general,
    required TResult orElse(),
  }) {
    if (general != null) {
      return general(this);
    }
    return orElse();
  }
}

abstract class GeneralNotification extends NotificationType {
  const factory GeneralNotification({
    required final String title,
    required final String body,
    final Map<String, dynamic>? data,
  }) = _$GeneralNotificationImpl;
  const GeneralNotification._() : super._();

  String get title;
  String get body;
  Map<String, dynamic>? get data;

  /// Create a copy of NotificationType
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GeneralNotificationImplCopyWith<_$GeneralNotificationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FCMToken _$FCMTokenFromJson(Map<String, dynamic> json) {
  return _FCMToken.fromJson(json);
}

/// @nodoc
mixin _$FCMToken {
  String get userId => throw _privateConstructorUsedError;
  String get token => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  String? get platform => throw _privateConstructorUsedError;
  String? get appVersion => throw _privateConstructorUsedError;

  /// Serializes this FCMToken to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FCMToken
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FCMTokenCopyWith<FCMToken> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FCMTokenCopyWith<$Res> {
  factory $FCMTokenCopyWith(FCMToken value, $Res Function(FCMToken) then) =
      _$FCMTokenCopyWithImpl<$Res, FCMToken>;
  @useResult
  $Res call({
    String userId,
    String token,
    DateTime createdAt,
    DateTime updatedAt,
    bool isActive,
    String? platform,
    String? appVersion,
  });
}

/// @nodoc
class _$FCMTokenCopyWithImpl<$Res, $Val extends FCMToken>
    implements $FCMTokenCopyWith<$Res> {
  _$FCMTokenCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FCMToken
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? token = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? isActive = null,
    Object? platform = freezed,
    Object? appVersion = freezed,
  }) {
    return _then(
      _value.copyWith(
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            token: null == token
                ? _value.token
                : token // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
            platform: freezed == platform
                ? _value.platform
                : platform // ignore: cast_nullable_to_non_nullable
                      as String?,
            appVersion: freezed == appVersion
                ? _value.appVersion
                : appVersion // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FCMTokenImplCopyWith<$Res>
    implements $FCMTokenCopyWith<$Res> {
  factory _$$FCMTokenImplCopyWith(
    _$FCMTokenImpl value,
    $Res Function(_$FCMTokenImpl) then,
  ) = __$$FCMTokenImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String userId,
    String token,
    DateTime createdAt,
    DateTime updatedAt,
    bool isActive,
    String? platform,
    String? appVersion,
  });
}

/// @nodoc
class __$$FCMTokenImplCopyWithImpl<$Res>
    extends _$FCMTokenCopyWithImpl<$Res, _$FCMTokenImpl>
    implements _$$FCMTokenImplCopyWith<$Res> {
  __$$FCMTokenImplCopyWithImpl(
    _$FCMTokenImpl _value,
    $Res Function(_$FCMTokenImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FCMToken
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? token = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? isActive = null,
    Object? platform = freezed,
    Object? appVersion = freezed,
  }) {
    return _then(
      _$FCMTokenImpl(
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        token: null == token
            ? _value.token
            : token // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        platform: freezed == platform
            ? _value.platform
            : platform // ignore: cast_nullable_to_non_nullable
                  as String?,
        appVersion: freezed == appVersion
            ? _value.appVersion
            : appVersion // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FCMTokenImpl extends _FCMToken {
  const _$FCMTokenImpl({
    required this.userId,
    required this.token,
    required this.createdAt,
    required this.updatedAt,
    required this.isActive,
    this.platform,
    this.appVersion,
  }) : super._();

  factory _$FCMTokenImpl.fromJson(Map<String, dynamic> json) =>
      _$$FCMTokenImplFromJson(json);

  @override
  final String userId;
  @override
  final String token;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  final bool isActive;
  @override
  final String? platform;
  @override
  final String? appVersion;

  @override
  String toString() {
    return 'FCMToken(userId: $userId, token: $token, createdAt: $createdAt, updatedAt: $updatedAt, isActive: $isActive, platform: $platform, appVersion: $appVersion)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FCMTokenImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.platform, platform) ||
                other.platform == platform) &&
            (identical(other.appVersion, appVersion) ||
                other.appVersion == appVersion));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    userId,
    token,
    createdAt,
    updatedAt,
    isActive,
    platform,
    appVersion,
  );

  /// Create a copy of FCMToken
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FCMTokenImplCopyWith<_$FCMTokenImpl> get copyWith =>
      __$$FCMTokenImplCopyWithImpl<_$FCMTokenImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FCMTokenImplToJson(this);
  }
}

abstract class _FCMToken extends FCMToken {
  const factory _FCMToken({
    required final String userId,
    required final String token,
    required final DateTime createdAt,
    required final DateTime updatedAt,
    required final bool isActive,
    final String? platform,
    final String? appVersion,
  }) = _$FCMTokenImpl;
  const _FCMToken._() : super._();

  factory _FCMToken.fromJson(Map<String, dynamic> json) =
      _$FCMTokenImpl.fromJson;

  @override
  String get userId;
  @override
  String get token;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  bool get isActive;
  @override
  String? get platform;
  @override
  String? get appVersion;

  /// Create a copy of FCMToken
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FCMTokenImplCopyWith<_$FCMTokenImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
