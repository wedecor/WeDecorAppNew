import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/pdf_document.dart';
import '../../application/pdf_controller.dart';

class PdfDocumentsList extends ConsumerWidget {
  final String enquiryId;

  const PdfDocumentsList({
    super.key,
    required this.enquiryId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final pdfDocumentsAsync = ref.watch(pdfDocumentsByEnquiryProvider(enquiryId));

    return pdfDocumentsAsync.when(
      data: (pdfDocuments) {
        if (pdfDocuments.isEmpty) {
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colorScheme.surfaceVariant,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                Icon(
                  Icons.description_outlined,
                  size: 48,
                  color: colorScheme.onSurfaceVariant,
                ),
                const SizedBox(height: 8),
                Text(
                  'No PDF documents generated yet',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Generated Documents',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            ...pdfDocuments.map((pdfDocument) => _buildPdfDocumentCard(
              context,
              ref,
              pdfDocument,
              theme,
              colorScheme,
            )),
          ],
        );
      },
      loading: () => const Center(
        child: CircularProgressIndicator(),
      ),
      error: (error, stack) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colorScheme.errorContainer,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Icon(
              Icons.error_outline,
              color: colorScheme.onErrorContainer,
            ),
            const SizedBox(height: 8),
            Text(
              'Error loading PDF documents: $error',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onErrorContainer,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPdfDocumentCard(
    BuildContext context,
    WidgetRef ref,
    PdfDocument pdfDocument,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _getStatusColor(pdfDocument.status, colorScheme),
          child: Icon(
            _getDocumentIcon(pdfDocument.type),
            color: colorScheme.onPrimary,
          ),
        ),
        title: Text(
          pdfDocument.displayName,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Created: ${_formatDate(pdfDocument.createdAt)}',
              style: theme.textTheme.bodySmall,
            ),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: _getStatusColor(pdfDocument.status, colorScheme).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: _getStatusColor(pdfDocument.status, colorScheme).withOpacity(0.3),
                    ),
                  ),
                  child: Text(
                    pdfDocument.status.displayName,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: _getStatusColor(pdfDocument.status, colorScheme),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '${(pdfDocument.fileSize / 1024).toStringAsFixed(1)} KB',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (value) => _handleMenuAction(context, ref, pdfDocument, value),
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'preview',
              child: ListTile(
                leading: Icon(Icons.visibility),
                title: Text('Preview'),
                contentPadding: EdgeInsets.zero,
              ),
            ),
            const PopupMenuItem(
              value: 'share',
              child: ListTile(
                leading: Icon(Icons.share),
                title: Text('Share'),
                contentPadding: EdgeInsets.zero,
              ),
            ),
            const PopupMenuItem(
              value: 'print',
              child: ListTile(
                leading: Icon(Icons.print),
                title: Text('Print'),
                contentPadding: EdgeInsets.zero,
              ),
            ),
            const PopupMenuDivider(),
            const PopupMenuItem(
              value: 'mark_sent',
              child: ListTile(
                leading: Icon(Icons.send),
                title: Text('Mark as Sent'),
                contentPadding: EdgeInsets.zero,
              ),
            ),
            const PopupMenuItem(
              value: 'mark_accepted',
              child: ListTile(
                leading: Icon(Icons.check_circle),
                title: Text('Mark as Accepted'),
                contentPadding: EdgeInsets.zero,
              ),
            ),
            const PopupMenuItem(
              value: 'mark_paid',
              child: ListTile(
                leading: Icon(Icons.payment),
                title: Text('Mark as Paid'),
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ],
        ),
        onTap: () => ref.read(pdfControllerProvider.notifier).previewPdf(pdfDocument),
      ),
    );
  }

  Color _getStatusColor(PdfStatus status, ColorScheme colorScheme) {
    switch (status) {
      case PdfStatus.draft:
        return Colors.grey;
      case PdfStatus.sent:
        return Colors.blue;
      case PdfStatus.accepted:
        return Colors.green;
      case PdfStatus.rejected:
        return Colors.red;
      case PdfStatus.paid:
        return Colors.green;
      case PdfStatus.cancelled:
        return Colors.red;
    }
  }

  IconData _getDocumentIcon(PdfDocumentType type) {
    switch (type) {
      case PdfDocumentType.quote:
        return Icons.description;
      case PdfDocumentType.invoice:
        return Icons.receipt;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  void _handleMenuAction(
    BuildContext context,
    WidgetRef ref,
    PdfDocument pdfDocument,
    String action,
  ) {
    switch (action) {
      case 'preview':
        ref.read(pdfControllerProvider.notifier).previewPdf(pdfDocument);
        break;
      case 'share':
        ref.read(pdfControllerProvider.notifier).sharePdf(pdfDocument);
        break;
      case 'print':
        ref.read(pdfControllerProvider.notifier).printPdf(pdfDocument);
        break;
      case 'mark_sent':
        ref.read(pdfControllerProvider.notifier).updatePdfStatus(pdfDocument.id, PdfStatus.sent);
        break;
      case 'mark_accepted':
        ref.read(pdfControllerProvider.notifier).updatePdfStatus(pdfDocument.id, PdfStatus.accepted);
        break;
      case 'mark_paid':
        ref.read(pdfControllerProvider.notifier).updatePdfStatus(pdfDocument.id, PdfStatus.paid);
        break;
    }
  }
}
