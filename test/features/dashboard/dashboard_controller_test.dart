import 'package:flutter_test/flutter_test.dart';
import 'package:wedecor_enquiries/features/dashboard/domain/dashboard_data.dart';

void main() {
  group('DashboardData', () {
    test('should create basic dashboard data', () {
      const kpis = DashboardKpis(
        totalEnquiries: 10,
        pendingEnquiries: 5,
        completedEnquiries: 3,
        assignedEnquiries: 8,
        unassignedEnquiries: 2,
        completionRate: 30.0,
        averageResponseTime: 12.0,
      );

      final weeklyTrend = [
        DailyEnquiryCount(date: DateTime(2024, 1, 1), count: 2),
        DailyEnquiryCount(date: DateTime(2024, 1, 2), count: 3),
      ];

      final topEventTypes = [
        const EventTypeCount(eventType: 'Wedding', count: 5),
        const EventTypeCount(eventType: 'Corporate', count: 3),
      ];

      final dashboardData = DashboardData(
        kpis: kpis,
        weeklyTrend: weeklyTrend,
        topEventTypes: topEventTypes,
        lastUpdated: DateTime(2024, 1, 3),
      );

      expect(dashboardData.kpis.totalEnquiries, 10);
      expect(dashboardData.weeklyTrend.length, 2);
      expect(dashboardData.topEventTypes.length, 2);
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
