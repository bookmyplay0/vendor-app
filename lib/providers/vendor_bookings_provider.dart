import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/vendor_bookings_model.dart';
import '../utils/constants.dart';
import 'package:http/http.dart' as http;

import '../utils/shared_preferences.dart';

class VendorBookingsProvider extends ChangeNotifier {
  bool isLoading = false;

  bool isEnd = false;
  Future<void> checkID() async {
    int? vendorId = await UserSimplePreference.getVendorId();
    getVendorBookings(
      vendorId.toString(),
      "1",
      "0",
      "0",
      "0",
    );
    notifyListeners();
  }

  List<Datum> bookingsData = [];
  final _urlVendorBookings = "${baseUrl}get_vendor_bookings_byfield";
  VendorBookingsModel? vendorBookingsModel;
  String vendorBookingsCode = "";
  String lastBookingId = "0";
  Future<void> getVendorBookings(String vendorID, String show, String fieldId,
      String search, String fromId) async {
    isLoading = true;
    isEnd = false;
    bookingsData = [];
    notifyListeners();

    int? vendorId = await UserSimplePreference.getVendorId();
    int? staffId = await UserSimplePreference.getSelectedStaffId();

    try {
      var url = Uri.parse(_urlVendorBookings);
      Map<String, String> queryParams;
      if (search == "0") {
        queryParams = {
          "vendor_id": vendorId.toString(),
          'staff_id': staffId.toString(),
          "field_id": fieldId,
          "show_upcoming_bookings": show,
          "from_id": fromId
        };
      } else {
        queryParams = {
          "vendor_id": vendorId.toString(),
          'staff_id': staffId.toString(),
          "field_id": fieldId,
          "show_upcoming_bookings": show,
          "from_id": fromId,
          "search": search
        };
      }

      var response = await http.post(url, body: queryParams);
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        vendorBookingsModel = VendorBookingsModel.fromJson(jsonResponse);
        vendorBookingsCode = vendorBookingsModel?.code ?? "";
      } else {
        showToast("Something went wrong !");
      }
      if (vendorBookingsCode == "FC_01") {
        showToast(vendorBookingsModel?.message ?? "  Validation Error  ");
      } else if (vendorBookingsCode == "FC_02") {
        showToast(vendorBookingsModel?.message ?? "  Vendor doesn't exist  ");
      } else if (vendorBookingsCode == "SC_01") {
        // bookingsData = vendorBookingsModel?.data ?? [];

        bookingsData = vendorBookingsModel?.data ?? [];
        if (bookingsData.isNotEmpty) {
          lastBookingId = bookingsData[bookingsData.length - 1].id.toString();
        }
      }
    } catch (e) {
      showToast("Something went wrong !");
    }
    isLoading = false;
    notifyListeners();
  }

  Future<void> addToVendorBooking(
      String vendorID, String show, String fieldId, String search) async {
    print('checkpoint1');
    int? staffId = await UserSimplePreference.getSelectedStaffId();
    int? vendorId = await UserSimplePreference.getVendorId();

    if (!isEnd) {
      try {
        var url = Uri.parse(_urlVendorBookings);
        Map<String, String> queryParams;
        if (search == "0") {
          queryParams = {
            "vendor_id": vendorId.toString(),
            'staff_id': staffId.toString(),
            "field_id": fieldId,
            "show_upcoming_bookings": show,
            "from_id": lastBookingId
          };
        } else {
          queryParams = {
            "vendor_id": vendorId.toString(),
            'staff_id': staffId.toString(),
            "field_id": fieldId,
            "show_upcoming_bookings": show,
            "from_id": lastBookingId,
            "search": search
          };
        }

        var response = await http.post(url, body: queryParams);
        if (response.statusCode == 200) {
          var jsonResponse = jsonDecode(response.body);
          vendorBookingsModel = VendorBookingsModel.fromJson(jsonResponse);

          vendorBookingsCode = vendorBookingsModel?.code ?? "";
        } else {
          showToast("Something went wrong !");
        }
        if (vendorBookingsCode == "FC_01") {
          showToast(vendorBookingsModel?.message ?? "  Validation Error  ");
        } else if (vendorBookingsCode == "FC_02") {
          showToast(vendorBookingsModel?.message ?? "  Vendor doesn't exist  ");
        } else if (vendorBookingsCode == "SC_01") {
          print('checkpoint2');

          // bookingsData = vendorBookingsModel?.data ?? [];

          bookingsData.addAll(vendorBookingsModel?.data ?? []);

          if (vendorBookingsModel?.data.length < 10) {
            isEnd = true;
          }

          if (bookingsData.isNotEmpty) {
            lastBookingId = bookingsData[bookingsData.length - 1].id.toString();
          }
          print('checkpoint3');
        }
      } catch (e) {
        showToast("Something went wrong !");
      }
    }
    notifyListeners();
  }

  //Search implementations
  // void searchRestaurants(String query) {
  //   final suggestions = bookingList.where((element) {
  //     final name = element.bookingFutsalName.toLowerCase();
  //     final input = query.toLowerCase();
  //     return name.contains(input);
  //   }).toList();
  //   bookingList = suggestions;
  //   notifyListeners();
  // }
}
