import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:RegisterMyPlayOwner/providers/dashboard_provider.dart';
import 'package:RegisterMyPlayOwner/providers/event_provider.dart';
import 'package:RegisterMyPlayOwner/providers/my_fields_provider.dart';
import 'package:RegisterMyPlayOwner/utils/shared_preferences.dart';

/// A mixin that provides common dashboard functionality
mixin DashboardMixin<T extends StatefulWidget> on State<T> {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  /// Fetches all necessary data for the dashboard
  Future<void> fetchDashboardData() async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    try {
      // Use Future.wait to run all fetches concurrently, but handle each one individually
      final futures = <Future<void>>[];

      if (UserSimplePreference.checkStaffPermission("VIEW_EVENTS")) {
        futures.add(_fetchEvents());
      }

      if (UserSimplePreference.checkStaffPermission("STATISTICS")) {
        futures.add(_fetchDashboardData());
      }

      if (UserSimplePreference.checkStaffPermission("VIEW_FIELDS")) {
        futures.add(_fetchFields());
      }

      // Wait for all futures to complete with a timeout, but don't fail if one fails
      await Future.wait(futures.map((future) => future.catchError((error) {
            debugPrint('Error in dashboard fetch: $error');
            return null;
          }))).timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          debugPrint('Dashboard fetch timeout');
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Request timeout. Please check your connection.'),
                backgroundColor: Colors.orange,
              ),
            );
          }
          return <void>[];
        },
      );
    } catch (e) {
      debugPrint('Error fetching dashboard data: $e');
      // Optionally show error to user
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to load dashboard data. Please try again.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _fetchEvents() async {
    await Provider.of<EventProvider>(context, listen: false).fetchAllEvents();
  }

  Future<void> _fetchDashboardData() async {
    await Provider.of<DashboardProvider>(context, listen: false).getDashboard();
  }

  Future<void> _fetchFields() async {
    await Provider.of<MyFieldsProvider>(context, listen: false).getAllFields();
  }

  /// Handles pull-to-refresh
  Future<void> onRefresh() async {
    try {
      await fetchDashboardData();
    } catch (e) {
      debugPrint('Error during refresh: $e');
      // Don't show error snackbar during refresh as it might be annoying
    }
  }

  /// Checks if the current user has the required permission
  bool hasPermission(String permission) {
    return UserSimplePreference.checkStaffPermission(permission);
  }

  @override
  void dispose() {
    // Clean up any resources if needed
    super.dispose();
  }
}
