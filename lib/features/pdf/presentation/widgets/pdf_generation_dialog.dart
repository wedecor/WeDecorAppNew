import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/pdf_document.dart';
import '../../application/pdf_controller.dart';
import '../../../enquiries/domain/enquiry.dart';
import '../../../finance/domain/financial_data.dart';

class PdfGenerationDialog extends ConsumerStatefulWidget {
  final Enquiry enquiry;
  final FinancialData? financialData;

  const PdfGenerationDialog({
    super.key,
    required this.enquiry,
    this.financialData,
  });

  @override
  ConsumerState<PdfGenerationDialog> createState() => _PdfGenerationDialogState();
}

class _PdfGenerationDialogState extends ConsumerState<PdfGenerationDialog> {
  PdfDocumentType _selectedType = PdfDocumentType.quote;
  String? _notes;
  String? _terms;
  String? _validUntil;

  @override
  void initState() {
    super.initState();
    _validUntil = DateTime.now().add(const Duration(days: 30)).toIso8601String().split('T')[0];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final pdfState = ref.watch(pdfControllerProvider);

    return AlertDialog(
      title: const Text('Generate PDF Document'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Document Type Selection
            Text(
              'Document Type:',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: RadioListTile<PdfDocumentType>(
                    title: const Text('Quote'),
                    value: PdfDocumentType.quote,
                    groupValue: _selectedType,
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          _selectedType = value;
                        });
                      }
                    },
                  ),
                ),
                Expanded(
                  child: RadioListTile<PdfDocumentType>(
                    title: const Text('Invoice'),
                    value: PdfDocumentType.invoice,
                    groupValue: _selectedType,
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          _selectedType = value;
                        });
                      }
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Notes Field
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Notes (Optional)',
                hintText: 'Additional notes for the document...',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
              onChanged: (value) => _notes = value.trim().isEmpty ? null : value.trim(),
            ),
            const SizedBox(height: 16),

            // Terms Field
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Terms & Conditions (Optional)',
                hintText: 'Custom terms and conditions...',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
              onChanged: (value) => _terms = value.trim().isEmpty ? null : value.trim(),
            ),
            const SizedBox(height: 16),

            // Valid Until Field (for quotes only)
            if (_selectedType == PdfDocumentType.quote) ...[
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Valid Until',
                  hintText: 'YYYY-MM-DD',
                  border: OutlineInputBorder(),
                ),
                initialValue: _validUntil,
                onChanged: (value) => _validUntil = value.trim().isEmpty ? null : value.trim(),
              ),
              const SizedBox(height: 16),
            ],

            // Financial Summary Preview
            if (widget.financialData != null) ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceVariant,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: colorScheme.outline.withOpacity(0.2)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Financial Summary:',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildFinancialRow('Subtotal:', widget.financialData!.formattedSubtotal),
                    if (widget.financialData!.discountAmount > 0)
                      _buildFinancialRow('Discount:', '-${widget.financialData!.formattedDiscount}'),
                    _buildFinancialRow('GST:', widget.financialData!.formattedGst),
                    const Divider(),
                    _buildFinancialRow('Total:', widget.financialData!.formattedTotal, isTotal: true),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: pdfState.isLoading ? null : _generatePdf,
          child: pdfState.isLoading
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text('Generate ${_selectedType.displayName}'),
        ),
      ],
    );
  }

  Widget _buildFinancialRow(String label, String value, {bool isTotal = false}) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: theme.textTheme.bodySmall?.copyWith(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _generatePdf() async {
    if (widget.financialData == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Financial data is required to generate PDF'),
        ),
      );
      return;
    }

    final financialData = widget.financialData!;

    if (_selectedType == PdfDocumentType.quote) {
      await ref.read(pdfControllerProvider.notifier).generateQuote(
        enquiryId: widget.enquiry.id,
        customerName: widget.enquiry.customerName,
        customerEmail: widget.enquiry.customerEmail,
        customerPhone: widget.enquiry.customerPhone,
        customerAddress: widget.enquiry.eventLocation,
        eventType: widget.enquiry.eventType,
        eventDate: widget.enquiry.eventDate.toIso8601String(),
        eventLocation: widget.enquiry.eventLocation,
        description: widget.enquiry.description ?? '',
        subtotal: financialData.subtotal,
        discountAmount: financialData.discountAmount,
        discountPercentage: financialData.discountPercentage,
        gstAmount: financialData.gstAmount,
        gstPercentage: financialData.gstPercentage,
        totalAmount: financialData.totalAmount,
        currency: financialData.currency,
        notes: _notes,
        terms: _terms,
        validUntil: _validUntil,
      );
    } else {
      await ref.read(pdfControllerProvider.notifier).generateInvoice(
        enquiryId: widget.enquiry.id,
        customerName: widget.enquiry.customerName,
        customerEmail: widget.enquiry.customerEmail,
        customerPhone: widget.enquiry.customerPhone,
        customerAddress: widget.enquiry.eventLocation,
        eventType: widget.enquiry.eventType,
        eventDate: widget.enquiry.eventDate.toIso8601String(),
        eventLocation: widget.enquiry.eventLocation,
        description: widget.enquiry.description ?? '',
        subtotal: financialData.subtotal,
        discountAmount: financialData.discountAmount,
        discountPercentage: financialData.discountPercentage,
        gstAmount: financialData.gstAmount,
        gstPercentage: financialData.gstPercentage,
        totalAmount: financialData.totalAmount,
        currency: financialData.currency,
        notes: _notes,
        terms: _terms,
      );
    }

    if (mounted) {
      final pdfState = ref.read(pdfControllerProvider);
      if (pdfState.isSuccess) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${_selectedType.displayName} generated successfully'),
            action: SnackBarAction(
              label: 'View',
              onPressed: () => _showPdfActions(pdfState.pdfDocument!),
            ),
          ),
        );
      } else if (pdfState.isFailure) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(pdfState.errorMessage ?? 'Failed to generate PDF'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }
  }

  void _showPdfActions(PdfDocument pdfDocument) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'PDF Generated: ${pdfDocument.displayName}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      ref.read(pdfControllerProvider.notifier).previewPdf(pdfDocument);
                    },
                    icon: const Icon(Icons.visibility),
                    label: const Text('Preview'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      ref.read(pdfControllerProvider.notifier).sharePdf(pdfDocument);
                    },
                    icon: const Icon(Icons.share),
                    label: const Text('Share'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      ref.read(pdfControllerProvider.notifier).printPdf(pdfDocument);
                    },
                    icon: const Icon(Icons.print),
                    label: const Text('Print'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Close'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
