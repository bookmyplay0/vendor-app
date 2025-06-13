import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'dart:convert';

import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

import '../models/booking_detail_model.dart';
import '../models/booking_model.dart';
import '../utils/constants.dart';
import '../utils/shared_preferences.dart';
import '../view/booking_detail_page.dart';

class BookingService {
  Future<BookingDetailsModel> fetchBookingDetails(String bookingId) async {
    log("bookingId:- $bookingId");
    const apiUrl = '${baseUrl}get_vendor_bookings_detail';
    int? vendorId = await UserSimplePreference.getVendorId();
    int? staffId= await UserSimplePreference.getSelectedStaffId();
    final body = {
      'vendor_id': vendorId.toString(),
      'booking_id': bookingId,
      'staff_id':staffId.toString()
    };

    final response = await http.post(Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json'}, body: jsonEncode(body));

    // try {
    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      print("CODE:- ${jsonData['code']}");
      final data = jsonData['data'];
      log(data.toString());
      final model = BookingDetailsModel.fromJson(data);
      return model;
    } else {
      throw Exception('Failed to fetch booking details');
    }
    // } catch (e) {
    //   throw Exception(e);
    // }
  }

  Future<BookingDetailsModel> createOfflineBooking({
    required int fieldId,
    required DateTime date,
    required DateTime startTime,
    required DateTime endTime,
    required String customerName,
    required String teamName,
    required String mobileNumber,
    required int grandTotal,
    required List<BillSummaryModel> billSummary,
    required BuildContext context,
  }) async {
    const apiUrl = '${baseUrl}create_offline_booking';
    int? vendorId = await UserSimplePreference.getVendorId();
    int? staffId= await UserSimplePreference.getSelectedStaffId();

    final body = {
      'vendor_id': vendorId!.toString(),
      'staff_id':staffId.toString(),
      'field_id': fieldId,
      'date': DateFormat('yyyy-MM-dd').format(date),
      'start_time': DateFormat('HH:mm:ss').format(startTime),
      'end_time': DateFormat('HH:mm:ss').format(endTime),
      'customer_name': customerName,
      'team_name': teamName,
      'mobile_number': mobileNumber,
      'grand_total': grandTotal,
      'bill_summary': billSummary.map((bill) => bill.toJson()).toList(),
    };

    final response = await http.post(Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json'}, body: jsonEncode(body));

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      if (context.mounted) {
        //Scaffoldmessenger
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              jsonData['message'],
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            backgroundColor: Colors.green,
          ),
        );
      }

      print("Inside the data");
      print(jsonData['code']);
      final data = jsonData['data'];
      print(jsonData['code']=="SC_01");
      if (jsonData['code'] == "SC_01") {

        print("ssss");
        print("Booking id is "+data['id'].toString());
        pushScreen(
          context,
          screen: BookingDetailPage(bookingId: int.parse(data['id'].toString())),
          withNavBar: true
        );
        return fetchBookingDetails(data['id'].toString());
      }else{
        print("In the else");
        throw Exception(jsonData['message']);
      }
    } else {
      print("In the error");
      throw Exception('Failed to create offline booking');
    }
  }

  Future<void> markBookingPlayCompleted(
      int bookingId,int winnerTeamId, BuildContext context) async {
    final url = Uri.parse('${baseUrl}mark_play_completed');
    int? vendorId= await UserSimplePreference.getVendorId();
    int? staffId= await UserSimplePreference.getSelectedStaffId();

    final body = {'vendor_id':vendorId.toString(),'staff_id':staffId.toString(),'booking_id': bookingId.toString(),'winner_team_id':winnerTeamId.toString()};

    print(body);

    final response = await http.post(url, body: body);

    if (response.statusCode == 200) {
      // Show success Snackbar
      if (context.mounted && jsonDecode(response.body)['code'] == 'SC_01') {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Booking marked completed',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            backgroundColor: Colors.green,
          ),
        );
      }
    } else {
      // Show error Snackbar
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Failed to mark booking play completed',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }


  Future<void> cancelFieldBooking(int bookingId,BuildContext context) async {
    final url = Uri.parse('${baseUrl}cancel_vendor_booking');
    int? vendorId= await UserSimplePreference.getVendorId();
    int? staffId= await UserSimplePreference.getSelectedStaffId();

    final body = {'vendor_id':vendorId.toString(),'staff_id':staffId.toString(),'booking_id': bookingId.toString()};

    final response = await http.post(url, body: body);

    if (response.statusCode == 200) {
      // Show success Snackbar
      if (context.mounted && jsonDecode(response.body)['code'] == 'SC_01') {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Booking cancelled successfully',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            backgroundColor: Colors.green,
          ),
        );
      }else{
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                jsonDecode(response.body)['message'],
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } else {
      // Show error Snackbar
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Failed to cancel booking',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}
