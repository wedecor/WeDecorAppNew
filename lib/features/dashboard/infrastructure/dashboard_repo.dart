import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/dashboard_data.dart';

part 'dashboard_repo.g.dart';

@riverpod
class DashboardRepo extends _$DashboardRepo {
  @override
  Future<DashboardData> build() async {
    return await _fetchDashboardData();
  }

  Future<DashboardData> _fetchDashboardData() async {
    try {
      print('DashboardRepo: Fetching dashboard data...');
      
      final now = DateTime.now();
      final sevenDaysAgo = now.subtract(const Duration(days: 7));
      
      // Fetch enquiries for the last 7 days
      final enquiriesQuery = await FirebaseFirestore.instance
          .collection('enquiries')
          .where('createdAt', isGreaterThanOrEqualTo: sevenDaysAgo)
          .get();

      final enquiries = enquiriesQuery.docs;
      
      // Calculate KPIs
      final totalEnquiries = enquiries.length;
      final pendingEnquiries = enquiries.where((doc) => 
          doc.data()['status'] == 'pending').length;
      final completedEnquiries = enquiries.where((doc) => 
          doc.data()['status'] == 'completed').length;
      final assignedEnquiries = enquiries.where((doc) => 
          doc.data()['assignedTo'] != null && doc.data()['assignedTo'] != '').length;
      final unassignedEnquiries = totalEnquiries - assignedEnquiries;
      
      final completionRate = totalEnquiries > 0 ? 
          (completedEnquiries / totalEnquiries) * 100 : 0.0;
      
      // Calculate average response time (simplified - using createdAt as proxy)
      double averageResponseTime = 0.0;
      if (completedEnquiries > 0) {
        final completedDocs = enquiries.where((doc) => 
            doc.data()['status'] == 'completed');
        final totalResponseTime = completedDocs.fold<int>(0, (sum, doc) {
          final createdAt = (doc.data()['createdAt'] as Timestamp).toDate();
          final completedAt = (doc.data()['updatedAt'] as Timestamp).toDate();
          return sum + completedAt.difference(createdAt).inHours;
        });
        averageResponseTime = totalResponseTime / completedEnquiries;
      }

      // Generate weekly trend data
      final weeklyTrend = <DailyEnquiryCount>[];
      for (int i = 6; i >= 0; i--) {
        final date = now.subtract(Duration(days: i));
        final dayStart = DateTime(date.year, date.month, date.day);
        final dayEnd = dayStart.add(const Duration(days: 1));
        
        final dayEnquiries = enquiries.where((doc) {
          final createdAt = (doc.data()['createdAt'] as Timestamp).toDate();
          return createdAt.isAfter(dayStart) && createdAt.isBefore(dayEnd);
        }).length;
        
        weeklyTrend.add(DailyEnquiryCount(
          date: dayStart,
          count: dayEnquiries,
        ));
      }

      // Calculate top event types
      final eventTypeCounts = <String, int>{};
      for (final doc in enquiries) {
        final eventType = doc.data()['eventType'] as String? ?? 'Unknown';
        eventTypeCounts[eventType] = (eventTypeCounts[eventType] ?? 0) + 1;
      }
      
      final topEventTypes = eventTypeCounts.entries
          .map((entry) => EventTypeCount(
                eventType: entry.key,
                count: entry.value,
              ))
          .toList()
        ..sort((a, b) => b.count.compareTo(a.count));

      final kpis = DashboardKpis(
        totalEnquiries: totalEnquiries,
        pendingEnquiries: pendingEnquiries,
        completedEnquiries: completedEnquiries,
        assignedEnquiries: assignedEnquiries,
        unassignedEnquiries: unassignedEnquiries,
        completionRate: completionRate,
        averageResponseTime: averageResponseTime,
      );

      final dashboardData = DashboardData(
        kpis: kpis,
        weeklyTrend: weeklyTrend,
        topEventTypes: topEventTypes.take(5).toList(),
        lastUpdated: now,
      );

      print('DashboardRepo: Dashboard data fetched successfully');
      return dashboardData;
    } catch (e) {
      print('DashboardRepo: Error fetching dashboard data: $e');
      rethrow;
    }
  }

  Future<DashboardData> refreshDashboardData() async {
    print('DashboardRepo: Refreshing dashboard data...');
    final data = await _fetchDashboardData();
    state = AsyncValue.data(data);
    return data;
  }

  Future<List<DailyEnquiryCount>> getEnquiryTrend({
    required int days,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      print('DashboardRepo: Fetching enquiry trend for $days days');
      
      final now = DateTime.now();
      final queryStart = startDate ?? now.subtract(Duration(days: days));
      final queryEnd = endDate ?? now;
      
      final enquiriesQuery = await FirebaseFirestore.instance
          .collection('enquiries')
          .where('createdAt', isGreaterThanOrEqualTo: queryStart)
          .where('createdAt', isLessThanOrEqualTo: queryEnd)
          .get();

      final enquiries = enquiriesQuery.docs;
      
      // Generate trend data
      final trend = <DailyEnquiryCount>[];
      final currentDate = queryStart;
      
      while (currentDate.isBefore(queryEnd)) {
        final dayStart = DateTime(currentDate.year, currentDate.month, currentDate.day);
        final dayEnd = dayStart.add(const Duration(days: 1));
        
        final dayEnquiries = enquiries.where((doc) {
          final createdAt = (doc.data()['createdAt'] as Timestamp).toDate();
          return createdAt.isAfter(dayStart) && createdAt.isBefore(dayEnd);
        }).length;
        
        trend.add(DailyEnquiryCount(
          date: dayStart,
          count: dayEnquiries,
        ));
        
        currentDate.add(const Duration(days: 1));
      }

      print('DashboardRepo: Enquiry trend fetched successfully');
      return trend;
    } catch (e) {
      print('DashboardRepo: Error fetching enquiry trend: $e');
      rethrow;
    }
  }
}
