import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../application/options_controller.dart';
import '../../domain/dropdown_option.dart';

class DynamicDropdown extends ConsumerWidget {
  final DropdownGroupType groupType;
  final String? value;
  final ValueChanged<String?>? onChanged;
  final String? label;
  final String? hintText;
  final bool enabled;
  final String? Function(String?)? validator;

  const DynamicDropdown({
    super.key,
    required this.groupType,
    this.value,
    this.onChanged,
    this.label,
    this.hintText,
    this.enabled = true,
    this.validator,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // Get the appropriate provider based on group type
    final optionsAsync = _getOptionsProvider(ref);

    return optionsAsync.when(
      data: (options) {
        if (options.isEmpty) {
          return TextFormField(
            enabled: false,
            decoration: InputDecoration(
              labelText: label,
              hintText: 'No options available',
              border: const OutlineInputBorder(),
              suffixIcon: const Icon(Icons.warning),
            ),
            validator: validator,
          );
        }

        return DropdownButtonFormField<String>(
          value: value,
          onChanged: enabled ? onChanged : null,
          decoration: InputDecoration(
            labelText: label,
            hintText: hintText,
            border: const OutlineInputBorder(),
          ),
          validator: validator,
          items: options.map((option) {
            return DropdownMenuItem<String>(
              value: option.value,
              child: Row(
                children: [
                  if (option.color != null)
                    Container(
                      width: 12,
                      height: 12,
                      margin: const EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                        color: _parseColor(option.color!),
                        shape: BoxShape.circle,
                      ),
                    ),
                  Expanded(
                    child: Text(option.label),
                  ),
                ],
              ),
            );
          }).toList(),
        );
      },
      loading: () => TextFormField(
        enabled: false,
        decoration: InputDecoration(
          labelText: label,
          hintText: 'Loading options...',
          border: const OutlineInputBorder(),
          suffixIcon: const SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
        validator: validator,
      ),
      error: (error, stack) => TextFormField(
        enabled: false,
        decoration: InputDecoration(
          labelText: label,
          hintText: 'Error loading options',
          border: const OutlineInputBorder(),
          suffixIcon: const Icon(Icons.error),
        ),
        validator: validator,
      ),
    );
  }

  AsyncValue<List<DropdownOption>> _getOptionsProvider(WidgetRef ref) {
    switch (groupType) {
      case DropdownGroupType.eventTypes:
        return ref.watch(eventTypeOptionsProvider);
      case DropdownGroupType.statuses:
        return ref.watch(statusOptionsProvider);
      case DropdownGroupType.paymentStatuses:
        return ref.watch(paymentStatusOptionsProvider);
      case DropdownGroupType.sources:
        return ref.watch(sourceOptionsProvider);
      case DropdownGroupType.locations:
        return ref.watch(locationOptionsProvider);
    }
  }

  Color _parseColor(String colorString) {
    try {
      if (colorString.startsWith('#')) {
        return Color(int.parse(colorString.substring(1), radix: 16) + 0xFF000000);
      } else {
        // Handle named colors
        switch (colorString.toLowerCase()) {
          case 'red':
            return Colors.red;
          case 'green':
            return Colors.green;
          case 'blue':
            return Colors.blue;
          case 'orange':
            return Colors.orange;
          case 'yellow':
            return Colors.yellow;
          case 'purple':
            return Colors.purple;
          case 'pink':
            return Colors.pink;
          case 'grey':
          case 'gray':
            return Colors.grey;
          default:
            return Colors.grey;
        }
      }
    } catch (e) {
      return Colors.grey;
    }
  }
}

// Convenience widgets for specific dropdown types
class EventTypeDropdown extends StatelessWidget {
  final String? value;
  final ValueChanged<String?>? onChanged;
  final String? label;
  final String? hintText;
  final bool enabled;
  final String? Function(String?)? validator;

  const EventTypeDropdown({
    super.key,
    this.value,
    this.onChanged,
    this.label = 'Event Type',
    this.hintText,
    this.enabled = true,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return DynamicDropdown(
      groupType: DropdownGroupType.eventTypes,
      value: value,
      onChanged: onChanged,
      label: label,
      hintText: hintText,
      enabled: enabled,
      validator: validator,
    );
  }
}

class StatusDropdown extends StatelessWidget {
  final String? value;
  final ValueChanged<String?>? onChanged;
  final String? label;
  final String? hintText;
  final bool enabled;
  final String? Function(String?)? validator;

  const StatusDropdown({
    super.key,
    this.value,
    this.onChanged,
    this.label = 'Status',
    this.hintText,
    this.enabled = true,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return DynamicDropdown(
      groupType: DropdownGroupType.statuses,
      value: value,
      onChanged: onChanged,
      label: label,
      hintText: hintText,
      enabled: enabled,
      validator: validator,
    );
  }
}

class PaymentStatusDropdown extends StatelessWidget {
  final String? value;
  final ValueChanged<String?>? onChanged;
  final String? label;
  final String? hintText;
  final bool enabled;
  final String? Function(String?)? validator;

  const PaymentStatusDropdown({
    super.key,
    this.value,
    this.onChanged,
    this.label = 'Payment Status',
    this.hintText,
    this.enabled = true,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return DynamicDropdown(
      groupType: DropdownGroupType.paymentStatuses,
      value: value,
      onChanged: onChanged,
      label: label,
      hintText: hintText,
      enabled: enabled,
      validator: validator,
    );
  }
}

class SourceDropdown extends StatelessWidget {
  final String? value;
  final ValueChanged<String?>? onChanged;
  final String? label;
  final String? hintText;
  final bool enabled;
  final String? Function(String?)? validator;

  const SourceDropdown({
    super.key,
    this.value,
    this.onChanged,
    this.label = 'Lead Source',
    this.hintText,
    this.enabled = true,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return DynamicDropdown(
      groupType: DropdownGroupType.sources,
      value: value,
      onChanged: onChanged,
      label: label,
      hintText: hintText,
      enabled: enabled,
      validator: validator,
    );
  }
}

class LocationDropdown extends StatelessWidget {
  final String? value;
  final ValueChanged<String?>? onChanged;
  final String? label;
  final String? hintText;
  final bool enabled;
  final String? Function(String?)? validator;

  const LocationDropdown({
    super.key,
    this.value,
    this.onChanged,
    this.label = 'Location',
    this.hintText,
    this.enabled = true,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return DynamicDropdown(
      groupType: DropdownGroupType.locations,
      value: value,
      onChanged: onChanged,
      label: label,
      hintText: hintText,
      enabled: enabled,
      validator: validator,
    );
  }
}
