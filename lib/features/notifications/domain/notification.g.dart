// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AppNotificationImpl _$$AppNotificationImplFromJson(
  Map<String, dynamic> json,
) => _$AppNotificationImpl(
  id: json['id'] as String,
  title: json['title'] as String,
  body: json['body'] as String,
  type: json['type'] as String,
  recipientId: json['recipientId'] as String,
  recipientName: json['recipientName'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  isRead: json['isRead'] as bool,
  readAt: json['readAt'] == null
      ? null
      : DateTime.parse(json['readAt'] as String),
  enquiryId: json['enquiryId'] as String?,
  enquiryTitle: json['enquiryTitle'] as String?,
  data: json['data'] as Map<String, dynamic>?,
  imageUrl: json['imageUrl'] as String?,
);

Map<String, dynamic> _$$AppNotificationImplToJson(
  _$AppNotificationImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'body': instance.body,
  'type': instance.type,
  'recipientId': instance.recipientId,
  'recipientName': instance.recipientName,
  'createdAt': instance.createdAt.toIso8601String(),
  'isRead': instance.isRead,
  'readAt': instance.readAt?.toIso8601String(),
  'enquiryId': instance.enquiryId,
  'enquiryTitle': instance.enquiryTitle,
  'data': instance.data,
  'imageUrl': instance.imageUrl,
};

_$FCMTokenImpl _$$FCMTokenImplFromJson(Map<String, dynamic> json) =>
    _$FCMTokenImpl(
      userId: json['userId'] as String,
      token: json['token'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isActive: json['isActive'] as bool,
      platform: json['platform'] as String?,
      appVersion: json['appVersion'] as String?,
    );

Map<String, dynamic> _$$FCMTokenImplToJson(_$FCMTokenImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'token': instance.token,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isActive': instance.isActive,
      'platform': instance.platform,
      'appVersion': instance.appVersion,
    };
