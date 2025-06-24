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
      await Future.wait([
        _fetchEvents(),
        _fetchDashboardData(),
        _fetchFields(),
      ]);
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
    if (!UserSimplePreference.checkStaffPermission("VIEW_EVENTS")) return;
    await Provider.of<EventProvider>(context, listen: false).fetchAllEvents();
  }

  Future<void> _fetchDashboardData() async {
    if (!UserSimplePreference.checkStaffPermission("STATISTICS")) return;
    await Provider.of<DashboardProvider>(context, listen: false).getDashboard();
  }

  Future<void> _fetchFields() async {
    if (!UserSimplePreference.checkStaffPermission("VIEW_FIELDS")) return;
    await Provider.of<MyFieldsProvider>(context, listen: false).getAllFields();
  }

  /// Handles pull-to-refresh
  Future<void> onRefresh() async {
    await fetchDashboardData();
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
