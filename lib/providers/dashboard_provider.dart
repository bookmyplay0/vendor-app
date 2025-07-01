import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/dashboard_model.dart';
import '../utils/constants.dart';
import '../utils/shared_preferences.dart';

class DashboardProvider extends ChangeNotifier {
  bool isLoading = false;
  bool hasInitialized = false; // Track if we've ever successfully loaded data

  List<OngoingBooking> ongoingBookings = [];
  List<Field> fields = [];
  List<String> fieldNames = [];
  List<UpcomingEvent> upcomingEvents = [];
  List<OngoingBooking> todayBookings = [];
  YEarning? todayEarning;
  YEarning? weeklyEarning;
  int notificationCount = 0;

  final _urlDashboard = "${baseUrl}get_vendor_dashboard";
  DashboardModel? dashboardModel;
  String dashboardCode = "";

  void clear() {
    // Only clear data if we have something to clear and we're not in the middle of loading
    if (!isLoading &&
        (ongoingBookings.isNotEmpty ||
            fields.isNotEmpty ||
            upcomingEvents.isNotEmpty ||
            todayBookings.isNotEmpty ||
            todayEarning != null ||
            weeklyEarning != null)) {
      ongoingBookings = [];
      fields = [];
      fieldNames = [];
      upcomingEvents = [];
      todayBookings = [];
      todayEarning = null;
      weeklyEarning = null;
      notificationCount = 0;
      notifyListeners();
    }
  }

  Future<void> getDashboard() async {
    // Prevent multiple simultaneous calls
    if (isLoading) return;

    isLoading = true;
    notifyListeners();

    int? staffId = await UserSimplePreference.getSelectedStaffId();
    int? vendorId = await UserSimplePreference.getVendorId();

    try {
      var url = Uri.parse(_urlDashboard);
      var queryParams = {
        "vendor_id": vendorId.toString(),
        'staff_id': staffId.toString()
      };
      print("Get dashboard");
      print(queryParams);

      // Add timeout to the HTTP request
      var response = await http
          .post(url, body: queryParams)
          .timeout(const Duration(seconds: 15));

      print(response.statusCode);
      print("SSSS");
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        print(jsonResponse);
        dashboardModel = DashboardModel.fromJson(jsonResponse);
        dashboardCode = dashboardModel?.code ?? "";
      } else {
        showToast("Something went wrong !");
      }
      if (dashboardCode == "FC_01") {
        showToast(dashboardModel?.message ?? "  Validation Error  ");
      } else if (dashboardCode == "FC_02") {
        showToast(dashboardModel?.message ?? "  Vendor doesn't exist  ");
      } else if (dashboardCode == "SC_01") {
        weeklyEarning = dashboardModel?.data.weeklyEarning;
        notificationCount = dashboardModel?.data.unread_notification;
        todayEarning = dashboardModel?.data.todayEarning;
        ongoingBookings = dashboardModel?.data.ongoingBookings ?? [];
        fields = dashboardModel?.data.fields ?? [];

        fieldNames.clear();
        fields.forEach((element) {
          if (!fieldNames.contains(element.fieldName)) {
            fieldNames.add(element.fieldName);
          }
        });

        upcomingEvents = dashboardModel?.data.upcomingEvents ?? [];
        todayBookings = dashboardModel?.data.todayBookings ?? [];

        hasInitialized = true; // Mark as successfully initialized
      }
    } catch (e) {
      if (e.toString().contains('TimeoutException')) {
        showToast("Request timeout. Please check your connection.");
      } else {
        showToast("Something went wrong !");
      }
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
