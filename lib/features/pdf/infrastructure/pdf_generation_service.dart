import 'dart:io';
import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';
import '../domain/pdf_document.dart' as pdf_domain;

class PdfGenerationService {
  static const double _pageWidth = 8.5 * 72; // 8.5 inches in points
  static const double _pageHeight = 11 * 72; // 11 inches in points
  static const double _margin = 72; // 1 inch margin

  Future<pdf_domain.PdfDocument> generateQuote(pdf_domain.PdfGenerationRequest request) async {
    final pdf = pw.Document();
    final settings = pdf_domain.PdfSettings.defaultSettings;
    
    // Generate document number
    final documentNumber = settings.generateDocumentNumber(pdf_domain.PdfDocumentType.quote);
    
    // Create PDF content
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.letter,
        margin: const pw.EdgeInsets.all(_margin),
        build: (pw.Context context) {
          return _buildQuoteContent(context, request, settings, documentNumber);
        },
      ),
    );

    // Save PDF to file
    final file = await _savePdfToFile(pdf, documentNumber, pdf_domain.PdfDocumentType.quote);
    
    // Create PDF document record
    return pdf_domain.PdfDocument(
      id: '',
      enquiryId: request.enquiryId,
      type: pdf_domain.PdfDocumentType.quote,
      documentNumber: documentNumber,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      status: pdf_domain.PdfStatus.draft,
      filePath: file.path,
      fileSize: await file.length(),
      mimeType: 'application/pdf',
      notes: request.notes,
      createdBy: null, // Will be set by the caller
      updatedBy: null,
      metadata: {
        'subtotal': request.subtotal,
        'discountAmount': request.discountAmount,
        'gstAmount': request.gstAmount,
        'totalAmount': request.totalAmount,
        'eventType': request.eventType,
        'eventDate': request.eventDate,
      },
    );
  }

  Future<pdf_domain.PdfDocument> generateInvoice(pdf_domain.PdfGenerationRequest request) async {
    final pdf = pw.Document();
    final settings = pdf_domain.PdfSettings.defaultSettings;
    
    // Generate document number
    final documentNumber = settings.generateDocumentNumber(pdf_domain.PdfDocumentType.invoice);
    
    // Create PDF content
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.letter,
        margin: const pw.EdgeInsets.all(_margin),
        build: (pw.Context context) {
          return _buildInvoiceContent(context, request, settings, documentNumber);
        },
      ),
    );

    // Save PDF to file
    final file = await _savePdfToFile(pdf, documentNumber, pdf_domain.PdfDocumentType.invoice);
    
    // Create PDF document record
    return pdf_domain.PdfDocument(
      id: '',
      enquiryId: request.enquiryId,
      type: pdf_domain.PdfDocumentType.invoice,
      documentNumber: documentNumber,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      status: pdf_domain.PdfStatus.draft,
      filePath: file.path,
      fileSize: await file.length(),
      mimeType: 'application/pdf',
      notes: request.notes,
      createdBy: null, // Will be set by the caller
      updatedBy: null,
      metadata: {
        'subtotal': request.subtotal,
        'discountAmount': request.discountAmount,
        'gstAmount': request.gstAmount,
        'totalAmount': request.totalAmount,
        'eventType': request.eventType,
        'eventDate': request.eventDate,
      },
    );
  }

  pw.Widget _buildQuoteContent(
    pw.Context context,
    pdf_domain.PdfGenerationRequest request,
    pdf_domain.PdfSettings settings,
    String documentNumber,
  ) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _buildHeader(settings, documentNumber, 'QUOTE'),
        pw.SizedBox(height: 20),
        _buildCustomerInfo(request),
        pw.SizedBox(height: 20),
        _buildEventDetails(request),
        pw.SizedBox(height: 20),
        _buildFinancialSummary(request, settings),
        pw.SizedBox(height: 20),
        _buildTermsAndConditions(request, settings),
        pw.SizedBox(height: 20),
        _buildFooter(settings),
      ],
    );
  }

  pw.Widget _buildInvoiceContent(
    pw.Context context,
    pdf_domain.PdfGenerationRequest request,
    pdf_domain.PdfSettings settings,
    String documentNumber,
  ) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _buildHeader(settings, documentNumber, 'INVOICE'),
        pw.SizedBox(height: 20),
        _buildCustomerInfo(request),
        pw.SizedBox(height: 20),
        _buildEventDetails(request),
        pw.SizedBox(height: 20),
        _buildFinancialSummary(request, settings),
        pw.SizedBox(height: 20),
        _buildPaymentTerms(request, settings),
        pw.SizedBox(height: 20),
        _buildFooter(settings),
      ],
    );
  }

  pw.Widget _buildHeader(pdf_domain.PdfSettings settings, String documentNumber, String documentType) {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [
        pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              settings.companyName,
              style: pw.TextStyle(
                fontSize: 24,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.blue900,
              ),
            ),
            pw.SizedBox(height: 8),
            pw.Text(
              settings.formattedAddress,
              style: const pw.TextStyle(fontSize: 10),
            ),
            pw.SizedBox(height: 4),
            pw.Text(
              settings.formattedContact,
              style: const pw.TextStyle(fontSize: 10),
            ),
            if (settings.gstEnabled) ...[
              pw.SizedBox(height: 4),
              pw.Text(
                'GST: ${settings.gstNumber}',
                style: const pw.TextStyle(fontSize: 10),
              ),
              pw.Text(
                'ABN: ${settings.abnNumber}',
                style: const pw.TextStyle(fontSize: 10),
              ),
            ],
          ],
        ),
        pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.end,
          children: [
            pw.Text(
              documentType,
              style: pw.TextStyle(
                fontSize: 20,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.blue900,
              ),
            ),
            pw.SizedBox(height: 8),
            pw.Text(
              'Document #: $documentNumber',
              style: const pw.TextStyle(fontSize: 12),
            ),
            pw.Text(
              'Date: ${_formatDate(DateTime.now())}',
              style: const pw.TextStyle(fontSize: 12),
            ),
          ],
        ),
      ],
    );
  }

  pw.Widget _buildCustomerInfo(pdf_domain.PdfGenerationRequest request) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(12),
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey300),
        borderRadius: pw.BorderRadius.circular(8),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            'Bill To:',
            style: pw.TextStyle(
              fontSize: 14,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.SizedBox(height: 8),
          pw.Text(request.customerName, style: const pw.TextStyle(fontSize: 12)),
          pw.Text(request.customerEmail, style: const pw.TextStyle(fontSize: 12)),
          pw.Text(request.customerPhone, style: const pw.TextStyle(fontSize: 12)),
          pw.Text(request.customerAddress, style: const pw.TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  pw.Widget _buildEventDetails(pdf_domain.PdfGenerationRequest request) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(12),
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey300),
        borderRadius: pw.BorderRadius.circular(8),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            'Event Details:',
            style: pw.TextStyle(
              fontSize: 14,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.SizedBox(height: 8),
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text('Event Type:', style: const pw.TextStyle(fontSize: 12)),
              pw.Text(request.eventType, style: const pw.TextStyle(fontSize: 12)),
            ],
          ),
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text('Event Date:', style: const pw.TextStyle(fontSize: 12)),
              pw.Text(request.formattedEventDate, style: const pw.TextStyle(fontSize: 12)),
            ],
          ),
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text('Location:', style: const pw.TextStyle(fontSize: 12)),
              pw.Text(request.eventLocation, style: const pw.TextStyle(fontSize: 12)),
            ],
          ),
          if (request.description.isNotEmpty) ...[
            pw.SizedBox(height: 8),
            pw.Text('Description:', style: const pw.TextStyle(fontSize: 12)),
            pw.Text(request.description, style: const pw.TextStyle(fontSize: 12)),
          ],
        ],
      ),
    );
  }

  pw.Widget _buildFinancialSummary(pdf_domain.PdfGenerationRequest request, pdf_domain.PdfSettings settings) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(12),
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey300),
        borderRadius: pw.BorderRadius.circular(8),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            'Financial Summary:',
            style: pw.TextStyle(
              fontSize: 14,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.SizedBox(height: 8),
          _buildFinancialRow('Subtotal:', request.formattedSubtotal),
          if (request.discountAmount > 0) ...[
            _buildFinancialRow('Discount (${request.formattedDiscountPercentage}):', '-${request.formattedDiscount}'),
          ],
          if (settings.gstEnabled) ...[
            _buildFinancialRow('GST (${request.formattedGstPercentage}):', request.formattedGst),
          ],
          pw.Divider(),
          _buildFinancialRow('Total:', request.formattedTotal, isTotal: true),
        ],
      ),
    );
  }

  pw.Widget _buildFinancialRow(String label, String value, {bool isTotal = false}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 2),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(
            label,
            style: pw.TextStyle(
              fontSize: isTotal ? 14 : 12,
              fontWeight: isTotal ? pw.FontWeight.bold : pw.FontWeight.normal,
            ),
          ),
          pw.Text(
            value,
            style: pw.TextStyle(
              fontSize: isTotal ? 14 : 12,
              fontWeight: isTotal ? pw.FontWeight.bold : pw.FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  pw.Widget _buildTermsAndConditions(pdf_domain.PdfGenerationRequest request, pdf_domain.PdfSettings settings) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'Terms & Conditions:',
          style: pw.TextStyle(
            fontSize: 14,
            fontWeight: pw.FontWeight.bold,
          ),
        ),
        pw.SizedBox(height: 8),
        pw.Text(
          '• This quote is valid for 30 days from the date of issue.',
          style: const pw.TextStyle(fontSize: 10),
        ),
        pw.Text(
          '• A 50% deposit is required to confirm the booking.',
          style: const pw.TextStyle(fontSize: 10),
        ),
        pw.Text(
          '• Final payment is due 7 days before the event.',
          style: const pw.TextStyle(fontSize: 10),
        ),
        pw.Text(
          '• All prices include GST unless otherwise stated.',
          style: const pw.TextStyle(fontSize: 10),
        ),
        if (request.validUntil != null) ...[
          pw.SizedBox(height: 8),
          pw.Text(
            'Valid Until: ${request.validUntil}',
            style: pw.TextStyle(
              fontSize: 12,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
        ],
      ],
    );
  }

  pw.Widget _buildPaymentTerms(pdf_domain.PdfGenerationRequest request, pdf_domain.PdfSettings settings) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'Payment Terms:',
          style: pw.TextStyle(
            fontSize: 14,
            fontWeight: pw.FontWeight.bold,
          ),
        ),
        pw.SizedBox(height: 8),
        pw.Text(
          '• Payment is due within 30 days of invoice date.',
          style: const pw.TextStyle(fontSize: 10),
        ),
        pw.Text(
          '• Late payments may incur a 2% monthly service charge.',
          style: const pw.TextStyle(fontSize: 10),
        ),
        pw.Text(
          '• Payment methods: Bank transfer, Credit card, Cash.',
          style: const pw.TextStyle(fontSize: 10),
        ),
        pw.Text(
          '• All prices include GST unless otherwise stated.',
          style: const pw.TextStyle(fontSize: 10),
        ),
      ],
    );
  }

  pw.Widget _buildFooter(pdf_domain.PdfSettings settings) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(12),
      decoration: pw.BoxDecoration(
        color: PdfColors.grey100,
        borderRadius: pw.BorderRadius.circular(8),
      ),
      child: pw.Column(
        children: [
          pw.Text(
            'Thank you for choosing ${settings.companyName}!',
            style: pw.TextStyle(
              fontSize: 12,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.SizedBox(height: 4),
          pw.Text(
            'For any questions, please contact us at ${settings.companyEmail} or ${settings.companyPhone}',
            style: const pw.TextStyle(fontSize: 10),
            textAlign: pw.TextAlign.center,
          ),
        ],
      ),
    );
  }

  Future<File> _savePdfToFile(pw.Document pdf, String documentNumber, pdf_domain.PdfDocumentType type) async {
    final directory = await getApplicationDocumentsDirectory();
    final fileName = '${type.fileNamePrefix}_$documentNumber.pdf';
    final file = File('${directory.path}/$fileName');
    await file.writeAsBytes(await pdf.save());
    return file;
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  // PDF sharing and printing methods
  Future<void> sharePdf(File pdfFile) async {
    await Share.shareXFiles([XFile(pdfFile.path)]);
  }

  Future<void> printPdf(File pdfFile) async {
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => await pdfFile.readAsBytes(),
    );
  }

  Future<void> previewPdf(File pdfFile) async {
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => await pdfFile.readAsBytes(),
      name: pdfFile.path.split('/').last,
    );
  }
}
