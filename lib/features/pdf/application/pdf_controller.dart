import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../domain/pdf_document.dart';
import '../infrastructure/pdf_repo.dart';
import '../../auth/application/auth_controller.dart';

part 'pdf_controller.g.dart';
part 'pdf_controller.freezed.dart';

@riverpod
class PdfController extends _$PdfController {
  @override
  PdfState build() {
    return const PdfState.idle();
  }

  Future<void> generateQuote({
    required String enquiryId,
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
  }) async {
    state = const PdfState.loading();

    try {
      final authState = ref.read(authControllerProvider);
      if (authState == null) {
        state = const PdfState.failure('User not authenticated');
        return;
      }

      final repo = ref.read(pdfRepoProvider);
      final request = PdfGenerationRequest(
        enquiryId: enquiryId,
        type: PdfDocumentType.quote,
        customerName: customerName,
        customerEmail: customerEmail,
        customerPhone: customerPhone,
        customerAddress: customerAddress,
        eventType: eventType,
        eventDate: eventDate,
        eventLocation: eventLocation,
        description: description,
        subtotal: subtotal,
        discountAmount: discountAmount,
        discountPercentage: discountPercentage,
        gstAmount: gstAmount,
        gstPercentage: gstPercentage,
        totalAmount: totalAmount,
        currency: currency,
        notes: notes,
        terms: terms,
        validUntil: validUntil,
      );

      final pdfDocument = await repo.generateQuote(request);
      state = PdfState.success(pdfDocument);
    } catch (e) {
      state = PdfState.failure('Failed to generate quote: $e');
    }
  }

  Future<void> generateInvoice({
    required String enquiryId,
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
  }) async {
    state = const PdfState.loading();

    try {
      final authState = ref.read(authControllerProvider);
      if (authState == null) {
        state = const PdfState.failure('User not authenticated');
        return;
      }

      final repo = ref.read(pdfRepoProvider);
      final request = PdfGenerationRequest(
        enquiryId: enquiryId,
        type: PdfDocumentType.invoice,
        customerName: customerName,
        customerEmail: customerEmail,
        customerPhone: customerPhone,
        customerAddress: customerAddress,
        eventType: eventType,
        eventDate: eventDate,
        eventLocation: eventLocation,
        description: description,
        subtotal: subtotal,
        discountAmount: discountAmount,
        discountPercentage: discountPercentage,
        gstAmount: gstAmount,
        gstPercentage: gstPercentage,
        totalAmount: totalAmount,
        currency: currency,
        notes: notes,
        terms: terms,
      );

      final pdfDocument = await repo.generateInvoice(request);
      state = PdfState.success(pdfDocument);
    } catch (e) {
      state = PdfState.failure('Failed to generate invoice: $e');
    }
  }

  Future<void> sharePdf(PdfDocument pdfDocument) async {
    try {
      final repo = ref.read(pdfRepoProvider);
      await repo.sharePdf(pdfDocument);
    } catch (e) {
      state = PdfState.failure('Failed to share PDF: $e');
    }
  }

  Future<void> printPdf(PdfDocument pdfDocument) async {
    try {
      final repo = ref.read(pdfRepoProvider);
      await repo.printPdf(pdfDocument);
    } catch (e) {
      state = PdfState.failure('Failed to print PDF: $e');
    }
  }

  Future<void> previewPdf(PdfDocument pdfDocument) async {
    try {
      final repo = ref.read(pdfRepoProvider);
      await repo.previewPdf(pdfDocument);
    } catch (e) {
      state = PdfState.failure('Failed to preview PDF: $e');
    }
  }

  Future<void> updatePdfStatus(String pdfDocumentId, PdfStatus status) async {
    try {
      final repo = ref.read(pdfRepoProvider);
      final pdfDocument = await repo.getPdfDocument(pdfDocumentId);
      if (pdfDocument != null) {
        final updatedDocument = pdfDocument.copyWith(
          status: status,
          updatedAt: DateTime.now(),
        );
        await repo.updatePdfDocument(updatedDocument);
      }
    } catch (e) {
      state = PdfState.failure('Failed to update PDF status: $e');
    }
  }

  void reset() {
    state = const PdfState.idle();
  }
}

// Stream providers for real-time data
@riverpod
Stream<List<PdfDocument>> pdfDocumentsByEnquiry(PdfDocumentsByEnquiryRef ref, String enquiryId) {
  final repo = ref.watch(pdfRepoProvider);
  return repo.getPdfDocumentsByEnquiryStream(enquiryId);
}

@riverpod
Stream<PdfSettings> pdfSettings(PdfSettingsRef ref) {
  final repo = ref.watch(pdfRepoProvider);
  return repo.getPdfSettingsStream();
}

@riverpod
Future<List<PdfDocument>> pdfDocumentsByEnquiryFuture(PdfDocumentsByEnquiryFutureRef ref, String enquiryId) async {
  final repo = ref.watch(pdfRepoProvider);
  return repo.getPdfDocumentsByEnquiry(enquiryId);
}

@freezed
class PdfState with _$PdfState {
  const factory PdfState.idle() = _Idle;
  const factory PdfState.loading() = _Loading;
  const factory PdfState.success(PdfDocument pdfDocument) = _Success;
  const factory PdfState.failure(String message) = _Failure;

  const PdfState._();

  bool get isIdle => this is _Idle;
  bool get isLoading => this is _Loading;
  bool get isSuccess => this is _Success;
  bool get isFailure => this is _Failure;

  String? get errorMessage => whenOrNull(failure: (message) => message);
  PdfDocument? get pdfDocument => whenOrNull(success: (pdfDocument) => pdfDocument);
}
