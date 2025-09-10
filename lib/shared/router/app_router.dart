import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/admin/presentation/admin_home_screen.dart';
import '../../features/staff/presentation/staff_home_screen.dart';
import '../../features/auth/application/auth_controller.dart';
import '../../features/enquiries/presentation/screens/enquiry_list_screen.dart';
import '../../features/enquiries/presentation/screens/enquiry_detail_screen.dart';
import '../../features/options/presentation/screens/options_manager_screen.dart';
import '../../features/notifications/presentation/screens/notifications_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      final authState = ref.watch(authControllerProvider);
      
      // If user is logged in, redirect to appropriate home based on role
      if (authState != null) {
        if (authState.isAdmin) {
          return '/admin';
        } else if (authState.isStaff) {
          return '/staff';
        }
      }
      
      // Default to login if not authenticated
      return '/login';
    },
    routes: [
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/admin',
        name: 'admin',
        builder: (context, state) => const AdminHomeScreen(),
        redirect: (context, state) {
          final authState = ref.watch(authControllerProvider);
          
          // Check if user has admin access
          if (authState?.isAdmin != true) {
            return '/staff'; // Redirect staff to staff home
          }
          return null;
        },
        routes: [
          GoRoute(
            path: 'enquiries',
            name: 'admin-enquiries',
            builder: (context, state) {
              final status = state.uri.queryParameters['status'];
              return EnquiryListScreen(
                title: status != null ? 'Enquiries - ${status.toUpperCase()}' : 'All Enquiries',
                filterStatus: status,
                isAdmin: true,
              );
            },
          ),
          GoRoute(
            path: 'options',
            name: 'admin-options',
            builder: (context, state) => const OptionsManagerScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/staff',
        name: 'staff',
        builder: (context, state) => const StaffHomeScreen(),
        routes: [
          GoRoute(
            path: 'enquiries',
            name: 'staff-enquiries',
            builder: (context, state) => const EnquiryListScreen(
              title: 'My Enquiries',
              isAdmin: false,
            ),
          ),
        ],
      ),
      GoRoute(
        path: '/enquiry/:id',
        name: 'enquiry-detail',
        builder: (context, state) {
          final enquiryId = state.pathParameters['id']!;
          return EnquiryDetailScreen(enquiryId: enquiryId);
        },
      ),
      GoRoute(
        path: '/notifications',
        name: 'notifications',
        builder: (context, state) => const NotificationsScreen(),
      ),
    ],
  );
});
