import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/financial_data.dart';
import '../../application/financial_controller.dart';
import '../../../auth/application/auth_controller.dart';

class FinancialForm extends ConsumerStatefulWidget {
  final String enquiryId;
  final FinancialData? initialData;
  final VoidCallback? onSaved;

  const FinancialForm({
    super.key,
    required this.enquiryId,
    this.initialData,
    this.onSaved,
  });

  @override
  ConsumerState<FinancialForm> createState() => _FinancialFormState();
}

class _FinancialFormState extends ConsumerState<FinancialForm> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _subtotalController;
  late TextEditingController _discountPercentageController;
  late TextEditingController _gstPercentageController;
  late TextEditingController _notesController;

  @override
  void initState() {
    super.initState();
    _initializeControllers();
  }

  void _initializeControllers() {
    _subtotalController = TextEditingController(
      text: widget.initialData?.subtotal.toString() ?? '',
    );
    _discountPercentageController = TextEditingController(
      text: widget.initialData?.discountPercentage.toString() ?? '0',
    );
    _gstPercentageController = TextEditingController(
      text: widget.initialData?.gstPercentage.toString() ?? '10',
    );
    _notesController = TextEditingController(
      text: widget.initialData?.notes ?? '',
    );
  }

  @override
  void dispose() {
    _subtotalController.dispose();
    _discountPercentageController.dispose();
    _gstPercentageController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final financialState = ref.watch(financialControllerProvider);

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Financial Details',
            style: theme.textTheme.headlineSmall?.copyWith(
              color: colorScheme.primary,
            ),
          ),
          const SizedBox(height: 16),
          
          // Subtotal
          TextFormField(
            controller: _subtotalController,
            decoration: const InputDecoration(
              labelText: 'Subtotal',
              prefixText: '\$ ',
              hintText: '0.00',
            ),
            keyboardType: TextInputType.number,
            validator: (value) => _validateAmount(value, 'Subtotal'),
            onChanged: (_) => _updateCalculations(),
          ),
          const SizedBox(height: 16),

          // Discount
          Row(
            children: [
              Expanded(
                flex: 2,
                child: TextFormField(
                  controller: _discountPercentageController,
                  decoration: const InputDecoration(
                    labelText: 'Discount %',
                    hintText: '0',
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) => _validatePercentage(value, 'Discount'),
                  onChanged: (_) => _updateCalculations(),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                flex: 3,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceVariant,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'Amount: \$${_calculateDiscountAmount().toStringAsFixed(2)}',
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // GST
          Row(
            children: [
              Expanded(
                flex: 2,
                child: TextFormField(
                  controller: _gstPercentageController,
                  decoration: const InputDecoration(
                    labelText: 'GST %',
                    hintText: '10',
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) => _validatePercentage(value, 'GST'),
                  onChanged: (_) => _updateCalculations(),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                flex: 3,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceVariant,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'Amount: \$${_calculateGstAmount().toStringAsFixed(2)}',
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Notes
          TextFormField(
            controller: _notesController,
            decoration: const InputDecoration(
              labelText: 'Notes (Optional)',
              hintText: 'Additional financial notes...',
            ),
            maxLines: 3,
          ),
          const SizedBox(height: 24),

          // Total Summary
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Total Summary',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: colorScheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: 8),
                _buildSummaryRow('Subtotal', _getSubtotal()),
                _buildSummaryRow('Discount', -_calculateDiscountAmount()),
                _buildSummaryRow('GST', _calculateGstAmount()),
                const Divider(),
                _buildSummaryRow(
                  'Total',
                  _calculateTotal(),
                  isTotal: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Save Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: financialState.isLoading ? null : _saveFinancialData,
              child: financialState.isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Save Financial Data'),
            ),
          ),

          // Error Message
          if (financialState.isFailure)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                financialState.errorMessage ?? 'An error occurred',
                style: TextStyle(color: colorScheme.error),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, double amount, {bool isTotal = false}) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: isTotal
                ? theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onPrimaryContainer,
                  )
                : theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onPrimaryContainer,
                  ),
          ),
          Text(
            '\$${amount.toStringAsFixed(2)}',
            style: isTotal
                ? theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onPrimaryContainer,
                  )
                : theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onPrimaryContainer,
                  ),
          ),
        ],
      ),
    );
  }

  double _getSubtotal() {
    return double.tryParse(_subtotalController.text) ?? 0.0;
  }

  double _calculateDiscountAmount() {
    final subtotal = _getSubtotal();
    final discountPercentage = double.tryParse(_discountPercentageController.text) ?? 0.0;
    return subtotal * (discountPercentage / 100);
  }

  double _calculateGstAmount() {
    final subtotal = _getSubtotal();
    final discountAmount = _calculateDiscountAmount();
    final gstPercentage = double.tryParse(_gstPercentageController.text) ?? 0.0;
    return (subtotal - discountAmount) * (gstPercentage / 100);
  }

  double _calculateTotal() {
    final subtotal = _getSubtotal();
    final discountAmount = _calculateDiscountAmount();
    final gstAmount = _calculateGstAmount();
    return subtotal - discountAmount + gstAmount;
  }

  void _updateCalculations() {
    setState(() {});
  }

  String? _validateAmount(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    final amount = double.tryParse(value);
    if (amount == null || amount < 0) {
      return '$fieldName must be a valid positive number';
    }
    return null;
  }

  String? _validatePercentage(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    final percentage = double.tryParse(value);
    if (percentage == null || percentage < 0 || percentage > 100) {
      return '$fieldName must be between 0 and 100';
    }
    return null;
  }

  Future<void> _saveFinancialData() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final subtotal = _getSubtotal();
    final discountPercentage = double.parse(_discountPercentageController.text);
    final gstPercentage = double.parse(_gstPercentageController.text);
    final notes = _notesController.text.trim();

    if (widget.initialData == null) {
      await ref.read(financialControllerProvider.notifier).createFinancialData(
        enquiryId: widget.enquiryId,
        subtotal: subtotal,
        discountPercentage: discountPercentage,
        gstPercentage: gstPercentage,
        currency: 'AUD',
        notes: notes.isEmpty ? null : notes,
      );
    } else {
      await ref.read(financialControllerProvider.notifier).updateFinancialData(
        financialDataId: widget.initialData!.id,
        subtotal: subtotal,
        discountPercentage: discountPercentage,
        gstPercentage: gstPercentage,
        currency: 'AUD',
        notes: notes.isEmpty ? null : notes,
      );
    }

    if (mounted) {
      final financialState = ref.read(financialControllerProvider);
      if (financialState.isSuccess) {
        widget.onSaved?.call();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Financial data saved successfully'),
          ),
        );
      }
    }
  }
}
