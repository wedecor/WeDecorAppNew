import 'package:flutter/material.dart';
import '../../domain/financial_data.dart';

class EstimateBadgeWidget extends StatelessWidget {
  final double amount;
  final String? label;

  const EstimateBadgeWidget({
    super.key,
    required this.amount,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final badge = EstimateBadge.fromAmount(amount);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: _getBadgeColor(colorScheme, badge.type),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            _getBadgeIcon(badge.type),
            size: 16,
            color: _getBadgeTextColor(colorScheme, badge.type),
          ),
          const SizedBox(width: 4),
          Text(
            label ?? badge.text,
            style: theme.textTheme.bodySmall?.copyWith(
              color: _getBadgeTextColor(colorScheme, badge.type),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Color _getBadgeColor(ColorScheme colorScheme, EstimateType type) {
    switch (type) {
      case EstimateType.low:
        return Colors.green.shade100;
      case EstimateType.medium:
        return Colors.orange.shade100;
      case EstimateType.high:
        return Colors.red.shade100;
    }
  }

  Color _getBadgeTextColor(ColorScheme colorScheme, EstimateType type) {
    switch (type) {
      case EstimateType.low:
        return Colors.green.shade800;
      case EstimateType.medium:
        return Colors.orange.shade800;
      case EstimateType.high:
        return Colors.red.shade800;
    }
  }

  IconData _getBadgeIcon(EstimateType type) {
    switch (type) {
      case EstimateType.low:
        return Icons.trending_down;
      case EstimateType.medium:
        return Icons.trending_flat;
      case EstimateType.high:
        return Icons.trending_up;
    }
  }
}
