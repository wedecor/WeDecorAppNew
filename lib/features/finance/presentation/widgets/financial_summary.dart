import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/financial_data.dart';
import '../../application/financial_controller.dart';
import 'estimate_badge.dart';

class FinancialSummaryWidget extends ConsumerWidget {
  final String enquiryId;
  final bool showFullDetails;

  const FinancialSummaryWidget({
    super.key,
    required this.enquiryId,
    this.showFullDetails = true,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final financialDataAsync = ref.watch(financialDataByEnquiryIdProvider(enquiryId));

    return financialDataAsync.when(
      data: (financialData) {
        if (financialData == null) {
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colorScheme.surfaceVariant,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              'No financial data available',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          );
        }

        if (showFullDetails) {
          return _buildFullSummary(context, theme, colorScheme, financialData);
        } else {
          return _buildEstimateOnly(context, theme, colorScheme, financialData);
        }
      },
      loading: () => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colorScheme.surfaceVariant,
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Center(
          child: CircularProgressIndicator(),
        ),
      ),
      error: (error, stack) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colorScheme.errorContainer,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          'Error loading financial data: $error',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colorScheme.onErrorContainer,
          ),
        ),
      ),
    );
  }

  Widget _buildFullSummary(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
    FinancialData financialData,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: colorScheme.outline.withOpacity(0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.account_balance_wallet,
                color: colorScheme.primary,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Financial Summary',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: colorScheme.onPrimaryContainer,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildSummaryRow(
            context,
            theme,
            colorScheme,
            'Subtotal',
            financialData.formattedSubtotal,
            Icons.receipt,
          ),
          const SizedBox(height: 8),
          _buildSummaryRow(
            context,
            theme,
            colorScheme,
            'Discount (${financialData.formattedDiscountPercentage})',
            '-${financialData.formattedDiscount}',
            Icons.discount,
            isDiscount: true,
          ),
          const SizedBox(height: 8),
          _buildSummaryRow(
            context,
            theme,
            colorScheme,
            'GST (${financialData.formattedGstPercentage})',
            financialData.formattedGst,
            Icons.percent,
          ),
          const Divider(color: Colors.white24),
          const SizedBox(height: 8),
          _buildSummaryRow(
            context,
            theme,
            colorScheme,
            'Total',
            financialData.formattedTotal,
            Icons.calculate,
            isTotal: true,
          ),
          if (financialData.notes != null && financialData.notes!.isNotEmpty) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: colorScheme.surface.withOpacity(0.3),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Notes:',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onPrimaryContainer,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    financialData.notes!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onPrimaryContainer,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildEstimateOnly(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
    FinancialData financialData,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colorScheme.surfaceVariant,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: colorScheme.outline.withOpacity(0.2),
        ),
      ),
      child: Row(
        children: [
                    Icon(
                      Icons.assessment,
                      color: colorScheme.primary,
                      size: 20,
                    ),
          const SizedBox(width: 8),
          Text(
            'Estimate: ',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          EstimateBadgeWidget(amount: financialData.totalAmount),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
    String label,
    String value,
    IconData icon, {
    bool isDiscount = false,
    bool isTotal = false,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          size: 16,
          color: isTotal
              ? colorScheme.primary
              : colorScheme.onPrimaryContainer.withOpacity(0.7),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: isTotal
                  ? colorScheme.onPrimaryContainer
                  : colorScheme.onPrimaryContainer.withOpacity(0.8),
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
        Text(
          value,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: isTotal
                ? colorScheme.primary
                : isDiscount
                    ? Colors.red.shade300
                    : colorScheme.onPrimaryContainer,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}
