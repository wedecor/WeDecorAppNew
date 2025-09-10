// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enquiry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EnquiryImpl _$$EnquiryImplFromJson(Map<String, dynamic> json) =>
    _$EnquiryImpl(
      id: json['id'] as String,
      customerName: json['customerName'] as String,
      customerEmail: json['customerEmail'] as String,
      customerPhone: json['customerPhone'] as String,
      eventType: json['eventType'] as String,
      status: json['status'] as String,
      eventDate: DateTime.parse(json['eventDate'] as String),
      eventLocation: json['eventLocation'] as String,
      description: json['description'] as String?,
      assignedTo: json['assignedTo'] as String?,
      assignedToName: json['assignedToName'] as String?,
      estimatedBudget: (json['estimatedBudget'] as num?)?.toInt() ?? 0,
      actualCost: (json['actualCost'] as num?)?.toInt() ?? 0,
      isQuoteGenerated: json['isQuoteGenerated'] as bool? ?? false,
      isInvoiceGenerated: json['isInvoiceGenerated'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      createdBy: json['createdBy'] as String?,
      createdByName: json['createdByName'] as String?,
      source: json['source'] as String?,
      location: json['location'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$$EnquiryImplToJson(_$EnquiryImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'customerName': instance.customerName,
      'customerEmail': instance.customerEmail,
      'customerPhone': instance.customerPhone,
      'eventType': instance.eventType,
      'status': instance.status,
      'eventDate': instance.eventDate.toIso8601String(),
      'eventLocation': instance.eventLocation,
      'description': instance.description,
      'assignedTo': instance.assignedTo,
      'assignedToName': instance.assignedToName,
      'estimatedBudget': instance.estimatedBudget,
      'actualCost': instance.actualCost,
      'isQuoteGenerated': instance.isQuoteGenerated,
      'isInvoiceGenerated': instance.isInvoiceGenerated,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'createdBy': instance.createdBy,
      'createdByName': instance.createdByName,
      'source': instance.source,
      'location': instance.location,
      'notes': instance.notes,
    };
