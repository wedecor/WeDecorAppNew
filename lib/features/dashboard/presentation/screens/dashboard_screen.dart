import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../application/dashboard_controller.dart';
import '../widgets/kpi_card.dart';
import '../widgets/trend_chart.dart';
import '../widgets/event_types_list.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    
    final dashboardAsync = ref.watch(dashboardControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            onPressed: () {
              ref.read(dashboardControllerProvider.notifier).refreshDashboard();
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: dashboardAsync.when(
        data: (dashboardData) => _buildDashboardContent(
          context,
          ref,
          dashboardData,
          theme,
          colorScheme,
        ),
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 64,
                color: colorScheme.error,
              ),
              const SizedBox(height: 16),
              Text(
                'Failed to load dashboard',
                style: theme.textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                error.toString(),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  ref.read(dashboardControllerProvider.notifier).refreshDashboard();
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDashboardContent(
    BuildContext context,
    WidgetRef ref,
    dynamic dashboardData,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    return RefreshIndicator(
      onRefresh: () async {
        await ref.read(dashboardControllerProvider.notifier).refreshDashboard();
      },
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // KPI Cards
            Text(
              'Overview',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.2,
              children: [
                KpiCard(
                  title: 'Total Enquiries',
                  value: '${dashboardData.kpis.totalEnquiries}',
                  icon: Icons.inbox,
                  color: colorScheme.primary,
                ),
                KpiCard(
                  title: 'Pending',
                  value: '${dashboardData.kpis.pendingEnquiries}',
                  icon: Icons.schedule,
                  color: Colors.orange,
                ),
                KpiCard(
                  title: 'Completed',
                  value: '${dashboardData.kpis.completedEnquiries}',
                  icon: Icons.check_circle,
                  color: Colors.green,
                ),
                KpiCard(
                  title: 'Assigned',
                  value: '${dashboardData.kpis.assignedEnquiries}',
                  icon: Icons.person,
                  color: Colors.blue,
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // Performance Metrics
            Text(
              'Performance',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: KpiCard(
                    title: 'Completion Rate',
                    value: '${dashboardData.kpis.completionRate.toStringAsFixed(1)}%',
                    icon: Icons.trending_up,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: KpiCard(
                    title: 'Avg Response Time',
                    value: '${dashboardData.kpis.averageResponseTime.toStringAsFixed(1)}h',
                    icon: Icons.timer,
                    color: Colors.blue,
                    subtitle: 'Hours',
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // Weekly Trend Chart
            TrendChart(
              data: dashboardData.weeklyTrend,
              title: '7-Day Enquiry Trend',
              color: colorScheme.primary,
            ),
            
            const SizedBox(height: 24),
            
            // Top Event Types
            EventTypesList(
              eventTypes: dashboardData.topEventTypes,
              title: 'Top Event Types',
            ),
            
            const SizedBox(height: 16),
            
            // Last Updated
            Center(
              child: Text(
                'Last updated: ${_formatLastUpdated(dashboardData.lastUpdated)}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatLastUpdated(DateTime lastUpdated) {
    final now = DateTime.now();
    final difference = now.difference(lastUpdated);
    
    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }
}
