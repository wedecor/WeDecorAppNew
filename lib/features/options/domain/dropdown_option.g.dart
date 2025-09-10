// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dropdown_option.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DropdownOptionImpl _$$DropdownOptionImplFromJson(Map<String, dynamic> json) =>
    _$DropdownOptionImpl(
      value: json['value'] as String,
      label: json['label'] as String,
      order: (json['order'] as num).toInt(),
      isActive: json['isActive'] as bool,
      description: json['description'] as String?,
      color: json['color'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$DropdownOptionImplToJson(
  _$DropdownOptionImpl instance,
) => <String, dynamic>{
  'value': instance.value,
  'label': instance.label,
  'order': instance.order,
  'isActive': instance.isActive,
  'description': instance.description,
  'color': instance.color,
  'metadata': instance.metadata,
};

_$DropdownGroupImpl _$$DropdownGroupImplFromJson(Map<String, dynamic> json) =>
    _$DropdownGroupImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      displayName: json['displayName'] as String,
      items: (json['items'] as List<dynamic>)
          .map((e) => DropdownOption.fromJson(e as Map<String, dynamic>))
          .toList(),
      isActive: json['isActive'] as bool,
      description: json['description'] as String?,
      sortOrder: (json['sortOrder'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$DropdownGroupImplToJson(_$DropdownGroupImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'displayName': instance.displayName,
      'items': instance.items,
      'isActive': instance.isActive,
      'description': instance.description,
      'sortOrder': instance.sortOrder,
    };
