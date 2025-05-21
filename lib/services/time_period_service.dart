import 'dart:convert';
import 'dart:developer';
import 'package:futsal_arena_vendor/utils/constants.dart';
import 'package:futsal_arena_vendor/utils/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

import '../models/time_period_model.dart';

class TimePeriodService {
  Future<List<TimeModel>> fetchTimeslotsFromAPI(
      int fieldId, DateTime date) async {
    final url = Uri.parse('${baseUrl}get_vendor_field_timeslots_by_date');
    final headers = {'Content-Type': 'application/json'};
    int? vendorId = await UserSimplePreference.getVendorId();
    int? staffId= await UserSimplePreference.getSelectedStaffId();

    final body = jsonEncode({
      'vendor_id': vendorId.toString(),
      'staff_id': staffId.toString(),
      'field_id': fieldId.toString(),
      'date': DateFormat('yyyy-MM-dd').format(date)
      // 'vendor_id': 1,
      // 'field_id': 4,
      // 'date': '2023-07-14'
    });

    print(body);

    final response = await http.post(url, headers: headers, body: body);

    if (response.statusCode == 200) {
      final jsonResponse = jsonDecode(response.body);

      final data = jsonResponse['data'] as List<dynamic>;
      log(jsonResponse.toString());
      if (data.isEmpty) {
        return [];
      } else {
        final timeslots =
            data.map((entry) => TimeModel.fromJson(entry)).toList();
        print(timeslots[0].timeCategory!.startTime);
        print(timeslots.length);
        return timeslots;
      }
    } else {
      throw Exception('Failed to fetch data from API');
    }
  }
}
