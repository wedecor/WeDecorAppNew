import 'package:freezed_annotation/freezed_annotation.dart';

part 'enquiry.freezed.dart';
part 'enquiry.g.dart';

@freezed
class Enquiry with _$Enquiry {
  const factory Enquiry({
    required String id,
    required String customerName,
    required String customerEmail,
    required String customerPhone,
    required String eventType,
    required String status,
    required DateTime eventDate,
    required String eventLocation,
    String? description,
    String? assignedTo,
    String? assignedToName,
    @Default(0) int estimatedBudget,
    @Default(0) int actualCost,
    @Default(false) bool isQuoteGenerated,
    @Default(false) bool isInvoiceGenerated,
    required DateTime createdAt,
    required DateTime updatedAt,
    String? createdBy,
    String? createdByName,
    String? source,
    String? location,
    String? notes,
  }) = _Enquiry;

  factory Enquiry.fromJson(Map<String, dynamic> json) => _$EnquiryFromJson(json);

  const Enquiry._();

  bool get isAssigned => assignedTo != null;
  bool get isCompleted => status == 'completed';
  bool get isCancelled => status == 'cancelled';
  bool get isPending => status == 'pending';
  bool get isInProgress => status == 'in_progress';
  
  String get statusDisplayName {
    switch (status) {
      case 'pending':
        return 'Pending';
      case 'in_progress':
        return 'In Progress';
      case 'completed':
        return 'Completed';
      case 'cancelled':
        return 'Cancelled';
      default:
        return status;
    }
  }
  
  String get eventTypeDisplayName {
    switch (eventType) {
      case 'wedding':
        return 'Wedding';
      case 'corporate':
        return 'Corporate Event';
      case 'birthday':
        return 'Birthday Party';
      case 'anniversary':
        return 'Anniversary';
      case 'other':
        return 'Other';
      default:
        return eventType;
    }
  }
}
