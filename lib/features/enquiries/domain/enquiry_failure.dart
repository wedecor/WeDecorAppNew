import 'package:freezed_annotation/freezed_annotation.dart';

part 'enquiry_failure.freezed.dart';

@freezed
class EnquiryFailure with _$EnquiryFailure {
  const factory EnquiryFailure.notFound() = NotFound;
  const factory EnquiryFailure.permissionDenied() = PermissionDenied;
  const factory EnquiryFailure.networkError() = NetworkError;
  const factory EnquiryFailure.validationError(String message) = ValidationError;
  const factory EnquiryFailure.unknown(String message) = Unknown;

  const EnquiryFailure._();

  String get message {
    return when(
      notFound: () => 'Enquiry not found',
      permissionDenied: () => 'You do not have permission to access this enquiry',
      networkError: () => 'Network error. Please check your connection',
      validationError: (message) => message,
      unknown: (message) => message,
    );
  }
}
