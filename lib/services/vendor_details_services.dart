import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/models/field_model.dart';
import 'package:futsal_arena_vendor/models/time_model.dart';
import 'package:futsal_arena_vendor/models/vendor_detail_model.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';
import 'package:futsal_arena_vendor/utils/shared_preferences.dart';
import 'package:futsal_arena_vendor/view/field_details_page.dart';
import 'package:http/http.dart' as http;
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:shared_preferences/shared_preferences.dart';

class VendorServices {
  Future<void> fetchVendorProfile(int id) async {
    // Create the request body
    Map<String, dynamic> requestBody = {
      'id': id.toString(),
    };

    // Make the POST request
    Uri url = Uri.parse(
        '${baseUrl}get_vendor_profile');
    http.Response response = await http.post(url, body: requestBody);

    if (response.statusCode == 200) {
      // Parsing the JSON response
      Map<String, dynamic> jsonResponse = jsonDecode(response.body);
      VendorDetails vendorDetails =
          VendorDetails.fromJson(jsonResponse['data']);

      // Storing vendorDetails in shared preferences
      SharedPreferences preferences = await SharedPreferences.getInstance();
      String vendorDetailsJson = jsonEncode(vendorDetails.toJson());
      await preferences.setString('vendorDetails', vendorDetailsJson);

      // Use the vendorDetails object as needed
    } else {
      // Handle the request error
      print('Request failed with status: ${response.statusCode}');
    }
  }

  Future<FieldData> fetchFieldData(int fieldId, BuildContext context) async {
    if (context.mounted) {
      pushScreen(context,
          screen: const FieldDetailsPage(), withNavBar: false);
    }
    final url = Uri.parse(
        "${baseUrl}get_vendor_field_details");
    int? vendorId = await UserSimplePreference.getVendorId();
    int? staffId= await UserSimplePreference.getSelectedStaffId();

    final response = await http.post(url, body: {
      'field_id': fieldId.toString(),
      'staff_id': staffId.toString(),
      'vendor_id': vendorId.toString() //vendorId.toString()
    });
    final responseData = jsonDecode(response.body);
    if (response.statusCode == 200 && responseData['code'] == 'SC_01') {
      print(responseData['data']);
      return FieldData.fromJson(responseData['data']);
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(responseData['message']),
            backgroundColor: Colors.red,
          ),
        );
      }
      throw Exception('Failed to fetch field data');
    }
  }

  static Future<TimeRangeData> getTimeRangeForDate({
    required int fieldId,
    required DateTime date,
  }) async {
    const apiUrl =
        '${baseUrl}get_vendor_field_timeslots_by_date';
    int? vendorId = await UserSimplePreference.getVendorId();
    int? staffId= await UserSimplePreference.getSelectedStaffId();

    final requestBody = {
      'field_id': fieldId.toString(),
      'vendor_id': vendorId.toString(),
      'staff_id': staffId.toString(),
      'date': date.toIso8601String(),
    };

    final response = await http.post(Uri.parse(apiUrl),
        body: jsonEncode(requestBody),
        headers: {'Content-Type': 'application/json'});

    if (response.statusCode == 200) {
      final jsonResponse = jsonDecode(response.body);
      return TimeRangeData.fromJson(jsonResponse['data']);
    } else {
      throw Exception('Failed to fetch time range for date.');
    }
  }

  Future<void> deleteVendorField(int vendorId, int fieldId) async {
    const apiUrl =
        '${baseUrl}delete_vendor_field';
    int? staffId= await UserSimplePreference.getSelectedStaffId();

    final response = await http.post(
      Uri.parse(apiUrl),
      body: {
        'vendor_id': vendorId.toString(),
        'staff_id': staffId.toString(),
        'field_id': fieldId.toString(),
      },
    );

    if (response.statusCode == 200) {
      print('Vendor field deleted successfully.');
    } else {
      throw Exception('Failed to delete vendor field.');
    }
  }

  //To get all fields
  Future<List<FieldData>> fetchAllFields(int vendorId) async {
    final url = Uri.parse(
        "${baseUrl}get_vendor_all_fields");
    int? staffId= await UserSimplePreference.getSelectedStaffId();

    final response = await http.post(url, body: {
      'vendor_id': vendorId.toString(),
      'staff_id': staffId.toString()
    });

    if (response.statusCode == 200) {
      final responseData = jsonDecode(response.body);
      return (responseData['data'] as List)
          .map((e) => FieldData.fromJson(e))
          .toList();
    } else {
      throw Exception('Failed to fetch field data');
    }
  }
  //To get all amenities

  Future<List<Amenities>> fetchAmenities() async {
    const apiUrl =
        '${baseUrl}get_vendor_amenities';
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      final jsonResponse = jsonDecode(response.body);
      final data = jsonResponse['data'];

      List<Amenities> amenities = [];
      for (var item in data) {
        amenities.add(Amenities.fromJson(item));
      }

      return amenities;
    } else {
      throw Exception('Failed to fetch amenities.');
    }
  }
}
