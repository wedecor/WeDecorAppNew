// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

DashboardData _$DashboardDataFromJson(Map<String, dynamic> json) {
  return _DashboardData.fromJson(json);
}

/// @nodoc
mixin _$DashboardData {
  DashboardKpis get kpis => throw _privateConstructorUsedError;
  List<DailyEnquiryCount> get weeklyTrend => throw _privateConstructorUsedError;
  List<EventTypeCount> get topEventTypes => throw _privateConstructorUsedError;
  DateTime get lastUpdated => throw _privateConstructorUsedError;

  /// Serializes this DashboardData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DashboardData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DashboardDataCopyWith<DashboardData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DashboardDataCopyWith<$Res> {
  factory $DashboardDataCopyWith(
    DashboardData value,
    $Res Function(DashboardData) then,
  ) = _$DashboardDataCopyWithImpl<$Res, DashboardData>;
  @useResult
  $Res call({
    DashboardKpis kpis,
    List<DailyEnquiryCount> weeklyTrend,
    List<EventTypeCount> topEventTypes,
    DateTime lastUpdated,
  });

  $DashboardKpisCopyWith<$Res> get kpis;
}

/// @nodoc
class _$DashboardDataCopyWithImpl<$Res, $Val extends DashboardData>
    implements $DashboardDataCopyWith<$Res> {
  _$DashboardDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DashboardData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kpis = null,
    Object? weeklyTrend = null,
    Object? topEventTypes = null,
    Object? lastUpdated = null,
  }) {
    return _then(
      _value.copyWith(
            kpis: null == kpis
                ? _value.kpis
                : kpis // ignore: cast_nullable_to_non_nullable
                      as DashboardKpis,
            weeklyTrend: null == weeklyTrend
                ? _value.weeklyTrend
                : weeklyTrend // ignore: cast_nullable_to_non_nullable
                      as List<DailyEnquiryCount>,
            topEventTypes: null == topEventTypes
                ? _value.topEventTypes
                : topEventTypes // ignore: cast_nullable_to_non_nullable
                      as List<EventTypeCount>,
            lastUpdated: null == lastUpdated
                ? _value.lastUpdated
                : lastUpdated // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }

  /// Create a copy of DashboardData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DashboardKpisCopyWith<$Res> get kpis {
    return $DashboardKpisCopyWith<$Res>(_value.kpis, (value) {
      return _then(_value.copyWith(kpis: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DashboardDataImplCopyWith<$Res>
    implements $DashboardDataCopyWith<$Res> {
  factory _$$DashboardDataImplCopyWith(
    _$DashboardDataImpl value,
    $Res Function(_$DashboardDataImpl) then,
  ) = __$$DashboardDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    DashboardKpis kpis,
    List<DailyEnquiryCount> weeklyTrend,
    List<EventTypeCount> topEventTypes,
    DateTime lastUpdated,
  });

  @override
  $DashboardKpisCopyWith<$Res> get kpis;
}

/// @nodoc
class __$$DashboardDataImplCopyWithImpl<$Res>
    extends _$DashboardDataCopyWithImpl<$Res, _$DashboardDataImpl>
    implements _$$DashboardDataImplCopyWith<$Res> {
  __$$DashboardDataImplCopyWithImpl(
    _$DashboardDataImpl _value,
    $Res Function(_$DashboardDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DashboardData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kpis = null,
    Object? weeklyTrend = null,
    Object? topEventTypes = null,
    Object? lastUpdated = null,
  }) {
    return _then(
      _$DashboardDataImpl(
        kpis: null == kpis
            ? _value.kpis
            : kpis // ignore: cast_nullable_to_non_nullable
                  as DashboardKpis,
        weeklyTrend: null == weeklyTrend
            ? _value._weeklyTrend
            : weeklyTrend // ignore: cast_nullable_to_non_nullable
                  as List<DailyEnquiryCount>,
        topEventTypes: null == topEventTypes
            ? _value._topEventTypes
            : topEventTypes // ignore: cast_nullable_to_non_nullable
                  as List<EventTypeCount>,
        lastUpdated: null == lastUpdated
            ? _value.lastUpdated
            : lastUpdated // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DashboardDataImpl implements _DashboardData {
  const _$DashboardDataImpl({
    required this.kpis,
    required final List<DailyEnquiryCount> weeklyTrend,
    required final List<EventTypeCount> topEventTypes,
    required this.lastUpdated,
  }) : _weeklyTrend = weeklyTrend,
       _topEventTypes = topEventTypes;

  factory _$DashboardDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$DashboardDataImplFromJson(json);

  @override
  final DashboardKpis kpis;
  final List<DailyEnquiryCount> _weeklyTrend;
  @override
  List<DailyEnquiryCount> get weeklyTrend {
    if (_weeklyTrend is EqualUnmodifiableListView) return _weeklyTrend;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_weeklyTrend);
  }

  final List<EventTypeCount> _topEventTypes;
  @override
  List<EventTypeCount> get topEventTypes {
    if (_topEventTypes is EqualUnmodifiableListView) return _topEventTypes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_topEventTypes);
  }

  @override
  final DateTime lastUpdated;

  @override
  String toString() {
    return 'DashboardData(kpis: $kpis, weeklyTrend: $weeklyTrend, topEventTypes: $topEventTypes, lastUpdated: $lastUpdated)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DashboardDataImpl &&
            (identical(other.kpis, kpis) || other.kpis == kpis) &&
            const DeepCollectionEquality().equals(
              other._weeklyTrend,
              _weeklyTrend,
            ) &&
            const DeepCollectionEquality().equals(
              other._topEventTypes,
              _topEventTypes,
            ) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    kpis,
    const DeepCollectionEquality().hash(_weeklyTrend),
    const DeepCollectionEquality().hash(_topEventTypes),
    lastUpdated,
  );

  /// Create a copy of DashboardData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DashboardDataImplCopyWith<_$DashboardDataImpl> get copyWith =>
      __$$DashboardDataImplCopyWithImpl<_$DashboardDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DashboardDataImplToJson(this);
  }
}

abstract class _DashboardData implements DashboardData {
  const factory _DashboardData({
    required final DashboardKpis kpis,
    required final List<DailyEnquiryCount> weeklyTrend,
    required final List<EventTypeCount> topEventTypes,
    required final DateTime lastUpdated,
  }) = _$DashboardDataImpl;

  factory _DashboardData.fromJson(Map<String, dynamic> json) =
      _$DashboardDataImpl.fromJson;

  @override
  DashboardKpis get kpis;
  @override
  List<DailyEnquiryCount> get weeklyTrend;
  @override
  List<EventTypeCount> get topEventTypes;
  @override
  DateTime get lastUpdated;

  /// Create a copy of DashboardData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DashboardDataImplCopyWith<_$DashboardDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DashboardKpis _$DashboardKpisFromJson(Map<String, dynamic> json) {
  return _DashboardKpis.fromJson(json);
}

/// @nodoc
mixin _$DashboardKpis {
  int get totalEnquiries => throw _privateConstructorUsedError;
  int get pendingEnquiries => throw _privateConstructorUsedError;
  int get completedEnquiries => throw _privateConstructorUsedError;
  int get assignedEnquiries => throw _privateConstructorUsedError;
  int get unassignedEnquiries => throw _privateConstructorUsedError;
  double get completionRate => throw _privateConstructorUsedError;
  double get averageResponseTime => throw _privateConstructorUsedError;

  /// Serializes this DashboardKpis to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DashboardKpis
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DashboardKpisCopyWith<DashboardKpis> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DashboardKpisCopyWith<$Res> {
  factory $DashboardKpisCopyWith(
    DashboardKpis value,
    $Res Function(DashboardKpis) then,
  ) = _$DashboardKpisCopyWithImpl<$Res, DashboardKpis>;
  @useResult
  $Res call({
    int totalEnquiries,
    int pendingEnquiries,
    int completedEnquiries,
    int assignedEnquiries,
    int unassignedEnquiries,
    double completionRate,
    double averageResponseTime,
  });
}

/// @nodoc
class _$DashboardKpisCopyWithImpl<$Res, $Val extends DashboardKpis>
    implements $DashboardKpisCopyWith<$Res> {
  _$DashboardKpisCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DashboardKpis
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalEnquiries = null,
    Object? pendingEnquiries = null,
    Object? completedEnquiries = null,
    Object? assignedEnquiries = null,
    Object? unassignedEnquiries = null,
    Object? completionRate = null,
    Object? averageResponseTime = null,
  }) {
    return _then(
      _value.copyWith(
            totalEnquiries: null == totalEnquiries
                ? _value.totalEnquiries
                : totalEnquiries // ignore: cast_nullable_to_non_nullable
                      as int,
            pendingEnquiries: null == pendingEnquiries
                ? _value.pendingEnquiries
                : pendingEnquiries // ignore: cast_nullable_to_non_nullable
                      as int,
            completedEnquiries: null == completedEnquiries
                ? _value.completedEnquiries
                : completedEnquiries // ignore: cast_nullable_to_non_nullable
                      as int,
            assignedEnquiries: null == assignedEnquiries
                ? _value.assignedEnquiries
                : assignedEnquiries // ignore: cast_nullable_to_non_nullable
                      as int,
            unassignedEnquiries: null == unassignedEnquiries
                ? _value.unassignedEnquiries
                : unassignedEnquiries // ignore: cast_nullable_to_non_nullable
                      as int,
            completionRate: null == completionRate
                ? _value.completionRate
                : completionRate // ignore: cast_nullable_to_non_nullable
                      as double,
            averageResponseTime: null == averageResponseTime
                ? _value.averageResponseTime
                : averageResponseTime // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DashboardKpisImplCopyWith<$Res>
    implements $DashboardKpisCopyWith<$Res> {
  factory _$$DashboardKpisImplCopyWith(
    _$DashboardKpisImpl value,
    $Res Function(_$DashboardKpisImpl) then,
  ) = __$$DashboardKpisImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int totalEnquiries,
    int pendingEnquiries,
    int completedEnquiries,
    int assignedEnquiries,
    int unassignedEnquiries,
    double completionRate,
    double averageResponseTime,
  });
}

/// @nodoc
class __$$DashboardKpisImplCopyWithImpl<$Res>
    extends _$DashboardKpisCopyWithImpl<$Res, _$DashboardKpisImpl>
    implements _$$DashboardKpisImplCopyWith<$Res> {
  __$$DashboardKpisImplCopyWithImpl(
    _$DashboardKpisImpl _value,
    $Res Function(_$DashboardKpisImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DashboardKpis
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalEnquiries = null,
    Object? pendingEnquiries = null,
    Object? completedEnquiries = null,
    Object? assignedEnquiries = null,
    Object? unassignedEnquiries = null,
    Object? completionRate = null,
    Object? averageResponseTime = null,
  }) {
    return _then(
      _$DashboardKpisImpl(
        totalEnquiries: null == totalEnquiries
            ? _value.totalEnquiries
            : totalEnquiries // ignore: cast_nullable_to_non_nullable
                  as int,
        pendingEnquiries: null == pendingEnquiries
            ? _value.pendingEnquiries
            : pendingEnquiries // ignore: cast_nullable_to_non_nullable
                  as int,
        completedEnquiries: null == completedEnquiries
            ? _value.completedEnquiries
            : completedEnquiries // ignore: cast_nullable_to_non_nullable
                  as int,
        assignedEnquiries: null == assignedEnquiries
            ? _value.assignedEnquiries
            : assignedEnquiries // ignore: cast_nullable_to_non_nullable
                  as int,
        unassignedEnquiries: null == unassignedEnquiries
            ? _value.unassignedEnquiries
            : unassignedEnquiries // ignore: cast_nullable_to_non_nullable
                  as int,
        completionRate: null == completionRate
            ? _value.completionRate
            : completionRate // ignore: cast_nullable_to_non_nullable
                  as double,
        averageResponseTime: null == averageResponseTime
            ? _value.averageResponseTime
            : averageResponseTime // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DashboardKpisImpl implements _DashboardKpis {
  const _$DashboardKpisImpl({
    this.totalEnquiries = 0,
    this.pendingEnquiries = 0,
    this.completedEnquiries = 0,
    this.assignedEnquiries = 0,
    this.unassignedEnquiries = 0,
    this.completionRate = 0.0,
    this.averageResponseTime = 0.0,
  });

  factory _$DashboardKpisImpl.fromJson(Map<String, dynamic> json) =>
      _$$DashboardKpisImplFromJson(json);

  @override
  @JsonKey()
  final int totalEnquiries;
  @override
  @JsonKey()
  final int pendingEnquiries;
  @override
  @JsonKey()
  final int completedEnquiries;
  @override
  @JsonKey()
  final int assignedEnquiries;
  @override
  @JsonKey()
  final int unassignedEnquiries;
  @override
  @JsonKey()
  final double completionRate;
  @override
  @JsonKey()
  final double averageResponseTime;

  @override
  String toString() {
    return 'DashboardKpis(totalEnquiries: $totalEnquiries, pendingEnquiries: $pendingEnquiries, completedEnquiries: $completedEnquiries, assignedEnquiries: $assignedEnquiries, unassignedEnquiries: $unassignedEnquiries, completionRate: $completionRate, averageResponseTime: $averageResponseTime)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DashboardKpisImpl &&
            (identical(other.totalEnquiries, totalEnquiries) ||
                other.totalEnquiries == totalEnquiries) &&
            (identical(other.pendingEnquiries, pendingEnquiries) ||
                other.pendingEnquiries == pendingEnquiries) &&
            (identical(other.completedEnquiries, completedEnquiries) ||
                other.completedEnquiries == completedEnquiries) &&
            (identical(other.assignedEnquiries, assignedEnquiries) ||
                other.assignedEnquiries == assignedEnquiries) &&
            (identical(other.unassignedEnquiries, unassignedEnquiries) ||
                other.unassignedEnquiries == unassignedEnquiries) &&
            (identical(other.completionRate, completionRate) ||
                other.completionRate == completionRate) &&
            (identical(other.averageResponseTime, averageResponseTime) ||
                other.averageResponseTime == averageResponseTime));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    totalEnquiries,
    pendingEnquiries,
    completedEnquiries,
    assignedEnquiries,
    unassignedEnquiries,
    completionRate,
    averageResponseTime,
  );

  /// Create a copy of DashboardKpis
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DashboardKpisImplCopyWith<_$DashboardKpisImpl> get copyWith =>
      __$$DashboardKpisImplCopyWithImpl<_$DashboardKpisImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DashboardKpisImplToJson(this);
  }
}

abstract class _DashboardKpis implements DashboardKpis {
  const factory _DashboardKpis({
    final int totalEnquiries,
    final int pendingEnquiries,
    final int completedEnquiries,
    final int assignedEnquiries,
    final int unassignedEnquiries,
    final double completionRate,
    final double averageResponseTime,
  }) = _$DashboardKpisImpl;

  factory _DashboardKpis.fromJson(Map<String, dynamic> json) =
      _$DashboardKpisImpl.fromJson;

  @override
  int get totalEnquiries;
  @override
  int get pendingEnquiries;
  @override
  int get completedEnquiries;
  @override
  int get assignedEnquiries;
  @override
  int get unassignedEnquiries;
  @override
  double get completionRate;
  @override
  double get averageResponseTime;

  /// Create a copy of DashboardKpis
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DashboardKpisImplCopyWith<_$DashboardKpisImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DailyEnquiryCount _$DailyEnquiryCountFromJson(Map<String, dynamic> json) {
  return _DailyEnquiryCount.fromJson(json);
}

/// @nodoc
mixin _$DailyEnquiryCount {
  DateTime get date => throw _privateConstructorUsedError;
  int get count => throw _privateConstructorUsedError;

  /// Serializes this DailyEnquiryCount to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DailyEnquiryCount
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DailyEnquiryCountCopyWith<DailyEnquiryCount> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DailyEnquiryCountCopyWith<$Res> {
  factory $DailyEnquiryCountCopyWith(
    DailyEnquiryCount value,
    $Res Function(DailyEnquiryCount) then,
  ) = _$DailyEnquiryCountCopyWithImpl<$Res, DailyEnquiryCount>;
  @useResult
  $Res call({DateTime date, int count});
}

/// @nodoc
class _$DailyEnquiryCountCopyWithImpl<$Res, $Val extends DailyEnquiryCount>
    implements $DailyEnquiryCountCopyWith<$Res> {
  _$DailyEnquiryCountCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DailyEnquiryCount
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? date = null, Object? count = null}) {
    return _then(
      _value.copyWith(
            date: null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            count: null == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DailyEnquiryCountImplCopyWith<$Res>
    implements $DailyEnquiryCountCopyWith<$Res> {
  factory _$$DailyEnquiryCountImplCopyWith(
    _$DailyEnquiryCountImpl value,
    $Res Function(_$DailyEnquiryCountImpl) then,
  ) = __$$DailyEnquiryCountImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DateTime date, int count});
}

/// @nodoc
class __$$DailyEnquiryCountImplCopyWithImpl<$Res>
    extends _$DailyEnquiryCountCopyWithImpl<$Res, _$DailyEnquiryCountImpl>
    implements _$$DailyEnquiryCountImplCopyWith<$Res> {
  __$$DailyEnquiryCountImplCopyWithImpl(
    _$DailyEnquiryCountImpl _value,
    $Res Function(_$DailyEnquiryCountImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DailyEnquiryCount
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? date = null, Object? count = null}) {
    return _then(
      _$DailyEnquiryCountImpl(
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        count: null == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DailyEnquiryCountImpl implements _DailyEnquiryCount {
  const _$DailyEnquiryCountImpl({required this.date, this.count = 0});

  factory _$DailyEnquiryCountImpl.fromJson(Map<String, dynamic> json) =>
      _$$DailyEnquiryCountImplFromJson(json);

  @override
  final DateTime date;
  @override
  @JsonKey()
  final int count;

  @override
  String toString() {
    return 'DailyEnquiryCount(date: $date, count: $count)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DailyEnquiryCountImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.count, count) || other.count == count));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, date, count);

  /// Create a copy of DailyEnquiryCount
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DailyEnquiryCountImplCopyWith<_$DailyEnquiryCountImpl> get copyWith =>
      __$$DailyEnquiryCountImplCopyWithImpl<_$DailyEnquiryCountImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DailyEnquiryCountImplToJson(this);
  }
}

abstract class _DailyEnquiryCount implements DailyEnquiryCount {
  const factory _DailyEnquiryCount({
    required final DateTime date,
    final int count,
  }) = _$DailyEnquiryCountImpl;

  factory _DailyEnquiryCount.fromJson(Map<String, dynamic> json) =
      _$DailyEnquiryCountImpl.fromJson;

  @override
  DateTime get date;
  @override
  int get count;

  /// Create a copy of DailyEnquiryCount
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DailyEnquiryCountImplCopyWith<_$DailyEnquiryCountImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

EventTypeCount _$EventTypeCountFromJson(Map<String, dynamic> json) {
  return _EventTypeCount.fromJson(json);
}

/// @nodoc
mixin _$EventTypeCount {
  String get eventType => throw _privateConstructorUsedError;
  int get count => throw _privateConstructorUsedError;

  /// Serializes this EventTypeCount to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EventTypeCount
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EventTypeCountCopyWith<EventTypeCount> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EventTypeCountCopyWith<$Res> {
  factory $EventTypeCountCopyWith(
    EventTypeCount value,
    $Res Function(EventTypeCount) then,
  ) = _$EventTypeCountCopyWithImpl<$Res, EventTypeCount>;
  @useResult
  $Res call({String eventType, int count});
}

/// @nodoc
class _$EventTypeCountCopyWithImpl<$Res, $Val extends EventTypeCount>
    implements $EventTypeCountCopyWith<$Res> {
  _$EventTypeCountCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EventTypeCount
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? eventType = null, Object? count = null}) {
    return _then(
      _value.copyWith(
            eventType: null == eventType
                ? _value.eventType
                : eventType // ignore: cast_nullable_to_non_nullable
                      as String,
            count: null == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EventTypeCountImplCopyWith<$Res>
    implements $EventTypeCountCopyWith<$Res> {
  factory _$$EventTypeCountImplCopyWith(
    _$EventTypeCountImpl value,
    $Res Function(_$EventTypeCountImpl) then,
  ) = __$$EventTypeCountImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String eventType, int count});
}

/// @nodoc
class __$$EventTypeCountImplCopyWithImpl<$Res>
    extends _$EventTypeCountCopyWithImpl<$Res, _$EventTypeCountImpl>
    implements _$$EventTypeCountImplCopyWith<$Res> {
  __$$EventTypeCountImplCopyWithImpl(
    _$EventTypeCountImpl _value,
    $Res Function(_$EventTypeCountImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EventTypeCount
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? eventType = null, Object? count = null}) {
    return _then(
      _$EventTypeCountImpl(
        eventType: null == eventType
            ? _value.eventType
            : eventType // ignore: cast_nullable_to_non_nullable
                  as String,
        count: null == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EventTypeCountImpl implements _EventTypeCount {
  const _$EventTypeCountImpl({required this.eventType, this.count = 0});

  factory _$EventTypeCountImpl.fromJson(Map<String, dynamic> json) =>
      _$$EventTypeCountImplFromJson(json);

  @override
  final String eventType;
  @override
  @JsonKey()
  final int count;

  @override
  String toString() {
    return 'EventTypeCount(eventType: $eventType, count: $count)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EventTypeCountImpl &&
            (identical(other.eventType, eventType) ||
                other.eventType == eventType) &&
            (identical(other.count, count) || other.count == count));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, eventType, count);

  /// Create a copy of EventTypeCount
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EventTypeCountImplCopyWith<_$EventTypeCountImpl> get copyWith =>
      __$$EventTypeCountImplCopyWithImpl<_$EventTypeCountImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$EventTypeCountImplToJson(this);
  }
}

abstract class _EventTypeCount implements EventTypeCount {
  const factory _EventTypeCount({
    required final String eventType,
    final int count,
  }) = _$EventTypeCountImpl;

  factory _EventTypeCount.fromJson(Map<String, dynamic> json) =
      _$EventTypeCountImpl.fromJson;

  @override
  String get eventType;
  @override
  int get count;

  /// Create a copy of EventTypeCount
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EventTypeCountImplCopyWith<_$EventTypeCountImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DashboardFilters _$DashboardFiltersFromJson(Map<String, dynamic> json) {
  return _DashboardFilters.fromJson(json);
}

/// @nodoc
mixin _$DashboardFilters {
  int get daysRange => throw _privateConstructorUsedError;
  DateTime? get startDate => throw _privateConstructorUsedError;
  DateTime? get endDate => throw _privateConstructorUsedError;
  String? get assignedTo => throw _privateConstructorUsedError;
  String? get eventType => throw _privateConstructorUsedError;

  /// Serializes this DashboardFilters to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DashboardFilters
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DashboardFiltersCopyWith<DashboardFilters> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DashboardFiltersCopyWith<$Res> {
  factory $DashboardFiltersCopyWith(
    DashboardFilters value,
    $Res Function(DashboardFilters) then,
  ) = _$DashboardFiltersCopyWithImpl<$Res, DashboardFilters>;
  @useResult
  $Res call({
    int daysRange,
    DateTime? startDate,
    DateTime? endDate,
    String? assignedTo,
    String? eventType,
  });
}

/// @nodoc
class _$DashboardFiltersCopyWithImpl<$Res, $Val extends DashboardFilters>
    implements $DashboardFiltersCopyWith<$Res> {
  _$DashboardFiltersCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DashboardFilters
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? daysRange = null,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? assignedTo = freezed,
    Object? eventType = freezed,
  }) {
    return _then(
      _value.copyWith(
            daysRange: null == daysRange
                ? _value.daysRange
                : daysRange // ignore: cast_nullable_to_non_nullable
                      as int,
            startDate: freezed == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            endDate: freezed == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            assignedTo: freezed == assignedTo
                ? _value.assignedTo
                : assignedTo // ignore: cast_nullable_to_non_nullable
                      as String?,
            eventType: freezed == eventType
                ? _value.eventType
                : eventType // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DashboardFiltersImplCopyWith<$Res>
    implements $DashboardFiltersCopyWith<$Res> {
  factory _$$DashboardFiltersImplCopyWith(
    _$DashboardFiltersImpl value,
    $Res Function(_$DashboardFiltersImpl) then,
  ) = __$$DashboardFiltersImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int daysRange,
    DateTime? startDate,
    DateTime? endDate,
    String? assignedTo,
    String? eventType,
  });
}

/// @nodoc
class __$$DashboardFiltersImplCopyWithImpl<$Res>
    extends _$DashboardFiltersCopyWithImpl<$Res, _$DashboardFiltersImpl>
    implements _$$DashboardFiltersImplCopyWith<$Res> {
  __$$DashboardFiltersImplCopyWithImpl(
    _$DashboardFiltersImpl _value,
    $Res Function(_$DashboardFiltersImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DashboardFilters
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? daysRange = null,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? assignedTo = freezed,
    Object? eventType = freezed,
  }) {
    return _then(
      _$DashboardFiltersImpl(
        daysRange: null == daysRange
            ? _value.daysRange
            : daysRange // ignore: cast_nullable_to_non_nullable
                  as int,
        startDate: freezed == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        endDate: freezed == endDate
            ? _value.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        assignedTo: freezed == assignedTo
            ? _value.assignedTo
            : assignedTo // ignore: cast_nullable_to_non_nullable
                  as String?,
        eventType: freezed == eventType
            ? _value.eventType
            : eventType // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DashboardFiltersImpl implements _DashboardFilters {
  const _$DashboardFiltersImpl({
    this.daysRange = 7,
    this.startDate,
    this.endDate,
    this.assignedTo,
    this.eventType,
  });

  factory _$DashboardFiltersImpl.fromJson(Map<String, dynamic> json) =>
      _$$DashboardFiltersImplFromJson(json);

  @override
  @JsonKey()
  final int daysRange;
  @override
  final DateTime? startDate;
  @override
  final DateTime? endDate;
  @override
  final String? assignedTo;
  @override
  final String? eventType;

  @override
  String toString() {
    return 'DashboardFilters(daysRange: $daysRange, startDate: $startDate, endDate: $endDate, assignedTo: $assignedTo, eventType: $eventType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DashboardFiltersImpl &&
            (identical(other.daysRange, daysRange) ||
                other.daysRange == daysRange) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.assignedTo, assignedTo) ||
                other.assignedTo == assignedTo) &&
            (identical(other.eventType, eventType) ||
                other.eventType == eventType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    daysRange,
    startDate,
    endDate,
    assignedTo,
    eventType,
  );

  /// Create a copy of DashboardFilters
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DashboardFiltersImplCopyWith<_$DashboardFiltersImpl> get copyWith =>
      __$$DashboardFiltersImplCopyWithImpl<_$DashboardFiltersImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DashboardFiltersImplToJson(this);
  }
}

abstract class _DashboardFilters implements DashboardFilters {
  const factory _DashboardFilters({
    final int daysRange,
    final DateTime? startDate,
    final DateTime? endDate,
    final String? assignedTo,
    final String? eventType,
  }) = _$DashboardFiltersImpl;

  factory _DashboardFilters.fromJson(Map<String, dynamic> json) =
      _$DashboardFiltersImpl.fromJson;

  @override
  int get daysRange;
  @override
  DateTime? get startDate;
  @override
  DateTime? get endDate;
  @override
  String? get assignedTo;
  @override
  String? get eventType;

  /// Create a copy of DashboardFilters
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DashboardFiltersImplCopyWith<_$DashboardFiltersImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
