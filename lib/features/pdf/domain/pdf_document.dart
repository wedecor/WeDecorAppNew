import 'package:freezed_annotation/freezed_annotation.dart';

part 'pdf_document.freezed.dart';
part 'pdf_document.g.dart';

@freezed
class PdfDocument with _$PdfDocument {
  const factory PdfDocument({
    required String id,
    required String enquiryId,
    required PdfDocumentType type,
    required String documentNumber,
    required DateTime createdAt,
    required DateTime updatedAt,
    required PdfStatus status,
    required String filePath,
    required int fileSize,
    required String mimeType,
    String? notes,
    String? createdBy,
    String? updatedBy,
    Map<String, dynamic>? metadata,
  }) = _PdfDocument;

  factory PdfDocument.fromJson(Map<String, dynamic> json) => _$PdfDocumentFromJson(json);

  const PdfDocument._();

  String get displayName => '${type.displayName} #$documentNumber';
  String get fileName => '${type.fileNamePrefix}_$documentNumber.pdf';
  bool get isQuote => type == PdfDocumentType.quote;
  bool get isInvoice => type == PdfDocumentType.invoice;
}

@freezed
class PdfTemplate with _$PdfTemplate {
  const factory PdfTemplate({
    required String id,
    required String name,
    required PdfDocumentType type,
    required String content,
    required bool isDefault,
    required DateTime createdAt,
    required DateTime updatedAt,
    String? description,
    String? createdBy,
    String? updatedBy,
  }) = _PdfTemplate;

  factory PdfTemplate.fromJson(Map<String, dynamic> json) => _$PdfTemplateFromJson(json);

  const PdfTemplate._();

  static PdfTemplate get defaultQuoteTemplate => PdfTemplate(
    id: 'default_quote',
    name: 'Default Quote Template',
    type: PdfDocumentType.quote,
    content: '',
    isDefault: true,
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );

  static PdfTemplate get defaultInvoiceTemplate => PdfTemplate(
    id: 'default_invoice',
    name: 'Default Invoice Template',
    type: PdfDocumentType.invoice,
    content: '',
    isDefault: true,
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );
}

@freezed
class PdfSettings with _$PdfSettings {
  const factory PdfSettings({
    required String id,
    required String companyName,
    required String companyAddress,
    required String companyPhone,
    required String companyEmail,
    required String companyWebsite,
    required String companyLogo,
    required String quotePrefix,
    required String invoicePrefix,
    required int nextQuoteNumber,
    required int nextInvoiceNumber,
    required String currency,
    required double gstPercentage,
    required bool gstEnabled,
    required String gstNumber,
    required String abnNumber,
    required DateTime createdAt,
    required DateTime updatedAt,
    String? updatedBy,
  }) = _PdfSettings;

  factory PdfSettings.fromJson(Map<String, dynamic> json) => _$PdfSettingsFromJson(json);

  const PdfSettings._();

  static PdfSettings get defaultSettings => PdfSettings(
    id: 'default',
    companyName: 'We Decor Events',
    companyAddress: '123 Event Street, Melbourne VIC 3000',
    companyPhone: '+61 3 1234 5678',
    companyEmail: 'info@wedecorevents.com',
    companyWebsite: 'www.wedecorevents.com',
    companyLogo: '',
    quotePrefix: 'WD-Q',
    invoicePrefix: 'WD-I',
    nextQuoteNumber: 1001,
    nextInvoiceNumber: 2001,
    currency: 'AUD',
    gstPercentage: 10.0,
    gstEnabled: true,
    gstNumber: '12 345 678 901',
    abnNumber: '12 345 678 901',
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );

  String generateDocumentNumber(PdfDocumentType type) {
    switch (type) {
      case PdfDocumentType.quote:
        return '$quotePrefix-${nextQuoteNumber.toString().padLeft(4, '0')}';
      case PdfDocumentType.invoice:
        return '$invoicePrefix-${nextInvoiceNumber.toString().padLeft(4, '0')}';
    }
  }

  String get formattedAddress => companyAddress.replaceAll(', ', '\n');
  String get formattedContact => '$companyPhone\n$companyEmail\n$companyWebsite';
}

enum PdfDocumentType {
  quote,
  invoice,
}

extension PdfDocumentTypeExtension on PdfDocumentType {
  String get displayName {
    switch (this) {
      case PdfDocumentType.quote:
        return 'Quote';
      case PdfDocumentType.invoice:
        return 'Invoice';
    }
  }

  String get fileNamePrefix {
    switch (this) {
      case PdfDocumentType.quote:
        return 'quote';
      case PdfDocumentType.invoice:
        return 'invoice';
    }
  }

  String get iconName {
    switch (this) {
      case PdfDocumentType.quote:
        return 'description';
      case PdfDocumentType.invoice:
        return 'receipt';
    }
  }
}

enum PdfStatus {
  draft,
  sent,
  accepted,
  rejected,
  paid,
  cancelled,
}

extension PdfStatusExtension on PdfStatus {
  String get displayName {
    switch (this) {
      case PdfStatus.draft:
        return 'Draft';
      case PdfStatus.sent:
        return 'Sent';
      case PdfStatus.accepted:
        return 'Accepted';
      case PdfStatus.rejected:
        return 'Rejected';
      case PdfStatus.paid:
        return 'Paid';
      case PdfStatus.cancelled:
        return 'Cancelled';
    }
  }

  String get color {
    switch (this) {
      case PdfStatus.draft:
        return 'grey';
      case PdfStatus.sent:
        return 'blue';
      case PdfStatus.accepted:
        return 'green';
      case PdfStatus.rejected:
        return 'red';
      case PdfStatus.paid:
        return 'green';
      case PdfStatus.cancelled:
        return 'red';
    }
  }
}

@freezed
class PdfGenerationRequest with _$PdfGenerationRequest {
  const factory PdfGenerationRequest({
    required String enquiryId,
    required PdfDocumentType type,
    required String customerName,
    required String customerEmail,
    required String customerPhone,
    required String customerAddress,
    required String eventType,
    required String eventDate,
    required String eventLocation,
    required String description,
    required double subtotal,
    required double discountAmount,
    required double discountPercentage,
    required double gstAmount,
    required double gstPercentage,
    required double totalAmount,
    required String currency,
    String? notes,
    String? terms,
    String? validUntil,
    Map<String, dynamic>? customFields,
  }) = _PdfGenerationRequest;

  factory PdfGenerationRequest.fromJson(Map<String, dynamic> json) => _$PdfGenerationRequestFromJson(json);

  const PdfGenerationRequest._();

  String get formattedEventDate {
    try {
      final date = DateTime.parse(eventDate);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return eventDate;
    }
  }

  String get formattedSubtotal => '$currency ${subtotal.toStringAsFixed(2)}';
  String get formattedDiscount => '$currency ${discountAmount.toStringAsFixed(2)}';
  String get formattedGst => '$currency ${gstAmount.toStringAsFixed(2)}';
  String get formattedTotal => '$currency ${totalAmount.toStringAsFixed(2)}';
  String get formattedDiscountPercentage => '${discountPercentage.toStringAsFixed(1)}%';
  String get formattedGstPercentage => '${gstPercentage.toStringAsFixed(1)}%';
}
