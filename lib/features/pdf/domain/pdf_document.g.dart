// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pdf_document.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PdfDocumentImpl _$$PdfDocumentImplFromJson(Map<String, dynamic> json) =>
    _$PdfDocumentImpl(
      id: json['id'] as String,
      enquiryId: json['enquiryId'] as String,
      type: $enumDecode(_$PdfDocumentTypeEnumMap, json['type']),
      documentNumber: json['documentNumber'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      status: $enumDecode(_$PdfStatusEnumMap, json['status']),
      filePath: json['filePath'] as String,
      fileSize: (json['fileSize'] as num).toInt(),
      mimeType: json['mimeType'] as String,
      notes: json['notes'] as String?,
      createdBy: json['createdBy'] as String?,
      updatedBy: json['updatedBy'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$PdfDocumentImplToJson(_$PdfDocumentImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'enquiryId': instance.enquiryId,
      'type': _$PdfDocumentTypeEnumMap[instance.type]!,
      'documentNumber': instance.documentNumber,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'status': _$PdfStatusEnumMap[instance.status]!,
      'filePath': instance.filePath,
      'fileSize': instance.fileSize,
      'mimeType': instance.mimeType,
      'notes': instance.notes,
      'createdBy': instance.createdBy,
      'updatedBy': instance.updatedBy,
      'metadata': instance.metadata,
    };

const _$PdfDocumentTypeEnumMap = {
  PdfDocumentType.quote: 'quote',
  PdfDocumentType.invoice: 'invoice',
};

const _$PdfStatusEnumMap = {
  PdfStatus.draft: 'draft',
  PdfStatus.sent: 'sent',
  PdfStatus.accepted: 'accepted',
  PdfStatus.rejected: 'rejected',
  PdfStatus.paid: 'paid',
  PdfStatus.cancelled: 'cancelled',
};

_$PdfTemplateImpl _$$PdfTemplateImplFromJson(Map<String, dynamic> json) =>
    _$PdfTemplateImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      type: $enumDecode(_$PdfDocumentTypeEnumMap, json['type']),
      content: json['content'] as String,
      isDefault: json['isDefault'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      description: json['description'] as String?,
      createdBy: json['createdBy'] as String?,
      updatedBy: json['updatedBy'] as String?,
    );

Map<String, dynamic> _$$PdfTemplateImplToJson(_$PdfTemplateImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': _$PdfDocumentTypeEnumMap[instance.type]!,
      'content': instance.content,
      'isDefault': instance.isDefault,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'description': instance.description,
      'createdBy': instance.createdBy,
      'updatedBy': instance.updatedBy,
    };

_$PdfSettingsImpl _$$PdfSettingsImplFromJson(Map<String, dynamic> json) =>
    _$PdfSettingsImpl(
      id: json['id'] as String,
      companyName: json['companyName'] as String,
      companyAddress: json['companyAddress'] as String,
      companyPhone: json['companyPhone'] as String,
      companyEmail: json['companyEmail'] as String,
      companyWebsite: json['companyWebsite'] as String,
      companyLogo: json['companyLogo'] as String,
      quotePrefix: json['quotePrefix'] as String,
      invoicePrefix: json['invoicePrefix'] as String,
      nextQuoteNumber: (json['nextQuoteNumber'] as num).toInt(),
      nextInvoiceNumber: (json['nextInvoiceNumber'] as num).toInt(),
      currency: json['currency'] as String,
      gstPercentage: (json['gstPercentage'] as num).toDouble(),
      gstEnabled: json['gstEnabled'] as bool,
      gstNumber: json['gstNumber'] as String,
      abnNumber: json['abnNumber'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      updatedBy: json['updatedBy'] as String?,
    );

Map<String, dynamic> _$$PdfSettingsImplToJson(_$PdfSettingsImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'companyName': instance.companyName,
      'companyAddress': instance.companyAddress,
      'companyPhone': instance.companyPhone,
      'companyEmail': instance.companyEmail,
      'companyWebsite': instance.companyWebsite,
      'companyLogo': instance.companyLogo,
      'quotePrefix': instance.quotePrefix,
      'invoicePrefix': instance.invoicePrefix,
      'nextQuoteNumber': instance.nextQuoteNumber,
      'nextInvoiceNumber': instance.nextInvoiceNumber,
      'currency': instance.currency,
      'gstPercentage': instance.gstPercentage,
      'gstEnabled': instance.gstEnabled,
      'gstNumber': instance.gstNumber,
      'abnNumber': instance.abnNumber,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'updatedBy': instance.updatedBy,
    };

_$PdfGenerationRequestImpl _$$PdfGenerationRequestImplFromJson(
  Map<String, dynamic> json,
) => _$PdfGenerationRequestImpl(
  enquiryId: json['enquiryId'] as String,
  type: $enumDecode(_$PdfDocumentTypeEnumMap, json['type']),
  customerName: json['customerName'] as String,
  customerEmail: json['customerEmail'] as String,
  customerPhone: json['customerPhone'] as String,
  customerAddress: json['customerAddress'] as String,
  eventType: json['eventType'] as String,
  eventDate: json['eventDate'] as String,
  eventLocation: json['eventLocation'] as String,
  description: json['description'] as String,
  subtotal: (json['subtotal'] as num).toDouble(),
  discountAmount: (json['discountAmount'] as num).toDouble(),
  discountPercentage: (json['discountPercentage'] as num).toDouble(),
  gstAmount: (json['gstAmount'] as num).toDouble(),
  gstPercentage: (json['gstPercentage'] as num).toDouble(),
  totalAmount: (json['totalAmount'] as num).toDouble(),
  currency: json['currency'] as String,
  notes: json['notes'] as String?,
  terms: json['terms'] as String?,
  validUntil: json['validUntil'] as String?,
  customFields: json['customFields'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$$PdfGenerationRequestImplToJson(
  _$PdfGenerationRequestImpl instance,
) => <String, dynamic>{
  'enquiryId': instance.enquiryId,
  'type': _$PdfDocumentTypeEnumMap[instance.type]!,
  'customerName': instance.customerName,
  'customerEmail': instance.customerEmail,
  'customerPhone': instance.customerPhone,
  'customerAddress': instance.customerAddress,
  'eventType': instance.eventType,
  'eventDate': instance.eventDate,
  'eventLocation': instance.eventLocation,
  'description': instance.description,
  'subtotal': instance.subtotal,
  'discountAmount': instance.discountAmount,
  'discountPercentage': instance.discountPercentage,
  'gstAmount': instance.gstAmount,
  'gstPercentage': instance.gstPercentage,
  'totalAmount': instance.totalAmount,
  'currency': instance.currency,
  'notes': instance.notes,
  'terms': instance.terms,
  'validUntil': instance.validUntil,
  'customFields': instance.customFields,
};
