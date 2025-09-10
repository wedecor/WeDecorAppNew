import 'package:freezed_annotation/freezed_annotation.dart';

part 'dropdown_option.freezed.dart';
part 'dropdown_option.g.dart';

@freezed
class DropdownOption with _$DropdownOption {
  const factory DropdownOption({
    required String value,
    required String label,
    required int order,
    required bool isActive,
    String? description,
    String? color,
    Map<String, dynamic>? metadata,
  }) = _DropdownOption;

  factory DropdownOption.fromJson(Map<String, dynamic> json) => _$DropdownOptionFromJson(json);

  const DropdownOption._();

  bool get isVisible => isActive;
  
  String get displayLabel => label;
  
  String get displayValue => value;
}

@freezed
class DropdownGroup with _$DropdownGroup {
  const factory DropdownGroup({
    required String id,
    required String name,
    required String displayName,
    required List<DropdownOption> items,
    required bool isActive,
    String? description,
    int? sortOrder,
  }) = _DropdownGroup;

  factory DropdownGroup.fromJson(Map<String, dynamic> json) => _$DropdownGroupFromJson(json);

  const DropdownGroup._();

  List<DropdownOption> get activeItems => items
      .where((item) => item.isActive)
      .toList()
    ..sort((a, b) => a.order.compareTo(b.order));

  List<DropdownOption> get allItems => items
    ..sort((a, b) => a.order.compareTo(b.order));

  bool get hasActiveItems => activeItems.isNotEmpty;
  
  int get activeItemCount => activeItems.length;
  
  int get totalItemCount => items.length;
}

// Predefined dropdown group types
enum DropdownGroupType {
  eventTypes('eventTypes', 'Event Types'),
  statuses('statuses', 'Statuses'),
  paymentStatuses('paymentStatuses', 'Payment Statuses'),
  sources('sources', 'Lead Sources'),
  locations('locations', 'Locations');

  const DropdownGroupType(this.id, this.displayName);
  
  final String id;
  final String displayName;
  
  static DropdownGroupType? fromId(String id) {
    for (final type in values) {
      if (type.id == id) return type;
    }
    return null;
  }
}
