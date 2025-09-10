import 'package:freezed_annotation/freezed_annotation.dart';

part 'financial_data.freezed.dart';
part 'financial_data.g.dart';

@freezed
class FinancialData with _$FinancialData {
  const factory FinancialData({
    required String id,
    required String enquiryId,
    required double subtotal,
    required double discountAmount,
    required double discountPercentage,
    required double gstAmount,
    required double gstPercentage,
    required double totalAmount,
    required String currency,
    required DateTime createdAt,
    required DateTime updatedAt,
    String? notes,
    String? createdBy,
    String? updatedBy,
  }) = _FinancialData;

  factory FinancialData.fromJson(Map<String, dynamic> json) => _$FinancialDataFromJson(json);

  const FinancialData._();

  // Calculate GST amount based on subtotal and percentage
  double get calculatedGstAmount => subtotal * (gstPercentage / 100);

  // Calculate total after discount and GST
  double get calculatedTotal => (subtotal - discountAmount) + calculatedGstAmount;

  // Check if financial data is valid
  bool get isValid => 
      subtotal >= 0 && 
      discountAmount >= 0 && 
      discountPercentage >= 0 && 
      discountPercentage <= 100 &&
      gstPercentage >= 0 &&
      gstPercentage <= 100;

  // Get formatted currency string
  String get formattedSubtotal => '${currency} ${subtotal.toStringAsFixed(2)}';
  String get formattedDiscount => '${currency} ${discountAmount.toStringAsFixed(2)}';
  String get formattedGst => '${currency} ${gstAmount.toStringAsFixed(2)}';
  String get formattedTotal => '${currency} ${totalAmount.toStringAsFixed(2)}';

  // Get discount percentage string
  String get formattedDiscountPercentage => '${discountPercentage.toStringAsFixed(1)}%';
  String get formattedGstPercentage => '${gstPercentage.toStringAsFixed(1)}%';
}

@freezed
class FinancialSummary with _$FinancialSummary {
  const factory FinancialSummary({
    required double totalSubtotal,
    required double totalDiscount,
    required double totalGst,
    required double totalAmount,
    required int enquiryCount,
    required String currency,
    required DateTime periodStart,
    required DateTime periodEnd,
  }) = _FinancialSummary;

  factory FinancialSummary.fromJson(Map<String, dynamic> json) => _$FinancialSummaryFromJson(json);

  const FinancialSummary._();

  String get formattedTotalSubtotal => '${currency} ${totalSubtotal.toStringAsFixed(2)}';
  String get formattedTotalDiscount => '${currency} ${totalDiscount.toStringAsFixed(2)}';
  String get formattedTotalGst => '${currency} ${totalGst.toStringAsFixed(2)}';
  String get formattedTotalAmount => '${currency} ${totalAmount.toStringAsFixed(2)}';

  double get averageEnquiryValue => enquiryCount > 0 ? totalAmount / enquiryCount : 0.0;
  String get formattedAverageEnquiryValue => '${currency} ${averageEnquiryValue.toStringAsFixed(2)}';
}

@freezed
class FinancialSettings with _$FinancialSettings {
  const factory FinancialSettings({
    required String id,
    required double defaultGstPercentage,
    required String defaultCurrency,
    required bool gstEnabled,
    required bool discountEnabled,
    required DateTime createdAt,
    required DateTime updatedAt,
    String? updatedBy,
  }) = _FinancialSettings;

  factory FinancialSettings.fromJson(Map<String, dynamic> json) => _$FinancialSettingsFromJson(json);

  const FinancialSettings._();

  static FinancialSettings get defaultSettings => FinancialSettings(
    id: 'default',
    defaultGstPercentage: 10.0,
    defaultCurrency: 'AUD',
    gstEnabled: true,
    discountEnabled: true,
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );
}

@freezed
class EstimateBadge with _$EstimateBadge {
  const factory EstimateBadge({
    required String text,
    required EstimateType type,
    required String color,
  }) = _EstimateBadge;

  factory EstimateBadge.fromJson(Map<String, dynamic> json) => _$EstimateBadgeFromJson(json);

  const EstimateBadge._();

  static EstimateBadge fromAmount(double amount) {
    if (amount < 1000) {
      return const EstimateBadge(
        text: 'Low',
        type: EstimateType.low,
        color: 'green',
      );
    } else if (amount < 5000) {
      return const EstimateBadge(
        text: 'Medium',
        type: EstimateType.medium,
        color: 'orange',
      );
    } else {
      return const EstimateBadge(
        text: 'High',
        type: EstimateType.high,
        color: 'red',
      );
    }
  }
}

enum EstimateType {
  low,
  medium,
  high,
}

extension EstimateTypeExtension on EstimateType {
  String get displayName {
    switch (this) {
      case EstimateType.low:
        return 'Low';
      case EstimateType.medium:
        return 'Medium';
      case EstimateType.high:
        return 'High';
    }
  }

  String get color {
    switch (this) {
      case EstimateType.low:
        return 'green';
      case EstimateType.medium:
        return 'orange';
      case EstimateType.high:
        return 'red';
    }
  }
}
