import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/financial_data.dart';

part 'financial_repo.g.dart';

@riverpod
FinancialRepo financialRepo(FinancialRepoRef ref) {
  return FinancialRepo(FirebaseFirestore.instance);
}

class FinancialRepo {
  final FirebaseFirestore _firestore;

  FinancialRepo(this._firestore);

  CollectionReference<Map<String, dynamic>> get _financialDataCollection =>
      _firestore.collection('financialData');

  CollectionReference<Map<String, dynamic>> get _financialSettingsCollection =>
      _firestore.collection('financialSettings');

  // Financial Data CRUD Operations
  Future<FinancialData> createFinancialData(FinancialData financialData) async {
    try {
      final docRef = await _financialDataCollection.add(financialData.toJson());
      return financialData.copyWith(id: docRef.id);
    } catch (e) {
      print('Failed to create financial data: $e');
      rethrow;
    }
  }

  Future<FinancialData?> getFinancialData(String enquiryId) async {
    try {
      final querySnapshot = await _financialDataCollection
          .where('enquiryId', isEqualTo: enquiryId)
          .limit(1)
          .get();

      if (querySnapshot.docs.isEmpty) {
        return null;
      }

      final doc = querySnapshot.docs.first;
      return FinancialData.fromJson(doc.data()..['id'] = doc.id);
    } catch (e) {
      print('Failed to get financial data: $e');
      rethrow;
    }
  }

  Future<FinancialData> updateFinancialData(FinancialData financialData) async {
    try {
      await _financialDataCollection.doc(financialData.id).update(financialData.toJson());
      return financialData;
    } catch (e) {
      print('Failed to update financial data: $e');
      rethrow;
    }
  }

  Future<void> deleteFinancialData(String financialDataId) async {
    try {
      await _financialDataCollection.doc(financialDataId).delete();
    } catch (e) {
      print('Failed to delete financial data: $e');
      rethrow;
    }
  }

  // Financial Settings
  Future<FinancialSettings> getFinancialSettings() async {
    try {
      final doc = await _financialSettingsCollection.doc('default').get();
      
      if (!doc.exists) {
        // Create default settings if they don't exist
        final defaultSettings = FinancialSettings.defaultSettings;
        await _financialSettingsCollection.doc('default').set(defaultSettings.toJson());
        return defaultSettings;
      }

      return FinancialSettings.fromJson(doc.data()!);
    } catch (e) {
      print('Failed to get financial settings: $e');
      return FinancialSettings.defaultSettings;
    }
  }

  Future<FinancialSettings> updateFinancialSettings(FinancialSettings settings) async {
    try {
      await _financialSettingsCollection.doc(settings.id).set(settings.toJson());
      return settings;
    } catch (e) {
      print('Failed to update financial settings: $e');
      rethrow;
    }
  }

  // Financial Summary
  Future<FinancialSummary> getFinancialSummary({
    required DateTime startDate,
    required DateTime endDate,
    String? userId,
  }) async {
    try {
      Query<Map<String, dynamic>> query = _financialDataCollection
          .where('createdAt', isGreaterThanOrEqualTo: startDate)
          .where('createdAt', isLessThanOrEqualTo: endDate);

      if (userId != null) {
        query = query.where('createdBy', isEqualTo: userId);
      }

      final querySnapshot = await query.get();

      double totalSubtotal = 0.0;
      double totalDiscount = 0.0;
      double totalGst = 0.0;
      double totalAmount = 0.0;

      for (final doc in querySnapshot.docs) {
        final financialData = FinancialData.fromJson(doc.data());
        totalSubtotal += financialData.subtotal;
        totalDiscount += financialData.discountAmount;
        totalGst += financialData.gstAmount;
        totalAmount += financialData.totalAmount;
      }

      return FinancialSummary(
        totalSubtotal: totalSubtotal,
        totalDiscount: totalDiscount,
        totalGst: totalGst,
        totalAmount: totalAmount,
        enquiryCount: querySnapshot.docs.length,
        currency: 'AUD', // TODO: Get from settings
        periodStart: startDate,
        periodEnd: endDate,
      );
    } catch (e) {
      print('Failed to get financial summary: $e');
      rethrow;
    }
  }

  // Streams for real-time updates
  Stream<FinancialData?> getFinancialDataStream(String enquiryId) {
    return _financialDataCollection
        .where('enquiryId', isEqualTo: enquiryId)
        .limit(1)
        .snapshots()
        .map((snapshot) {
      if (snapshot.docs.isEmpty) {
        return null;
      }
      final doc = snapshot.docs.first;
      return FinancialData.fromJson(doc.data()..['id'] = doc.id);
    });
  }

  Stream<FinancialSettings> getFinancialSettingsStream() {
    return _financialSettingsCollection
        .doc('default')
        .snapshots()
        .map((snapshot) {
      if (!snapshot.exists) {
        return FinancialSettings.defaultSettings;
      }
      return FinancialSettings.fromJson(snapshot.data()!);
    });
  }

  // Calculate financial data from enquiry details
  FinancialData calculateFinancialData({
    required String enquiryId,
    required double subtotal,
    required double discountPercentage,
    required double gstPercentage,
    required String currency,
    String? notes,
    String? createdBy,
  }) {
    final discountAmount = subtotal * (discountPercentage / 100);
    final gstAmount = (subtotal - discountAmount) * (gstPercentage / 100);
    final totalAmount = (subtotal - discountAmount) + gstAmount;

    return FinancialData(
      id: '', // Will be set when saved
      enquiryId: enquiryId,
      subtotal: subtotal,
      discountAmount: discountAmount,
      discountPercentage: discountPercentage,
      gstAmount: gstAmount,
      gstPercentage: gstPercentage,
      totalAmount: totalAmount,
      currency: currency,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      notes: notes,
      createdBy: createdBy,
      updatedBy: createdBy,
    );
  }
}
