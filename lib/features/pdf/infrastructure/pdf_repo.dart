import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/pdf_document.dart';
import 'pdf_generation_service.dart';

part 'pdf_repo.g.dart';

@riverpod
PdfRepo pdfRepo(PdfRepoRef ref) {
  return PdfRepo(FirebaseFirestore.instance);
}

class PdfRepo {
  final FirebaseFirestore _firestore;
  final PdfGenerationService _pdfService = PdfGenerationService();

  PdfRepo(this._firestore);

  CollectionReference<Map<String, dynamic>> get _pdfDocumentsCollection =>
      _firestore.collection('pdfDocuments');

  CollectionReference<Map<String, dynamic>> get _pdfSettingsCollection =>
      _firestore.collection('pdfSettings');

  // PDF Document CRUD Operations
  Future<PdfDocument> createPdfDocument(PdfDocument pdfDocument) async {
    try {
      final docRef = await _pdfDocumentsCollection.add(pdfDocument.toJson());
      return pdfDocument.copyWith(id: docRef.id);
    } catch (e) {
      print('Failed to create PDF document: $e');
      rethrow;
    }
  }

  Future<PdfDocument?> getPdfDocument(String pdfDocumentId) async {
    try {
      final doc = await _pdfDocumentsCollection.doc(pdfDocumentId).get();
      if (!doc.exists) {
        return null;
      }
      return PdfDocument.fromJson(doc.data()!..['id'] = doc.id);
    } catch (e) {
      print('Failed to get PDF document: $e');
      rethrow;
    }
  }

  Future<List<PdfDocument>> getPdfDocumentsByEnquiry(String enquiryId) async {
    try {
      final querySnapshot = await _pdfDocumentsCollection
          .where('enquiryId', isEqualTo: enquiryId)
          .orderBy('createdAt', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => PdfDocument.fromJson(doc.data()..['id'] = doc.id))
          .toList();
    } catch (e) {
      print('Failed to get PDF documents by enquiry: $e');
      rethrow;
    }
  }

  Future<PdfDocument> updatePdfDocument(PdfDocument pdfDocument) async {
    try {
      await _pdfDocumentsCollection.doc(pdfDocument.id).update(pdfDocument.toJson());
      return pdfDocument;
    } catch (e) {
      print('Failed to update PDF document: $e');
      rethrow;
    }
  }

  Future<void> deletePdfDocument(String pdfDocumentId) async {
    try {
      await _pdfDocumentsCollection.doc(pdfDocumentId).delete();
    } catch (e) {
      print('Failed to delete PDF document: $e');
      rethrow;
    }
  }

  // PDF Generation
  Future<PdfDocument> generateQuote(PdfGenerationRequest request) async {
    try {
      final pdfDocument = await _pdfService.generateQuote(request);
      return await createPdfDocument(pdfDocument);
    } catch (e) {
      print('Failed to generate quote: $e');
      rethrow;
    }
  }

  Future<PdfDocument> generateInvoice(PdfGenerationRequest request) async {
    try {
      final pdfDocument = await _pdfService.generateInvoice(request);
      return await createPdfDocument(pdfDocument);
    } catch (e) {
      print('Failed to generate invoice: $e');
      rethrow;
    }
  }

  // PDF Settings
  Future<PdfSettings> getPdfSettings() async {
    try {
      final doc = await _pdfSettingsCollection.doc('default').get();
      
      if (!doc.exists) {
        // Create default settings if they don't exist
        final defaultSettings = PdfSettings.defaultSettings;
        await _pdfSettingsCollection.doc('default').set(defaultSettings.toJson());
        return defaultSettings;
      }

      return PdfSettings.fromJson(doc.data()!);
    } catch (e) {
      print('Failed to get PDF settings: $e');
      return PdfSettings.defaultSettings;
    }
  }

  Future<PdfSettings> updatePdfSettings(PdfSettings settings) async {
    try {
      await _pdfSettingsCollection.doc(settings.id).set(settings.toJson());
      return settings;
    } catch (e) {
      print('Failed to update PDF settings: $e');
      rethrow;
    }
  }

  // PDF File Operations
  Future<void> sharePdf(PdfDocument pdfDocument) async {
    try {
      final file = File(pdfDocument.filePath);
      if (await file.exists()) {
        await _pdfService.sharePdf(file);
      } else {
        throw Exception('PDF file not found: ${pdfDocument.filePath}');
      }
    } catch (e) {
      print('Failed to share PDF: $e');
      rethrow;
    }
  }

  Future<void> printPdf(PdfDocument pdfDocument) async {
    try {
      final file = File(pdfDocument.filePath);
      if (await file.exists()) {
        await _pdfService.printPdf(file);
      } else {
        throw Exception('PDF file not found: ${pdfDocument.filePath}');
      }
    } catch (e) {
      print('Failed to print PDF: $e');
      rethrow;
    }
  }

  Future<void> previewPdf(PdfDocument pdfDocument) async {
    try {
      final file = File(pdfDocument.filePath);
      if (await file.exists()) {
        await _pdfService.previewPdf(file);
      } else {
        throw Exception('PDF file not found: ${pdfDocument.filePath}');
      }
    } catch (e) {
      print('Failed to preview PDF: $e');
      rethrow;
    }
  }

  // Streams for real-time updates
  Stream<List<PdfDocument>> getPdfDocumentsByEnquiryStream(String enquiryId) {
    return _pdfDocumentsCollection
        .where('enquiryId', isEqualTo: enquiryId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => PdfDocument.fromJson(doc.data()..['id'] = doc.id))
            .toList());
  }

  Stream<PdfSettings> getPdfSettingsStream() {
    return _pdfSettingsCollection
        .doc('default')
        .snapshots()
        .map((snapshot) {
      if (!snapshot.exists) {
        return PdfSettings.defaultSettings;
      }
      return PdfSettings.fromJson(snapshot.data()!);
    });
  }

  // Document number generation
  Future<String> generateNextDocumentNumber(PdfDocumentType type) async {
    try {
      final settings = await getPdfSettings();
      final documentNumber = settings.generateDocumentNumber(type);
      
      // Update the next number in settings
      final updatedSettings = settings.copyWith(
        nextQuoteNumber: type == PdfDocumentType.quote 
            ? settings.nextQuoteNumber + 1 
            : settings.nextQuoteNumber,
        nextInvoiceNumber: type == PdfDocumentType.invoice 
            ? settings.nextInvoiceNumber + 1 
            : settings.nextInvoiceNumber,
        updatedAt: DateTime.now(),
      );
      
      await updatePdfSettings(updatedSettings);
      return documentNumber;
    } catch (e) {
      print('Failed to generate next document number: $e');
      rethrow;
    }
  }
}
