// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dropdown_option.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

DropdownOption _$DropdownOptionFromJson(Map<String, dynamic> json) {
  return _DropdownOption.fromJson(json);
}

/// @nodoc
mixin _$DropdownOption {
  String get value => throw _privateConstructorUsedError;
  String get label => throw _privateConstructorUsedError;
  int get order => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get color => throw _privateConstructorUsedError;
  Map<String, dynamic>? get metadata => throw _privateConstructorUsedError;

  /// Serializes this DropdownOption to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DropdownOption
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DropdownOptionCopyWith<DropdownOption> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DropdownOptionCopyWith<$Res> {
  factory $DropdownOptionCopyWith(
    DropdownOption value,
    $Res Function(DropdownOption) then,
  ) = _$DropdownOptionCopyWithImpl<$Res, DropdownOption>;
  @useResult
  $Res call({
    String value,
    String label,
    int order,
    bool isActive,
    String? description,
    String? color,
    Map<String, dynamic>? metadata,
  });
}

/// @nodoc
class _$DropdownOptionCopyWithImpl<$Res, $Val extends DropdownOption>
    implements $DropdownOptionCopyWith<$Res> {
  _$DropdownOptionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DropdownOption
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? label = null,
    Object? order = null,
    Object? isActive = null,
    Object? description = freezed,
    Object? color = freezed,
    Object? metadata = freezed,
  }) {
    return _then(
      _value.copyWith(
            value: null == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as String,
            label: null == label
                ? _value.label
                : label // ignore: cast_nullable_to_non_nullable
                      as String,
            order: null == order
                ? _value.order
                : order // ignore: cast_nullable_to_non_nullable
                      as int,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            color: freezed == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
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
abstract class _$$DropdownOptionImplCopyWith<$Res>
    implements $DropdownOptionCopyWith<$Res> {
  factory _$$DropdownOptionImplCopyWith(
    _$DropdownOptionImpl value,
    $Res Function(_$DropdownOptionImpl) then,
  ) = __$$DropdownOptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String value,
    String label,
    int order,
    bool isActive,
    String? description,
    String? color,
    Map<String, dynamic>? metadata,
  });
}

/// @nodoc
class __$$DropdownOptionImplCopyWithImpl<$Res>
    extends _$DropdownOptionCopyWithImpl<$Res, _$DropdownOptionImpl>
    implements _$$DropdownOptionImplCopyWith<$Res> {
  __$$DropdownOptionImplCopyWithImpl(
    _$DropdownOptionImpl _value,
    $Res Function(_$DropdownOptionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DropdownOption
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? label = null,
    Object? order = null,
    Object? isActive = null,
    Object? description = freezed,
    Object? color = freezed,
    Object? metadata = freezed,
  }) {
    return _then(
      _$DropdownOptionImpl(
        value: null == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as String,
        label: null == label
            ? _value.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String,
        order: null == order
            ? _value.order
            : order // ignore: cast_nullable_to_non_nullable
                  as int,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        color: freezed == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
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
class _$DropdownOptionImpl extends _DropdownOption {
  const _$DropdownOptionImpl({
    required this.value,
    required this.label,
    required this.order,
    required this.isActive,
    this.description,
    this.color,
    final Map<String, dynamic>? metadata,
  }) : _metadata = metadata,
       super._();

  factory _$DropdownOptionImpl.fromJson(Map<String, dynamic> json) =>
      _$$DropdownOptionImplFromJson(json);

  @override
  final String value;
  @override
  final String label;
  @override
  final int order;
  @override
  final bool isActive;
  @override
  final String? description;
  @override
  final String? color;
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
    return 'DropdownOption(value: $value, label: $label, order: $order, isActive: $isActive, description: $description, color: $color, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DropdownOptionImpl &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.order, order) || other.order == order) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.color, color) || other.color == color) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    value,
    label,
    order,
    isActive,
    description,
    color,
    const DeepCollectionEquality().hash(_metadata),
  );

  /// Create a copy of DropdownOption
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DropdownOptionImplCopyWith<_$DropdownOptionImpl> get copyWith =>
      __$$DropdownOptionImplCopyWithImpl<_$DropdownOptionImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DropdownOptionImplToJson(this);
  }
}

abstract class _DropdownOption extends DropdownOption {
  const factory _DropdownOption({
    required final String value,
    required final String label,
    required final int order,
    required final bool isActive,
    final String? description,
    final String? color,
    final Map<String, dynamic>? metadata,
  }) = _$DropdownOptionImpl;
  const _DropdownOption._() : super._();

  factory _DropdownOption.fromJson(Map<String, dynamic> json) =
      _$DropdownOptionImpl.fromJson;

  @override
  String get value;
  @override
  String get label;
  @override
  int get order;
  @override
  bool get isActive;
  @override
  String? get description;
  @override
  String? get color;
  @override
  Map<String, dynamic>? get metadata;

  /// Create a copy of DropdownOption
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DropdownOptionImplCopyWith<_$DropdownOptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DropdownGroup _$DropdownGroupFromJson(Map<String, dynamic> json) {
  return _DropdownGroup.fromJson(json);
}

/// @nodoc
mixin _$DropdownGroup {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get displayName => throw _privateConstructorUsedError;
  List<DropdownOption> get items => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  int? get sortOrder => throw _privateConstructorUsedError;

  /// Serializes this DropdownGroup to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DropdownGroup
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DropdownGroupCopyWith<DropdownGroup> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DropdownGroupCopyWith<$Res> {
  factory $DropdownGroupCopyWith(
    DropdownGroup value,
    $Res Function(DropdownGroup) then,
  ) = _$DropdownGroupCopyWithImpl<$Res, DropdownGroup>;
  @useResult
  $Res call({
    String id,
    String name,
    String displayName,
    List<DropdownOption> items,
    bool isActive,
    String? description,
    int? sortOrder,
  });
}

/// @nodoc
class _$DropdownGroupCopyWithImpl<$Res, $Val extends DropdownGroup>
    implements $DropdownGroupCopyWith<$Res> {
  _$DropdownGroupCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DropdownGroup
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? displayName = null,
    Object? items = null,
    Object? isActive = null,
    Object? description = freezed,
    Object? sortOrder = freezed,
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
            displayName: null == displayName
                ? _value.displayName
                : displayName // ignore: cast_nullable_to_non_nullable
                      as String,
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<DropdownOption>,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            sortOrder: freezed == sortOrder
                ? _value.sortOrder
                : sortOrder // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DropdownGroupImplCopyWith<$Res>
    implements $DropdownGroupCopyWith<$Res> {
  factory _$$DropdownGroupImplCopyWith(
    _$DropdownGroupImpl value,
    $Res Function(_$DropdownGroupImpl) then,
  ) = __$$DropdownGroupImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String displayName,
    List<DropdownOption> items,
    bool isActive,
    String? description,
    int? sortOrder,
  });
}

/// @nodoc
class __$$DropdownGroupImplCopyWithImpl<$Res>
    extends _$DropdownGroupCopyWithImpl<$Res, _$DropdownGroupImpl>
    implements _$$DropdownGroupImplCopyWith<$Res> {
  __$$DropdownGroupImplCopyWithImpl(
    _$DropdownGroupImpl _value,
    $Res Function(_$DropdownGroupImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DropdownGroup
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? displayName = null,
    Object? items = null,
    Object? isActive = null,
    Object? description = freezed,
    Object? sortOrder = freezed,
  }) {
    return _then(
      _$DropdownGroupImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        displayName: null == displayName
            ? _value.displayName
            : displayName // ignore: cast_nullable_to_non_nullable
                  as String,
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<DropdownOption>,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        sortOrder: freezed == sortOrder
            ? _value.sortOrder
            : sortOrder // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DropdownGroupImpl extends _DropdownGroup {
  const _$DropdownGroupImpl({
    required this.id,
    required this.name,
    required this.displayName,
    required final List<DropdownOption> items,
    required this.isActive,
    this.description,
    this.sortOrder,
  }) : _items = items,
       super._();

  factory _$DropdownGroupImpl.fromJson(Map<String, dynamic> json) =>
      _$$DropdownGroupImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String displayName;
  final List<DropdownOption> _items;
  @override
  List<DropdownOption> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final bool isActive;
  @override
  final String? description;
  @override
  final int? sortOrder;

  @override
  String toString() {
    return 'DropdownGroup(id: $id, name: $name, displayName: $displayName, items: $items, isActive: $isActive, description: $description, sortOrder: $sortOrder)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DropdownGroupImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    displayName,
    const DeepCollectionEquality().hash(_items),
    isActive,
    description,
    sortOrder,
  );

  /// Create a copy of DropdownGroup
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DropdownGroupImplCopyWith<_$DropdownGroupImpl> get copyWith =>
      __$$DropdownGroupImplCopyWithImpl<_$DropdownGroupImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DropdownGroupImplToJson(this);
  }
}

abstract class _DropdownGroup extends DropdownGroup {
  const factory _DropdownGroup({
    required final String id,
    required final String name,
    required final String displayName,
    required final List<DropdownOption> items,
    required final bool isActive,
    final String? description,
    final int? sortOrder,
  }) = _$DropdownGroupImpl;
  const _DropdownGroup._() : super._();

  factory _DropdownGroup.fromJson(Map<String, dynamic> json) =
      _$DropdownGroupImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get displayName;
  @override
  List<DropdownOption> get items;
  @override
  bool get isActive;
  @override
  String? get description;
  @override
  int? get sortOrder;

  /// Create a copy of DropdownGroup
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DropdownGroupImplCopyWith<_$DropdownGroupImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
