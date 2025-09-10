import 'package:flutter_test/flutter_test.dart';
import 'package:wedecor_enquiries/features/dashboard/domain/dashboard_data.dart';

void main() {
  group('DashboardData', () {
    test('should create DashboardData with correct values', () {
      final kpis = const DashboardKpis(
        totalEnquiries: 100,
        pendingEnquiries: 20,
        completedEnquiries: 70,
        assignedEnquiries: 80,
        unassignedEnquiries: 20,
        completionRate: 70.0,
        averageResponseTime: 24.5,
      );

      final weeklyTrend = [
        DailyEnquiryCount(date: DateTime(2024, 1, 1), count: 5),
        DailyEnquiryCount(date: DateTime(2024, 1, 2), count: 8),
      ];

      final topEventTypes = [
        const EventTypeCount(eventType: 'Wedding', count: 30),
        const EventTypeCount(eventType: 'Corporate', count: 25),
      ];

      final dashboardData = DashboardData(
        kpis: kpis,
        weeklyTrend: weeklyTrend,
        topEventTypes: topEventTypes,
        lastUpdated: DateTime(2024, 1, 3),
      );

      expect(dashboardData.kpis.totalEnquiries, 100);
      expect(dashboardData.weeklyTrend.length, 2);
      expect(dashboardData.topEventTypes.length, 2);
    });

    test('should create with different values', () {
      const kpis = DashboardKpis(
        totalEnquiries: 50,
        pendingEnquiries: 10,
        completedEnquiries: 35,
        assignedEnquiries: 40,
        unassignedEnquiries: 10,
        completionRate: 70.0,
        averageResponseTime: 12.0,
      );

      final weeklyTrend = [
        DailyEnquiryCount(date: DateTime(2024, 1, 1), count: 3),
      ];

      final topEventTypes = [
        const EventTypeCount(eventType: 'Birthday', count: 15),
      ];

      final dashboardData = DashboardData(
        kpis: kpis,
        weeklyTrend: weeklyTrend,
        topEventTypes: topEventTypes,
        lastUpdated: DateTime(2024, 1, 2),
      );

      expect(dashboardData.kpis.totalEnquiries, 50);
      expect(dashboardData.weeklyTrend.length, 1);
      expect(dashboardData.topEventTypes.length, 1);
    });
  });

  group('DashboardKpis', () {
    test('should create with default values', () {
      const kpis = DashboardKpis();

      expect(kpis.totalEnquiries, 0);
      expect(kpis.pendingEnquiries, 0);
      expect(kpis.completedEnquiries, 0);
      expect(kpis.assignedEnquiries, 0);
      expect(kpis.unassignedEnquiries, 0);
      expect(kpis.completionRate, 0.0);
      expect(kpis.averageResponseTime, 0.0);
    });
  });

  group('DailyEnquiryCount', () {
    test('should create with correct values', () {
      final count = DailyEnquiryCount(
        date: DateTime(2024, 1, 1),
        count: 5,
      );

      expect(count.date, DateTime(2024, 1, 1));
      expect(count.count, 5);
    });
  });

  group('EventTypeCount', () {
    test('should create with correct values', () {
      const eventType = EventTypeCount(
        eventType: 'Wedding',
        count: 25,
      );

      expect(eventType.eventType, 'Wedding');
      expect(eventType.count, 25);
    });
  });
}
