// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'financial_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FinancialDataImpl _$$FinancialDataImplFromJson(Map<String, dynamic> json) =>
    _$FinancialDataImpl(
      id: json['id'] as String,
      enquiryId: json['enquiryId'] as String,
      subtotal: (json['subtotal'] as num).toDouble(),
      discountAmount: (json['discountAmount'] as num).toDouble(),
      discountPercentage: (json['discountPercentage'] as num).toDouble(),
      gstAmount: (json['gstAmount'] as num).toDouble(),
      gstPercentage: (json['gstPercentage'] as num).toDouble(),
      totalAmount: (json['totalAmount'] as num).toDouble(),
      currency: json['currency'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      notes: json['notes'] as String?,
      createdBy: json['createdBy'] as String?,
      updatedBy: json['updatedBy'] as String?,
    );

Map<String, dynamic> _$$FinancialDataImplToJson(_$FinancialDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'enquiryId': instance.enquiryId,
      'subtotal': instance.subtotal,
      'discountAmount': instance.discountAmount,
      'discountPercentage': instance.discountPercentage,
      'gstAmount': instance.gstAmount,
      'gstPercentage': instance.gstPercentage,
      'totalAmount': instance.totalAmount,
      'currency': instance.currency,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'notes': instance.notes,
      'createdBy': instance.createdBy,
      'updatedBy': instance.updatedBy,
    };

_$FinancialSummaryImpl _$$FinancialSummaryImplFromJson(
  Map<String, dynamic> json,
) => _$FinancialSummaryImpl(
  totalSubtotal: (json['totalSubtotal'] as num).toDouble(),
  totalDiscount: (json['totalDiscount'] as num).toDouble(),
  totalGst: (json['totalGst'] as num).toDouble(),
  totalAmount: (json['totalAmount'] as num).toDouble(),
  enquiryCount: (json['enquiryCount'] as num).toInt(),
  currency: json['currency'] as String,
  periodStart: DateTime.parse(json['periodStart'] as String),
  periodEnd: DateTime.parse(json['periodEnd'] as String),
);

Map<String, dynamic> _$$FinancialSummaryImplToJson(
  _$FinancialSummaryImpl instance,
) => <String, dynamic>{
  'totalSubtotal': instance.totalSubtotal,
  'totalDiscount': instance.totalDiscount,
  'totalGst': instance.totalGst,
  'totalAmount': instance.totalAmount,
  'enquiryCount': instance.enquiryCount,
  'currency': instance.currency,
  'periodStart': instance.periodStart.toIso8601String(),
  'periodEnd': instance.periodEnd.toIso8601String(),
};

_$FinancialSettingsImpl _$$FinancialSettingsImplFromJson(
  Map<String, dynamic> json,
) => _$FinancialSettingsImpl(
  id: json['id'] as String,
  defaultGstPercentage: (json['defaultGstPercentage'] as num).toDouble(),
  defaultCurrency: json['defaultCurrency'] as String,
  gstEnabled: json['gstEnabled'] as bool,
  discountEnabled: json['discountEnabled'] as bool,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  updatedBy: json['updatedBy'] as String?,
);

Map<String, dynamic> _$$FinancialSettingsImplToJson(
  _$FinancialSettingsImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'defaultGstPercentage': instance.defaultGstPercentage,
  'defaultCurrency': instance.defaultCurrency,
  'gstEnabled': instance.gstEnabled,
  'discountEnabled': instance.discountEnabled,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'updatedBy': instance.updatedBy,
};

_$EstimateBadgeImpl _$$EstimateBadgeImplFromJson(Map<String, dynamic> json) =>
    _$EstimateBadgeImpl(
      text: json['text'] as String,
      type: $enumDecode(_$EstimateTypeEnumMap, json['type']),
      color: json['color'] as String,
    );

Map<String, dynamic> _$$EstimateBadgeImplToJson(_$EstimateBadgeImpl instance) =>
    <String, dynamic>{
      'text': instance.text,
      'type': _$EstimateTypeEnumMap[instance.type]!,
      'color': instance.color,
    };

const _$EstimateTypeEnumMap = {
  EstimateType.low: 'low',
  EstimateType.medium: 'medium',
  EstimateType.high: 'high',
};
