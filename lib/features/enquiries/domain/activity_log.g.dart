// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_log.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ActivityLogImpl _$$ActivityLogImplFromJson(Map<String, dynamic> json) =>
    _$ActivityLogImpl(
      id: json['id'] as String,
      enquiryId: json['enquiryId'] as String,
      action: json['action'] as String,
      description: json['description'] as String,
      actorId: json['actorId'] as String,
      actorName: json['actorName'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$ActivityLogImplToJson(_$ActivityLogImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'enquiryId': instance.enquiryId,
      'action': instance.action,
      'description': instance.description,
      'actorId': instance.actorId,
      'actorName': instance.actorName,
      'timestamp': instance.timestamp.toIso8601String(),
      'metadata': instance.metadata,
    };
