import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/enquiry.dart';
import '../../application/enquiry_controller.dart';
import '../../../options/presentation/widgets/dynamic_dropdown.dart';
import '../../../finance/presentation/widgets/financial_form.dart';
import '../../../auth/application/auth_controller.dart';
import '../../../auth/domain/user.dart';

class EnquiryForm extends ConsumerStatefulWidget {
  final Enquiry? enquiry;
  final VoidCallback? onSuccess;

  const EnquiryForm({
    super.key,
    this.enquiry,
    this.onSuccess,
  });

  @override
  ConsumerState<EnquiryForm> createState() => _EnquiryFormState();
}

class _EnquiryFormState extends ConsumerState<EnquiryForm> {
  final _formKey = GlobalKey<FormState>();
  final _customerNameController = TextEditingController();
  final _customerEmailController = TextEditingController();
  final _customerPhoneController = TextEditingController();
  final _eventLocationController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _estimatedBudgetController = TextEditingController();

  String _eventType = 'wedding';
  String _status = 'pending';
  DateTime _eventDate = DateTime.now().add(const Duration(days: 30));

  @override
  void initState() {
    super.initState();
    if (widget.enquiry != null) {
      _populateForm(widget.enquiry!);
    }
  }

  void _populateForm(Enquiry enquiry) {
    _customerNameController.text = enquiry.customerName;
    _customerEmailController.text = enquiry.customerEmail;
    _customerPhoneController.text = enquiry.customerPhone;
    _eventLocationController.text = enquiry.eventLocation;
    _descriptionController.text = enquiry.description ?? '';
    _estimatedBudgetController.text = enquiry.estimatedBudget.toString();
    _eventType = enquiry.eventType;
    _status = enquiry.status;
    _eventDate = enquiry.eventDate;
  }

  @override
  void dispose() {
    _customerNameController.dispose();
    _customerEmailController.dispose();
    _customerPhoneController.dispose();
    _eventLocationController.dispose();
    _descriptionController.dispose();
    _estimatedBudgetController.dispose();
    super.dispose();
  }

  String? _validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  String? _validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }
    if (value.length < 10) {
      return 'Please enter a valid phone number';
    }
    return null;
  }

  String? _validateBudget(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Budget is optional
    }
    final budget = int.tryParse(value);
    if (budget == null || budget < 0) {
      return 'Please enter a valid budget amount';
    }
    return null;
  }

  void _handleSubmit() {
    print('Form submit button clicked!'); // Debug print
    if (_formKey.currentState?.validate() ?? false) {
      print('Form validation passed, creating enquiry...'); // Debug print
      final enquiry = Enquiry(
        id: widget.enquiry?.id ?? '',
        customerName: _customerNameController.text.trim(),
        customerEmail: _customerEmailController.text.trim(),
        customerPhone: _customerPhoneController.text.trim(),
        eventType: _eventType,
        status: _status,
        eventDate: _eventDate,
        eventLocation: _eventLocationController.text.trim(),
        description: _descriptionController.text.trim().isEmpty 
            ? null 
            : _descriptionController.text.trim(),
        estimatedBudget: int.tryParse(_estimatedBudgetController.text) ?? 0,
        createdAt: widget.enquiry?.createdAt ?? DateTime.now(),
        updatedAt: DateTime.now(),
        createdBy: widget.enquiry?.createdBy ?? '',
        createdByName: widget.enquiry?.createdByName ?? '',
        assignedTo: widget.enquiry?.assignedTo,
        assignedToName: widget.enquiry?.assignedToName,
      );

      if (widget.enquiry != null) {
        ref.read(enquiryControllerProvider.notifier).updateEnquiry(enquiry);
      } else {
        ref.read(enquiryControllerProvider.notifier).createEnquiry(enquiry);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final enquiryState = ref.watch(enquiryControllerProvider);
    final theme = Theme.of(context);

    ref.listen<EnquiryState>(enquiryControllerProvider, (previous, next) {
      next.whenOrNull(
        success: () {
          widget.onSuccess?.call();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(widget.enquiry != null 
                  ? 'Enquiry updated successfully' 
                  : 'Enquiry created successfully'),
              backgroundColor: theme.colorScheme.primary,
            ),
          );
        },
        failure: (failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(failure.message),
              backgroundColor: theme.colorScheme.error,
            ),
          );
        },
      );
    });

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Customer Information
          Text(
            'Customer Information',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          
          TextFormField(
            controller: _customerNameController,
            decoration: const InputDecoration(
              labelText: 'Customer Name *',
              border: OutlineInputBorder(),
            ),
            validator: (value) => _validateRequired(value, 'Customer name'),
          ),
          const SizedBox(height: 16),
          
          TextFormField(
            controller: _customerEmailController,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              labelText: 'Email *',
              border: OutlineInputBorder(),
            ),
            validator: _validateEmail,
          ),
          const SizedBox(height: 16),
          
          TextFormField(
            controller: _customerPhoneController,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
              labelText: 'Phone *',
              border: OutlineInputBorder(),
            ),
            validator: _validatePhone,
          ),
          const SizedBox(height: 24),
          
          // Event Information
          Text(
            'Event Information',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          
          EventTypeDropdown(
            value: _eventType,
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  _eventType = value;
                });
              }
            },
            validator: (value) => _validateRequired(value, 'Event type'),
          ),
          const SizedBox(height: 16),
          
          InkWell(
            onTap: () async {
              final date = await showDatePicker(
                context: context,
                initialDate: _eventDate,
                firstDate: DateTime.now(),
                lastDate: DateTime.now().add(const Duration(days: 365)),
              );
              if (date != null) {
                setState(() {
                  _eventDate = date;
                });
              }
            },
            child: InputDecorator(
              decoration: const InputDecoration(
                labelText: 'Event Date *',
                border: OutlineInputBorder(),
              ),
              child: Text(
                '${_eventDate.day}/${_eventDate.month}/${_eventDate.year}',
                style: theme.textTheme.bodyLarge,
              ),
            ),
          ),
          const SizedBox(height: 16),
          
          TextFormField(
            controller: _eventLocationController,
            decoration: const InputDecoration(
              labelText: 'Event Location *',
              border: OutlineInputBorder(),
            ),
            validator: (value) => _validateRequired(value, 'Event location'),
          ),
          const SizedBox(height: 16),
          
          TextFormField(
            controller: _descriptionController,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Description',
              hintText: 'Additional details about the event...',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          
          TextFormField(
            controller: _estimatedBudgetController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Estimated Budget',
              hintText: 'Enter amount in rupees',
              border: OutlineInputBorder(),
            ),
            validator: _validateBudget,
          ),
          const SizedBox(height: 24),
          
          // Financial section (Admin only)
          Consumer(
            builder: (context, ref, child) {
              final authState = ref.watch(authControllerProvider);
              final isAdmin = authState?.role == UserRole.admin;
              
              if (!isAdmin) return const SizedBox.shrink();
              
              return Column(
                children: [
                  const Divider(),
                  const SizedBox(height: 16),
                  FinancialForm(
                    enquiryId: widget.enquiry?.id ?? '',
                    onSaved: () {
                      // Handle financial data saved
                    },
                  ),
                  const SizedBox(height: 16),
                ],
              );
            },
          ),
          
          // Submit Button
          FilledButton(
            onPressed: enquiryState.isSubmitting ? null : _handleSubmit,
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: enquiryState.isSubmitting
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(
                    widget.enquiry != null ? 'Update Enquiry' : 'Create Enquiry',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
          ),
        ],
      ),
    );
  }
}
