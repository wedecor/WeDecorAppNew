import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/dropdown_option.dart';

part 'firestore_options_repo.g.dart';

@riverpod
FirestoreOptionsRepo firestoreOptionsRepo(FirestoreOptionsRepoRef ref) {
  return FirestoreOptionsRepo(FirebaseFirestore.instance);
}

class FirestoreOptionsRepo {
  final FirebaseFirestore _firestore;

  FirestoreOptionsRepo(this._firestore);

  CollectionReference<Map<String, dynamic>> get _dropdownsCollection =>
      _firestore.collection('dropdowns');

  // Get all dropdown groups
  Stream<List<DropdownGroup>> getAllDropdownGroups() {
    return _dropdownsCollection
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => DropdownGroup.fromJson(doc.data()..['id'] = doc.id))
            .toList());
  }

  // Get a specific dropdown group by ID
  Future<DropdownGroup?> getDropdownGroup(String groupId) async {
    try {
      final doc = await _dropdownsCollection.doc(groupId).get();
      if (!doc.exists) {
        return null;
      }
      return DropdownGroup.fromJson(doc.data()!..['id'] = doc.id);
    } catch (e) {
      print('Failed to get dropdown group: $e');
      return null;
    }
  }

  // Get dropdown group by type
  Future<DropdownGroup?> getDropdownGroupByType(DropdownGroupType type) async {
    return await getDropdownGroup(type.id);
  }

  // Create or update a dropdown group
  Future<void> saveDropdownGroup(DropdownGroup group) async {
    try {
      await _dropdownsCollection.doc(group.id).set(group.toJson());
    } catch (e) {
      print('Failed to save dropdown group: $e');
      rethrow;
    }
  }

  // Add a new option to a dropdown group
  Future<void> addOption(String groupId, DropdownOption option) async {
    try {
      final group = await getDropdownGroup(groupId);
      if (group == null) {
        throw Exception('Dropdown group not found');
      }

      final updatedItems = [...group.items, option];
      final updatedGroup = group.copyWith(items: updatedItems);
      
      await saveDropdownGroup(updatedGroup);
    } catch (e) {
      print('Failed to add option: $e');
      rethrow;
    }
  }

  // Update an existing option
  Future<void> updateOption(String groupId, DropdownOption option) async {
    try {
      final group = await getDropdownGroup(groupId);
      if (group == null) {
        throw Exception('Dropdown group not found');
      }

      final updatedItems = group.items.map((item) {
        return item.value == option.value ? option : item;
      }).toList();
      
      final updatedGroup = group.copyWith(items: updatedItems);
      await saveDropdownGroup(updatedGroup);
    } catch (e) {
      print('Failed to update option: $e');
      rethrow;
    }
  }

  // Delete an option
  Future<void> deleteOption(String groupId, String optionValue) async {
    try {
      final group = await getDropdownGroup(groupId);
      if (group == null) {
        throw Exception('Dropdown group not found');
      }

      final updatedItems = group.items.where((item) => item.value != optionValue).toList();
      final updatedGroup = group.copyWith(items: updatedItems);
      
      await saveDropdownGroup(updatedGroup);
    } catch (e) {
      print('Failed to delete option: $e');
      rethrow;
    }
  }

  // Reorder options
  Future<void> reorderOptions(String groupId, List<DropdownOption> reorderedOptions) async {
    try {
      final group = await getDropdownGroup(groupId);
      if (group == null) {
        throw Exception('Dropdown group not found');
      }

      // Update order values based on new position
      final updatedOptions = reorderedOptions.asMap().entries.map((entry) {
        final index = entry.key;
        final option = entry.value;
        return option.copyWith(order: index);
      }).toList();

      final updatedGroup = group.copyWith(items: updatedOptions);
      await saveDropdownGroup(updatedGroup);
    } catch (e) {
      print('Failed to reorder options: $e');
      rethrow;
    }
  }

  // Initialize default dropdown groups if they don't exist
  Future<void> initializeDefaultGroups() async {
    try {
      // Check if groups already exist
      final existingGroups = await getAllDropdownGroups().first;
      final existingGroupIds = existingGroups.map((g) => g.id).toSet();

      // Create default groups for each type
      for (final type in DropdownGroupType.values) {
        if (!existingGroupIds.contains(type.id)) {
          await _createDefaultGroup(type);
        }
      }
    } catch (e) {
      print('Failed to initialize default groups: $e');
    }
  }

  Future<void> _createDefaultGroup(DropdownGroupType type) async {
    final defaultOptions = _getDefaultOptionsForType(type);
    
    final group = DropdownGroup(
      id: type.id,
      name: type.id,
      displayName: type.displayName,
      items: defaultOptions,
      isActive: true,
      sortOrder: type.index,
    );

    await saveDropdownGroup(group);
  }

  List<DropdownOption> _getDefaultOptionsForType(DropdownGroupType type) {
    switch (type) {
      case DropdownGroupType.eventTypes:
        return [
          const DropdownOption(
            value: 'wedding',
            label: 'Wedding',
            order: 0,
            isActive: true,
          ),
          const DropdownOption(
            value: 'corporate',
            label: 'Corporate Event',
            order: 1,
            isActive: true,
          ),
          const DropdownOption(
            value: 'birthday',
            label: 'Birthday Party',
            order: 2,
            isActive: true,
          ),
          const DropdownOption(
            value: 'anniversary',
            label: 'Anniversary',
            order: 3,
            isActive: true,
          ),
          const DropdownOption(
            value: 'other',
            label: 'Other',
            order: 4,
            isActive: true,
          ),
        ];
      case DropdownGroupType.statuses:
        return [
          const DropdownOption(
            value: 'pending',
            label: 'Pending',
            order: 0,
            isActive: true,
            color: '#FF9800',
          ),
          const DropdownOption(
            value: 'in_progress',
            label: 'In Progress',
            order: 1,
            isActive: true,
            color: '#2196F3',
          ),
          const DropdownOption(
            value: 'completed',
            label: 'Completed',
            order: 2,
            isActive: true,
            color: '#4CAF50',
          ),
          const DropdownOption(
            value: 'cancelled',
            label: 'Cancelled',
            order: 3,
            isActive: true,
            color: '#F44336',
          ),
        ];
      case DropdownGroupType.paymentStatuses:
        return [
          const DropdownOption(
            value: 'pending',
            label: 'Pending',
            order: 0,
            isActive: true,
          ),
          const DropdownOption(
            value: 'partial',
            label: 'Partial Payment',
            order: 1,
            isActive: true,
          ),
          const DropdownOption(
            value: 'paid',
            label: 'Paid',
            order: 2,
            isActive: true,
          ),
          const DropdownOption(
            value: 'overdue',
            label: 'Overdue',
            order: 3,
            isActive: true,
          ),
        ];
      case DropdownGroupType.sources:
        return [
          const DropdownOption(
            value: 'website',
            label: 'Website',
            order: 0,
            isActive: true,
          ),
          const DropdownOption(
            value: 'referral',
            label: 'Referral',
            order: 1,
            isActive: true,
          ),
          const DropdownOption(
            value: 'social_media',
            label: 'Social Media',
            order: 2,
            isActive: true,
          ),
          const DropdownOption(
            value: 'phone',
            label: 'Phone Call',
            order: 3,
            isActive: true,
          ),
          const DropdownOption(
            value: 'walk_in',
            label: 'Walk-in',
            order: 4,
            isActive: true,
          ),
        ];
      case DropdownGroupType.locations:
        return [
          const DropdownOption(
            value: 'mumbai',
            label: 'Mumbai',
            order: 0,
            isActive: true,
          ),
          const DropdownOption(
            value: 'delhi',
            label: 'Delhi',
            order: 1,
            isActive: true,
          ),
          const DropdownOption(
            value: 'bangalore',
            label: 'Bangalore',
            order: 2,
            isActive: true,
          ),
          const DropdownOption(
            value: 'hyderabad',
            label: 'Hyderabad',
            order: 3,
            isActive: true,
          ),
        ];
    }
  }
}
