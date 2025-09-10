// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'activity_log.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ActivityLog _$ActivityLogFromJson(Map<String, dynamic> json) {
  return _ActivityLog.fromJson(json);
}

/// @nodoc
mixin _$ActivityLog {
  String get id => throw _privateConstructorUsedError;
  String get enquiryId => throw _privateConstructorUsedError;
  String get action => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get actorId => throw _privateConstructorUsedError;
  String get actorName => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;
  Map<String, dynamic>? get metadata => throw _privateConstructorUsedError;

  /// Serializes this ActivityLog to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ActivityLog
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ActivityLogCopyWith<ActivityLog> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ActivityLogCopyWith<$Res> {
  factory $ActivityLogCopyWith(
    ActivityLog value,
    $Res Function(ActivityLog) then,
  ) = _$ActivityLogCopyWithImpl<$Res, ActivityLog>;
  @useResult
  $Res call({
    String id,
    String enquiryId,
    String action,
    String description,
    String actorId,
    String actorName,
    DateTime timestamp,
    Map<String, dynamic>? metadata,
  });
}

/// @nodoc
class _$ActivityLogCopyWithImpl<$Res, $Val extends ActivityLog>
    implements $ActivityLogCopyWith<$Res> {
  _$ActivityLogCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ActivityLog
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? enquiryId = null,
    Object? action = null,
    Object? description = null,
    Object? actorId = null,
    Object? actorName = null,
    Object? timestamp = null,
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
            action: null == action
                ? _value.action
                : action // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            actorId: null == actorId
                ? _value.actorId
                : actorId // ignore: cast_nullable_to_non_nullable
                      as String,
            actorName: null == actorName
                ? _value.actorName
                : actorName // ignore: cast_nullable_to_non_nullable
                      as String,
            timestamp: null == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                      as DateTime,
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
abstract class _$$ActivityLogImplCopyWith<$Res>
    implements $ActivityLogCopyWith<$Res> {
  factory _$$ActivityLogImplCopyWith(
    _$ActivityLogImpl value,
    $Res Function(_$ActivityLogImpl) then,
  ) = __$$ActivityLogImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String enquiryId,
    String action,
    String description,
    String actorId,
    String actorName,
    DateTime timestamp,
    Map<String, dynamic>? metadata,
  });
}

/// @nodoc
class __$$ActivityLogImplCopyWithImpl<$Res>
    extends _$ActivityLogCopyWithImpl<$Res, _$ActivityLogImpl>
    implements _$$ActivityLogImplCopyWith<$Res> {
  __$$ActivityLogImplCopyWithImpl(
    _$ActivityLogImpl _value,
    $Res Function(_$ActivityLogImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ActivityLog
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? enquiryId = null,
    Object? action = null,
    Object? description = null,
    Object? actorId = null,
    Object? actorName = null,
    Object? timestamp = null,
    Object? metadata = freezed,
  }) {
    return _then(
      _$ActivityLogImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        enquiryId: null == enquiryId
            ? _value.enquiryId
            : enquiryId // ignore: cast_nullable_to_non_nullable
                  as String,
        action: null == action
            ? _value.action
            : action // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        actorId: null == actorId
            ? _value.actorId
            : actorId // ignore: cast_nullable_to_non_nullable
                  as String,
        actorName: null == actorName
            ? _value.actorName
            : actorName // ignore: cast_nullable_to_non_nullable
                  as String,
        timestamp: null == timestamp
            ? _value.timestamp
            : timestamp // ignore: cast_nullable_to_non_nullable
                  as DateTime,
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
class _$ActivityLogImpl extends _ActivityLog {
  const _$ActivityLogImpl({
    required this.id,
    required this.enquiryId,
    required this.action,
    required this.description,
    required this.actorId,
    required this.actorName,
    required this.timestamp,
    final Map<String, dynamic>? metadata,
  }) : _metadata = metadata,
       super._();

  factory _$ActivityLogImpl.fromJson(Map<String, dynamic> json) =>
      _$$ActivityLogImplFromJson(json);

  @override
  final String id;
  @override
  final String enquiryId;
  @override
  final String action;
  @override
  final String description;
  @override
  final String actorId;
  @override
  final String actorName;
  @override
  final DateTime timestamp;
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
    return 'ActivityLog(id: $id, enquiryId: $enquiryId, action: $action, description: $description, actorId: $actorId, actorName: $actorName, timestamp: $timestamp, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ActivityLogImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.enquiryId, enquiryId) ||
                other.enquiryId == enquiryId) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.actorId, actorId) || other.actorId == actorId) &&
            (identical(other.actorName, actorName) ||
                other.actorName == actorName) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    enquiryId,
    action,
    description,
    actorId,
    actorName,
    timestamp,
    const DeepCollectionEquality().hash(_metadata),
  );

  /// Create a copy of ActivityLog
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ActivityLogImplCopyWith<_$ActivityLogImpl> get copyWith =>
      __$$ActivityLogImplCopyWithImpl<_$ActivityLogImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ActivityLogImplToJson(this);
  }
}

abstract class _ActivityLog extends ActivityLog {
  const factory _ActivityLog({
    required final String id,
    required final String enquiryId,
    required final String action,
    required final String description,
    required final String actorId,
    required final String actorName,
    required final DateTime timestamp,
    final Map<String, dynamic>? metadata,
  }) = _$ActivityLogImpl;
  const _ActivityLog._() : super._();

  factory _ActivityLog.fromJson(Map<String, dynamic> json) =
      _$ActivityLogImpl.fromJson;

  @override
  String get id;
  @override
  String get enquiryId;
  @override
  String get action;
  @override
  String get description;
  @override
  String get actorId;
  @override
  String get actorName;
  @override
  DateTime get timestamp;
  @override
  Map<String, dynamic>? get metadata;

  /// Create a copy of ActivityLog
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ActivityLogImplCopyWith<_$ActivityLogImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$ActivityLogAction {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() created,
    required TResult Function() updated,
    required TResult Function(String oldStatus, String newStatus) statusChanged,
    required TResult Function(String assigneeName) assigned,
    required TResult Function(String previousAssigneeName) unassigned,
    required TResult Function(String comment) commented,
    required TResult Function() deleted,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? created,
    TResult? Function()? updated,
    TResult? Function(String oldStatus, String newStatus)? statusChanged,
    TResult? Function(String assigneeName)? assigned,
    TResult? Function(String previousAssigneeName)? unassigned,
    TResult? Function(String comment)? commented,
    TResult? Function()? deleted,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? created,
    TResult Function()? updated,
    TResult Function(String oldStatus, String newStatus)? statusChanged,
    TResult Function(String assigneeName)? assigned,
    TResult Function(String previousAssigneeName)? unassigned,
    TResult Function(String comment)? commented,
    TResult Function()? deleted,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Created value) created,
    required TResult Function(Updated value) updated,
    required TResult Function(StatusChanged value) statusChanged,
    required TResult Function(Assigned value) assigned,
    required TResult Function(Unassigned value) unassigned,
    required TResult Function(Commented value) commented,
    required TResult Function(Deleted value) deleted,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Created value)? created,
    TResult? Function(Updated value)? updated,
    TResult? Function(StatusChanged value)? statusChanged,
    TResult? Function(Assigned value)? assigned,
    TResult? Function(Unassigned value)? unassigned,
    TResult? Function(Commented value)? commented,
    TResult? Function(Deleted value)? deleted,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Created value)? created,
    TResult Function(Updated value)? updated,
    TResult Function(StatusChanged value)? statusChanged,
    TResult Function(Assigned value)? assigned,
    TResult Function(Unassigned value)? unassigned,
    TResult Function(Commented value)? commented,
    TResult Function(Deleted value)? deleted,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ActivityLogActionCopyWith<$Res> {
  factory $ActivityLogActionCopyWith(
    ActivityLogAction value,
    $Res Function(ActivityLogAction) then,
  ) = _$ActivityLogActionCopyWithImpl<$Res, ActivityLogAction>;
}

/// @nodoc
class _$ActivityLogActionCopyWithImpl<$Res, $Val extends ActivityLogAction>
    implements $ActivityLogActionCopyWith<$Res> {
  _$ActivityLogActionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ActivityLogAction
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$CreatedImplCopyWith<$Res> {
  factory _$$CreatedImplCopyWith(
    _$CreatedImpl value,
    $Res Function(_$CreatedImpl) then,
  ) = __$$CreatedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$CreatedImplCopyWithImpl<$Res>
    extends _$ActivityLogActionCopyWithImpl<$Res, _$CreatedImpl>
    implements _$$CreatedImplCopyWith<$Res> {
  __$$CreatedImplCopyWithImpl(
    _$CreatedImpl _value,
    $Res Function(_$CreatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ActivityLogAction
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$CreatedImpl extends Created {
  const _$CreatedImpl() : super._();

  @override
  String toString() {
    return 'ActivityLogAction.created()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$CreatedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() created,
    required TResult Function() updated,
    required TResult Function(String oldStatus, String newStatus) statusChanged,
    required TResult Function(String assigneeName) assigned,
    required TResult Function(String previousAssigneeName) unassigned,
    required TResult Function(String comment) commented,
    required TResult Function() deleted,
  }) {
    return created();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? created,
    TResult? Function()? updated,
    TResult? Function(String oldStatus, String newStatus)? statusChanged,
    TResult? Function(String assigneeName)? assigned,
    TResult? Function(String previousAssigneeName)? unassigned,
    TResult? Function(String comment)? commented,
    TResult? Function()? deleted,
  }) {
    return created?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? created,
    TResult Function()? updated,
    TResult Function(String oldStatus, String newStatus)? statusChanged,
    TResult Function(String assigneeName)? assigned,
    TResult Function(String previousAssigneeName)? unassigned,
    TResult Function(String comment)? commented,
    TResult Function()? deleted,
    required TResult orElse(),
  }) {
    if (created != null) {
      return created();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Created value) created,
    required TResult Function(Updated value) updated,
    required TResult Function(StatusChanged value) statusChanged,
    required TResult Function(Assigned value) assigned,
    required TResult Function(Unassigned value) unassigned,
    required TResult Function(Commented value) commented,
    required TResult Function(Deleted value) deleted,
  }) {
    return created(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Created value)? created,
    TResult? Function(Updated value)? updated,
    TResult? Function(StatusChanged value)? statusChanged,
    TResult? Function(Assigned value)? assigned,
    TResult? Function(Unassigned value)? unassigned,
    TResult? Function(Commented value)? commented,
    TResult? Function(Deleted value)? deleted,
  }) {
    return created?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Created value)? created,
    TResult Function(Updated value)? updated,
    TResult Function(StatusChanged value)? statusChanged,
    TResult Function(Assigned value)? assigned,
    TResult Function(Unassigned value)? unassigned,
    TResult Function(Commented value)? commented,
    TResult Function(Deleted value)? deleted,
    required TResult orElse(),
  }) {
    if (created != null) {
      return created(this);
    }
    return orElse();
  }
}

abstract class Created extends ActivityLogAction {
  const factory Created() = _$CreatedImpl;
  const Created._() : super._();
}

/// @nodoc
abstract class _$$UpdatedImplCopyWith<$Res> {
  factory _$$UpdatedImplCopyWith(
    _$UpdatedImpl value,
    $Res Function(_$UpdatedImpl) then,
  ) = __$$UpdatedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$UpdatedImplCopyWithImpl<$Res>
    extends _$ActivityLogActionCopyWithImpl<$Res, _$UpdatedImpl>
    implements _$$UpdatedImplCopyWith<$Res> {
  __$$UpdatedImplCopyWithImpl(
    _$UpdatedImpl _value,
    $Res Function(_$UpdatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ActivityLogAction
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$UpdatedImpl extends Updated {
  const _$UpdatedImpl() : super._();

  @override
  String toString() {
    return 'ActivityLogAction.updated()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$UpdatedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() created,
    required TResult Function() updated,
    required TResult Function(String oldStatus, String newStatus) statusChanged,
    required TResult Function(String assigneeName) assigned,
    required TResult Function(String previousAssigneeName) unassigned,
    required TResult Function(String comment) commented,
    required TResult Function() deleted,
  }) {
    return updated();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? created,
    TResult? Function()? updated,
    TResult? Function(String oldStatus, String newStatus)? statusChanged,
    TResult? Function(String assigneeName)? assigned,
    TResult? Function(String previousAssigneeName)? unassigned,
    TResult? Function(String comment)? commented,
    TResult? Function()? deleted,
  }) {
    return updated?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? created,
    TResult Function()? updated,
    TResult Function(String oldStatus, String newStatus)? statusChanged,
    TResult Function(String assigneeName)? assigned,
    TResult Function(String previousAssigneeName)? unassigned,
    TResult Function(String comment)? commented,
    TResult Function()? deleted,
    required TResult orElse(),
  }) {
    if (updated != null) {
      return updated();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Created value) created,
    required TResult Function(Updated value) updated,
    required TResult Function(StatusChanged value) statusChanged,
    required TResult Function(Assigned value) assigned,
    required TResult Function(Unassigned value) unassigned,
    required TResult Function(Commented value) commented,
    required TResult Function(Deleted value) deleted,
  }) {
    return updated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Created value)? created,
    TResult? Function(Updated value)? updated,
    TResult? Function(StatusChanged value)? statusChanged,
    TResult? Function(Assigned value)? assigned,
    TResult? Function(Unassigned value)? unassigned,
    TResult? Function(Commented value)? commented,
    TResult? Function(Deleted value)? deleted,
  }) {
    return updated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Created value)? created,
    TResult Function(Updated value)? updated,
    TResult Function(StatusChanged value)? statusChanged,
    TResult Function(Assigned value)? assigned,
    TResult Function(Unassigned value)? unassigned,
    TResult Function(Commented value)? commented,
    TResult Function(Deleted value)? deleted,
    required TResult orElse(),
  }) {
    if (updated != null) {
      return updated(this);
    }
    return orElse();
  }
}

abstract class Updated extends ActivityLogAction {
  const factory Updated() = _$UpdatedImpl;
  const Updated._() : super._();
}

/// @nodoc
abstract class _$$StatusChangedImplCopyWith<$Res> {
  factory _$$StatusChangedImplCopyWith(
    _$StatusChangedImpl value,
    $Res Function(_$StatusChangedImpl) then,
  ) = __$$StatusChangedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String oldStatus, String newStatus});
}

/// @nodoc
class __$$StatusChangedImplCopyWithImpl<$Res>
    extends _$ActivityLogActionCopyWithImpl<$Res, _$StatusChangedImpl>
    implements _$$StatusChangedImplCopyWith<$Res> {
  __$$StatusChangedImplCopyWithImpl(
    _$StatusChangedImpl _value,
    $Res Function(_$StatusChangedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ActivityLogAction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? oldStatus = null, Object? newStatus = null}) {
    return _then(
      _$StatusChangedImpl(
        null == oldStatus
            ? _value.oldStatus
            : oldStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        null == newStatus
            ? _value.newStatus
            : newStatus // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$StatusChangedImpl extends StatusChanged {
  const _$StatusChangedImpl(this.oldStatus, this.newStatus) : super._();

  @override
  final String oldStatus;
  @override
  final String newStatus;

  @override
  String toString() {
    return 'ActivityLogAction.statusChanged(oldStatus: $oldStatus, newStatus: $newStatus)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StatusChangedImpl &&
            (identical(other.oldStatus, oldStatus) ||
                other.oldStatus == oldStatus) &&
            (identical(other.newStatus, newStatus) ||
                other.newStatus == newStatus));
  }

  @override
  int get hashCode => Object.hash(runtimeType, oldStatus, newStatus);

  /// Create a copy of ActivityLogAction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StatusChangedImplCopyWith<_$StatusChangedImpl> get copyWith =>
      __$$StatusChangedImplCopyWithImpl<_$StatusChangedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() created,
    required TResult Function() updated,
    required TResult Function(String oldStatus, String newStatus) statusChanged,
    required TResult Function(String assigneeName) assigned,
    required TResult Function(String previousAssigneeName) unassigned,
    required TResult Function(String comment) commented,
    required TResult Function() deleted,
  }) {
    return statusChanged(oldStatus, newStatus);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? created,
    TResult? Function()? updated,
    TResult? Function(String oldStatus, String newStatus)? statusChanged,
    TResult? Function(String assigneeName)? assigned,
    TResult? Function(String previousAssigneeName)? unassigned,
    TResult? Function(String comment)? commented,
    TResult? Function()? deleted,
  }) {
    return statusChanged?.call(oldStatus, newStatus);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? created,
    TResult Function()? updated,
    TResult Function(String oldStatus, String newStatus)? statusChanged,
    TResult Function(String assigneeName)? assigned,
    TResult Function(String previousAssigneeName)? unassigned,
    TResult Function(String comment)? commented,
    TResult Function()? deleted,
    required TResult orElse(),
  }) {
    if (statusChanged != null) {
      return statusChanged(oldStatus, newStatus);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Created value) created,
    required TResult Function(Updated value) updated,
    required TResult Function(StatusChanged value) statusChanged,
    required TResult Function(Assigned value) assigned,
    required TResult Function(Unassigned value) unassigned,
    required TResult Function(Commented value) commented,
    required TResult Function(Deleted value) deleted,
  }) {
    return statusChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Created value)? created,
    TResult? Function(Updated value)? updated,
    TResult? Function(StatusChanged value)? statusChanged,
    TResult? Function(Assigned value)? assigned,
    TResult? Function(Unassigned value)? unassigned,
    TResult? Function(Commented value)? commented,
    TResult? Function(Deleted value)? deleted,
  }) {
    return statusChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Created value)? created,
    TResult Function(Updated value)? updated,
    TResult Function(StatusChanged value)? statusChanged,
    TResult Function(Assigned value)? assigned,
    TResult Function(Unassigned value)? unassigned,
    TResult Function(Commented value)? commented,
    TResult Function(Deleted value)? deleted,
    required TResult orElse(),
  }) {
    if (statusChanged != null) {
      return statusChanged(this);
    }
    return orElse();
  }
}

abstract class StatusChanged extends ActivityLogAction {
  const factory StatusChanged(final String oldStatus, final String newStatus) =
      _$StatusChangedImpl;
  const StatusChanged._() : super._();

  String get oldStatus;
  String get newStatus;

  /// Create a copy of ActivityLogAction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StatusChangedImplCopyWith<_$StatusChangedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AssignedImplCopyWith<$Res> {
  factory _$$AssignedImplCopyWith(
    _$AssignedImpl value,
    $Res Function(_$AssignedImpl) then,
  ) = __$$AssignedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String assigneeName});
}

/// @nodoc
class __$$AssignedImplCopyWithImpl<$Res>
    extends _$ActivityLogActionCopyWithImpl<$Res, _$AssignedImpl>
    implements _$$AssignedImplCopyWith<$Res> {
  __$$AssignedImplCopyWithImpl(
    _$AssignedImpl _value,
    $Res Function(_$AssignedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ActivityLogAction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? assigneeName = null}) {
    return _then(
      _$AssignedImpl(
        null == assigneeName
            ? _value.assigneeName
            : assigneeName // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$AssignedImpl extends Assigned {
  const _$AssignedImpl(this.assigneeName) : super._();

  @override
  final String assigneeName;

  @override
  String toString() {
    return 'ActivityLogAction.assigned(assigneeName: $assigneeName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AssignedImpl &&
            (identical(other.assigneeName, assigneeName) ||
                other.assigneeName == assigneeName));
  }

  @override
  int get hashCode => Object.hash(runtimeType, assigneeName);

  /// Create a copy of ActivityLogAction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AssignedImplCopyWith<_$AssignedImpl> get copyWith =>
      __$$AssignedImplCopyWithImpl<_$AssignedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() created,
    required TResult Function() updated,
    required TResult Function(String oldStatus, String newStatus) statusChanged,
    required TResult Function(String assigneeName) assigned,
    required TResult Function(String previousAssigneeName) unassigned,
    required TResult Function(String comment) commented,
    required TResult Function() deleted,
  }) {
    return assigned(assigneeName);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? created,
    TResult? Function()? updated,
    TResult? Function(String oldStatus, String newStatus)? statusChanged,
    TResult? Function(String assigneeName)? assigned,
    TResult? Function(String previousAssigneeName)? unassigned,
    TResult? Function(String comment)? commented,
    TResult? Function()? deleted,
  }) {
    return assigned?.call(assigneeName);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? created,
    TResult Function()? updated,
    TResult Function(String oldStatus, String newStatus)? statusChanged,
    TResult Function(String assigneeName)? assigned,
    TResult Function(String previousAssigneeName)? unassigned,
    TResult Function(String comment)? commented,
    TResult Function()? deleted,
    required TResult orElse(),
  }) {
    if (assigned != null) {
      return assigned(assigneeName);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Created value) created,
    required TResult Function(Updated value) updated,
    required TResult Function(StatusChanged value) statusChanged,
    required TResult Function(Assigned value) assigned,
    required TResult Function(Unassigned value) unassigned,
    required TResult Function(Commented value) commented,
    required TResult Function(Deleted value) deleted,
  }) {
    return assigned(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Created value)? created,
    TResult? Function(Updated value)? updated,
    TResult? Function(StatusChanged value)? statusChanged,
    TResult? Function(Assigned value)? assigned,
    TResult? Function(Unassigned value)? unassigned,
    TResult? Function(Commented value)? commented,
    TResult? Function(Deleted value)? deleted,
  }) {
    return assigned?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Created value)? created,
    TResult Function(Updated value)? updated,
    TResult Function(StatusChanged value)? statusChanged,
    TResult Function(Assigned value)? assigned,
    TResult Function(Unassigned value)? unassigned,
    TResult Function(Commented value)? commented,
    TResult Function(Deleted value)? deleted,
    required TResult orElse(),
  }) {
    if (assigned != null) {
      return assigned(this);
    }
    return orElse();
  }
}

abstract class Assigned extends ActivityLogAction {
  const factory Assigned(final String assigneeName) = _$AssignedImpl;
  const Assigned._() : super._();

  String get assigneeName;

  /// Create a copy of ActivityLogAction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AssignedImplCopyWith<_$AssignedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UnassignedImplCopyWith<$Res> {
  factory _$$UnassignedImplCopyWith(
    _$UnassignedImpl value,
    $Res Function(_$UnassignedImpl) then,
  ) = __$$UnassignedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String previousAssigneeName});
}

/// @nodoc
class __$$UnassignedImplCopyWithImpl<$Res>
    extends _$ActivityLogActionCopyWithImpl<$Res, _$UnassignedImpl>
    implements _$$UnassignedImplCopyWith<$Res> {
  __$$UnassignedImplCopyWithImpl(
    _$UnassignedImpl _value,
    $Res Function(_$UnassignedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ActivityLogAction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? previousAssigneeName = null}) {
    return _then(
      _$UnassignedImpl(
        null == previousAssigneeName
            ? _value.previousAssigneeName
            : previousAssigneeName // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$UnassignedImpl extends Unassigned {
  const _$UnassignedImpl(this.previousAssigneeName) : super._();

  @override
  final String previousAssigneeName;

  @override
  String toString() {
    return 'ActivityLogAction.unassigned(previousAssigneeName: $previousAssigneeName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnassignedImpl &&
            (identical(other.previousAssigneeName, previousAssigneeName) ||
                other.previousAssigneeName == previousAssigneeName));
  }

  @override
  int get hashCode => Object.hash(runtimeType, previousAssigneeName);

  /// Create a copy of ActivityLogAction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UnassignedImplCopyWith<_$UnassignedImpl> get copyWith =>
      __$$UnassignedImplCopyWithImpl<_$UnassignedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() created,
    required TResult Function() updated,
    required TResult Function(String oldStatus, String newStatus) statusChanged,
    required TResult Function(String assigneeName) assigned,
    required TResult Function(String previousAssigneeName) unassigned,
    required TResult Function(String comment) commented,
    required TResult Function() deleted,
  }) {
    return unassigned(previousAssigneeName);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? created,
    TResult? Function()? updated,
    TResult? Function(String oldStatus, String newStatus)? statusChanged,
    TResult? Function(String assigneeName)? assigned,
    TResult? Function(String previousAssigneeName)? unassigned,
    TResult? Function(String comment)? commented,
    TResult? Function()? deleted,
  }) {
    return unassigned?.call(previousAssigneeName);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? created,
    TResult Function()? updated,
    TResult Function(String oldStatus, String newStatus)? statusChanged,
    TResult Function(String assigneeName)? assigned,
    TResult Function(String previousAssigneeName)? unassigned,
    TResult Function(String comment)? commented,
    TResult Function()? deleted,
    required TResult orElse(),
  }) {
    if (unassigned != null) {
      return unassigned(previousAssigneeName);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Created value) created,
    required TResult Function(Updated value) updated,
    required TResult Function(StatusChanged value) statusChanged,
    required TResult Function(Assigned value) assigned,
    required TResult Function(Unassigned value) unassigned,
    required TResult Function(Commented value) commented,
    required TResult Function(Deleted value) deleted,
  }) {
    return unassigned(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Created value)? created,
    TResult? Function(Updated value)? updated,
    TResult? Function(StatusChanged value)? statusChanged,
    TResult? Function(Assigned value)? assigned,
    TResult? Function(Unassigned value)? unassigned,
    TResult? Function(Commented value)? commented,
    TResult? Function(Deleted value)? deleted,
  }) {
    return unassigned?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Created value)? created,
    TResult Function(Updated value)? updated,
    TResult Function(StatusChanged value)? statusChanged,
    TResult Function(Assigned value)? assigned,
    TResult Function(Unassigned value)? unassigned,
    TResult Function(Commented value)? commented,
    TResult Function(Deleted value)? deleted,
    required TResult orElse(),
  }) {
    if (unassigned != null) {
      return unassigned(this);
    }
    return orElse();
  }
}

abstract class Unassigned extends ActivityLogAction {
  const factory Unassigned(final String previousAssigneeName) =
      _$UnassignedImpl;
  const Unassigned._() : super._();

  String get previousAssigneeName;

  /// Create a copy of ActivityLogAction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UnassignedImplCopyWith<_$UnassignedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CommentedImplCopyWith<$Res> {
  factory _$$CommentedImplCopyWith(
    _$CommentedImpl value,
    $Res Function(_$CommentedImpl) then,
  ) = __$$CommentedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String comment});
}

/// @nodoc
class __$$CommentedImplCopyWithImpl<$Res>
    extends _$ActivityLogActionCopyWithImpl<$Res, _$CommentedImpl>
    implements _$$CommentedImplCopyWith<$Res> {
  __$$CommentedImplCopyWithImpl(
    _$CommentedImpl _value,
    $Res Function(_$CommentedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ActivityLogAction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? comment = null}) {
    return _then(
      _$CommentedImpl(
        null == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$CommentedImpl extends Commented {
  const _$CommentedImpl(this.comment) : super._();

  @override
  final String comment;

  @override
  String toString() {
    return 'ActivityLogAction.commented(comment: $comment)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommentedImpl &&
            (identical(other.comment, comment) || other.comment == comment));
  }

  @override
  int get hashCode => Object.hash(runtimeType, comment);

  /// Create a copy of ActivityLogAction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CommentedImplCopyWith<_$CommentedImpl> get copyWith =>
      __$$CommentedImplCopyWithImpl<_$CommentedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() created,
    required TResult Function() updated,
    required TResult Function(String oldStatus, String newStatus) statusChanged,
    required TResult Function(String assigneeName) assigned,
    required TResult Function(String previousAssigneeName) unassigned,
    required TResult Function(String comment) commented,
    required TResult Function() deleted,
  }) {
    return commented(comment);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? created,
    TResult? Function()? updated,
    TResult? Function(String oldStatus, String newStatus)? statusChanged,
    TResult? Function(String assigneeName)? assigned,
    TResult? Function(String previousAssigneeName)? unassigned,
    TResult? Function(String comment)? commented,
    TResult? Function()? deleted,
  }) {
    return commented?.call(comment);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? created,
    TResult Function()? updated,
    TResult Function(String oldStatus, String newStatus)? statusChanged,
    TResult Function(String assigneeName)? assigned,
    TResult Function(String previousAssigneeName)? unassigned,
    TResult Function(String comment)? commented,
    TResult Function()? deleted,
    required TResult orElse(),
  }) {
    if (commented != null) {
      return commented(comment);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Created value) created,
    required TResult Function(Updated value) updated,
    required TResult Function(StatusChanged value) statusChanged,
    required TResult Function(Assigned value) assigned,
    required TResult Function(Unassigned value) unassigned,
    required TResult Function(Commented value) commented,
    required TResult Function(Deleted value) deleted,
  }) {
    return commented(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Created value)? created,
    TResult? Function(Updated value)? updated,
    TResult? Function(StatusChanged value)? statusChanged,
    TResult? Function(Assigned value)? assigned,
    TResult? Function(Unassigned value)? unassigned,
    TResult? Function(Commented value)? commented,
    TResult? Function(Deleted value)? deleted,
  }) {
    return commented?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Created value)? created,
    TResult Function(Updated value)? updated,
    TResult Function(StatusChanged value)? statusChanged,
    TResult Function(Assigned value)? assigned,
    TResult Function(Unassigned value)? unassigned,
    TResult Function(Commented value)? commented,
    TResult Function(Deleted value)? deleted,
    required TResult orElse(),
  }) {
    if (commented != null) {
      return commented(this);
    }
    return orElse();
  }
}

abstract class Commented extends ActivityLogAction {
  const factory Commented(final String comment) = _$CommentedImpl;
  const Commented._() : super._();

  String get comment;

  /// Create a copy of ActivityLogAction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CommentedImplCopyWith<_$CommentedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DeletedImplCopyWith<$Res> {
  factory _$$DeletedImplCopyWith(
    _$DeletedImpl value,
    $Res Function(_$DeletedImpl) then,
  ) = __$$DeletedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$DeletedImplCopyWithImpl<$Res>
    extends _$ActivityLogActionCopyWithImpl<$Res, _$DeletedImpl>
    implements _$$DeletedImplCopyWith<$Res> {
  __$$DeletedImplCopyWithImpl(
    _$DeletedImpl _value,
    $Res Function(_$DeletedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ActivityLogAction
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$DeletedImpl extends Deleted {
  const _$DeletedImpl() : super._();

  @override
  String toString() {
    return 'ActivityLogAction.deleted()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$DeletedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() created,
    required TResult Function() updated,
    required TResult Function(String oldStatus, String newStatus) statusChanged,
    required TResult Function(String assigneeName) assigned,
    required TResult Function(String previousAssigneeName) unassigned,
    required TResult Function(String comment) commented,
    required TResult Function() deleted,
  }) {
    return deleted();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? created,
    TResult? Function()? updated,
    TResult? Function(String oldStatus, String newStatus)? statusChanged,
    TResult? Function(String assigneeName)? assigned,
    TResult? Function(String previousAssigneeName)? unassigned,
    TResult? Function(String comment)? commented,
    TResult? Function()? deleted,
  }) {
    return deleted?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? created,
    TResult Function()? updated,
    TResult Function(String oldStatus, String newStatus)? statusChanged,
    TResult Function(String assigneeName)? assigned,
    TResult Function(String previousAssigneeName)? unassigned,
    TResult Function(String comment)? commented,
    TResult Function()? deleted,
    required TResult orElse(),
  }) {
    if (deleted != null) {
      return deleted();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Created value) created,
    required TResult Function(Updated value) updated,
    required TResult Function(StatusChanged value) statusChanged,
    required TResult Function(Assigned value) assigned,
    required TResult Function(Unassigned value) unassigned,
    required TResult Function(Commented value) commented,
    required TResult Function(Deleted value) deleted,
  }) {
    return deleted(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Created value)? created,
    TResult? Function(Updated value)? updated,
    TResult? Function(StatusChanged value)? statusChanged,
    TResult? Function(Assigned value)? assigned,
    TResult? Function(Unassigned value)? unassigned,
    TResult? Function(Commented value)? commented,
    TResult? Function(Deleted value)? deleted,
  }) {
    return deleted?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Created value)? created,
    TResult Function(Updated value)? updated,
    TResult Function(StatusChanged value)? statusChanged,
    TResult Function(Assigned value)? assigned,
    TResult Function(Unassigned value)? unassigned,
    TResult Function(Commented value)? commented,
    TResult Function(Deleted value)? deleted,
    required TResult orElse(),
  }) {
    if (deleted != null) {
      return deleted(this);
    }
    return orElse();
  }
}

abstract class Deleted extends ActivityLogAction {
  const factory Deleted() = _$DeletedImpl;
  const Deleted._() : super._();
}
