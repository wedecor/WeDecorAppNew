import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../application/options_controller.dart';
import '../../domain/dropdown_option.dart';

class AddOptionDialog extends ConsumerStatefulWidget {
  final DropdownGroup group;
  final DropdownOption? existingOption;
  final VoidCallback? onOptionAdded;

  const AddOptionDialog({
    super.key,
    required this.group,
    this.existingOption,
    this.onOptionAdded,
  });

  @override
  ConsumerState<AddOptionDialog> createState() => _AddOptionDialogState();
}

class _AddOptionDialogState extends ConsumerState<AddOptionDialog> {
  final _formKey = GlobalKey<FormState>();
  final _valueController = TextEditingController();
  final _labelController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _colorController = TextEditingController();
  bool _isActive = true;

  @override
  void initState() {
    super.initState();
    if (widget.existingOption != null) {
      final option = widget.existingOption!;
      _valueController.text = option.value;
      _labelController.text = option.label;
      _descriptionController.text = option.description ?? '';
      _colorController.text = option.color ?? '';
      _isActive = option.isActive;
    }
  }

  @override
  void dispose() {
    _valueController.dispose();
    _labelController.dispose();
    _descriptionController.dispose();
    _colorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isEditing = widget.existingOption != null;

    return AlertDialog(
      title: Text(isEditing ? 'Edit Option' : 'Add Option'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _valueController,
                decoration: const InputDecoration(
                  labelText: 'Value *',
                  hintText: 'e.g., wedding, pending, mumbai',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Value is required';
                  }
                  if (value.contains(' ')) {
                    return 'Value cannot contain spaces';
                  }
                  return null;
                },
                enabled: !isEditing, // Don't allow editing value when updating
              ),
              const SizedBox(height: 16),
              
              TextFormField(
                controller: _labelController,
                decoration: const InputDecoration(
                  labelText: 'Label *',
                  hintText: 'e.g., Wedding, Pending, Mumbai',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Label is required';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  hintText: 'Optional description',
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
              ),
              const SizedBox(height: 16),
              
              TextFormField(
                controller: _colorController,
                decoration: const InputDecoration(
                  labelText: 'Color',
                  hintText: '#FF9800 or red',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              
              SwitchListTile(
                title: const Text('Active'),
                subtitle: const Text('Show this option in dropdowns'),
                value: _isActive,
                onChanged: (value) {
                  setState(() {
                    _isActive = value;
                  });
                },
                contentPadding: EdgeInsets.zero,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _handleSubmit,
          child: Text(isEditing ? 'Update' : 'Add'),
        ),
      ],
    );
  }

  void _handleSubmit() {
    if (_formKey.currentState?.validate() ?? false) {
      final option = DropdownOption(
        value: _valueController.text.trim(),
        label: _labelController.text.trim(),
        order: widget.existingOption?.order ?? widget.group.activeItems.length,
        isActive: _isActive,
        description: _descriptionController.text.trim().isEmpty 
            ? null 
            : _descriptionController.text.trim(),
        color: _colorController.text.trim().isEmpty 
            ? null 
            : _colorController.text.trim(),
      );

      if (widget.existingOption != null) {
        ref.read(optionsControllerProvider.notifier).updateOption(
          widget.group.id,
          option,
        );
      } else {
        ref.read(optionsControllerProvider.notifier).addOption(
          widget.group.id,
          option,
        );
      }

      // Listen for success/error
      ref.listen<OptionsState>(optionsControllerProvider, (previous, next) {
        next.whenOrNull(
          success: () {
            widget.onOptionAdded?.call();
            Navigator.of(context).pop();
          },
          failure: (message) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(message),
                backgroundColor: Colors.red,
              ),
            );
          },
        );
      });
    }
  }
}
