import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/vendor_bookings_model.dart';
import 'package:http/http.dart' as http;
import '../models/booking_model.dart';
import '../services/booking_service.dart';
import '../utils/constants.dart';
import '../utils/shared_preferences.dart';
import 'field_provider.dart';

class BookingProvider extends ChangeNotifier {
  List<BookingModel> bookings = [];

  bool isLoading = false;
  final _url = "${baseUrl}get_vendor_bookings_detail";
  BookingDetails? bookingDetailsModel;
  String responseCode = "";
  Future<void> getBookingDetails(String vendorId, String bookingId) async {
    isLoading = true;
    notifyListeners();
    int? vendorId=await UserSimplePreference.getVendorId();
    int? staffId= await UserSimplePreference.getSelectedStaffId();

    print("Getting booking details");
    try {
      var url = Uri.parse(_url);
      var queryParams = {
        "vendor_id": vendorId.toString(),
        'staff_id': staffId.toString(),
        "booking_id": bookingId
      };
      var response = await http.post(url, body: queryParams);
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        bookingDetailsModel = BookingDetails.fromJson(jsonResponse);
        responseCode = bookingDetailsModel?.code ?? "";
      } else {
        showToast("Something went wrong !");
      }
      if (responseCode == "FC_01") {
        showToast(bookingDetailsModel?.message ?? "  Validation Error  ");
      } else if (responseCode == "FC_02") {
        showToast(bookingDetailsModel?.message ?? "  Vendor doesn't exist  ");
      } else if (responseCode == "FC_03") {
        showToast(bookingDetailsModel?.message ?? "  Field doesn't exist  ");
      } else if (responseCode == "SC_01") {}
    } catch (e) {
      showToast("Something went wrong !");
      print(e.toString());
    }
    isLoading = false;
    notifyListeners();
  }

  bool isCompletedLoading = false;
  Future<void> setBookingCompleted(int bookingId,int winnerTeamId, BuildContext context) async {
    isCompletedLoading = true;
    notifyListeners();
    await BookingService().markBookingPlayCompleted(bookingId,winnerTeamId, context);
    isCompletedLoading = false;
    notifyListeners();
  }
}
