import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'dart:developer';

import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

import '../models/event_model.dart';
import '../utils/constants.dart';
import '../utils/shared_preferences.dart';
import '../view/event_details_page.dart';

class EventService {
  static Future<EventModel> createVendorEvent({
    required int fieldId,
    required String eventTitle,
    required String mobile,
    required DateTime startDate,
    required TimeOfDay startTime,
    required DateTime endDate,
    required TimeOfDay endTime,
    required String description,
    required int maxParticipation,
    required int min_points,
    required double eventFee,
    required DateTime? deadline,
    required bool isActive,
    required File image,
    required BuildContext context,
  }) async {
    const apiUrl =
        '${baseUrl}create_vendor_events';

    // Create a multipart request
    var request = http.MultipartRequest('POST', Uri.parse(apiUrl));

    // Set the form fields
    int? vendorId = await UserSimplePreference.getVendorId();
    int? staffId= await UserSimplePreference.getSelectedStaffId();

    request.fields['vendor_id'] = vendorId.toString();
    request.fields['staff_id']=staffId.toString();
    request.fields['field_id'] = fieldId.toString();
    request.fields['event_title'] = eventTitle;
    request.fields['mobile'] = mobile;
    request.fields['start_date'] = DateFormat('yyyy-MM-dd').format(startDate);
    request.fields['start_time'] =
        '${startTime.hour.toString().padLeft(2, '0')}:${startTime.minute.toString().padLeft(2, '0')}';
    request.fields['end_date'] = DateFormat('yyyy-MM-dd').format(endDate);
    request.fields['end_time'] =
        '${endTime.hour.toString().padLeft(2, '0')}:${endTime.minute.toString().padLeft(2, '0')}';
    request.fields['description'] = description;
    request.fields['max_participation'] = maxParticipation.toString();
    request.fields['min_points']=min_points.toString();
    request.fields['fee'] = eventFee.toStringAsFixed(2);
    request.fields['deadline'] = deadline!=null?DateFormat('yyyy-MM-dd HH:mm:ss').format(deadline):'';
    request.fields['is_active'] = isActive ? '1' : '0';

    print("raw fields");
    print(request.fields.toString());
    print(request.fields['start_date']);
    print(request.fields['start_time']);
    print(request.fields['deadline']);
    request.files.add(
      await http.MultipartFile.fromPath('image', image.path),
    );

    // Send the request and get the response
    final response = await request.send();

    // Read and decode the response
    final responseData = await response.stream.bytesToString();
    print(responseData);
    final jsonResponse = jsonDecode(responseData);

    if (response.statusCode == 200) {
      final code = jsonResponse['code'];
      final message = jsonResponse['message'];

      if (code == 'SC_01') {
        final data = jsonResponse['data'] as Map<String, dynamic>;
        log(data['start_time']);
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(message),
              backgroundColor: Colors.green,
            ),
          );
        }
        if (context.mounted) {
          Navigator.of(context).pop();
          pushScreen(context,
              withNavBar: false, screen: const EventDetailsPage());
        }

        return EventModel.fromJson(data);
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(message),
              backgroundColor: Colors.red,
            ),
          );
        }
        throw Exception('Failed to create vendor event: $message');
      }
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to create vendor event'),
            backgroundColor: Colors.red,
          ),
        );
      }

      throw Exception('Failed to create vendor event');
    }
  }

  static Future<List<EventFieldData>> getVendorAllFields() async {
    const apiUrl =
        '${baseUrl}get_vendor_all_fields';
    int? vendorId = await UserSimplePreference.getVendorId();
    int? staffId= await UserSimplePreference.getSelectedStaffId();

    final body = {
      'vendor_id': vendorId.toString(),
      'staff_id': staffId.toString()
    };

    final response = await http.post(Uri.parse(apiUrl), body: body);

    if (response.statusCode == 200) {
      final jsonResponse = jsonDecode(response.body);
      final data = jsonResponse['data'] as List<dynamic>;

      final eventFields = data
          .map<EventFieldData>((field) => EventFieldData.fromJson(field))
          .toList();
      log(data.toString());

      return eventFields;
    } else {
      throw Exception('Failed to fetch vendor fields');
    }
  }

  static Future<void> updateVendorEvents({
    required int id,
    required int fieldId,
    required String eventTitle,
    required String mobile,
    required DateTime startDate,
    required TimeOfDay startTime,
    required DateTime endDate,
    required TimeOfDay endTime,
    required String description,
    required int maxParticipation,
    required int min_points,
    required double eventFee,
    required DateTime? deadline,
    required bool isActive,
    required File? image,
    required BuildContext context,
  }) async {
    try {
      const apiUrl =
          '${baseUrl}update_vendor_events';

      int? vendorId = await UserSimplePreference.getVendorId();
      int? staffId= await UserSimplePreference.getSelectedStaffId();

      print('checkpoint1');

      final request = http.MultipartRequest('POST', Uri.parse(apiUrl));
      print('checkpoint2');

      request.fields['id'] = id.toString();
      request.fields['vendor_id'] = vendorId.toString();
      request.fields['staff_id']= staffId.toString();
      request.fields['field_id'] = fieldId.toString();
      request.fields['event_title'] = eventTitle;
      request.fields['mobile'] = mobile;
      request.fields['start_date'] = DateFormat('yyyy-MM-dd').format(startDate);
      request.fields['start_time'] =
          '${startTime.hour.toString().padLeft(2, '0')}:${startTime.minute.toString().padLeft(2, '0')}';
      request.fields['end_date'] = DateFormat('yyyy-MM-dd').format(endDate);
      request.fields['end_time'] =
          '${endTime.hour.toString().padLeft(2, '0')}:${endTime.minute.toString().padLeft(2, '0')}';
      request.fields['description'] = description;
      request.fields['max_participation'] = maxParticipation.toString();
      request.fields['min_points'] = min_points.toString();
      request.fields['fee'] = eventFee.toStringAsFixed(2);
      request.fields['deadline'] = deadline!=null?DateFormat('yyyy-MM-dd HH:mm:ss').format(deadline):'';
      request.fields['is_active'] = isActive ? '1' : '0';
      if(image!=null){
        request.files.add(await http.MultipartFile.fromPath('image', image.path));
      }
      print('checkpoint3');
      print(request.fields);
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);
      print('checkpoint4');

      print(response.body);
      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        print('checkpoint5');
        print(jsonResponse['code']);
        print(jsonResponse['message']);
        if (jsonResponse['code'] == 'SC_01' && context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(jsonResponse['message']),
              backgroundColor: Colors.green,
            ),
          );
          Navigator.of(context).pop();
          Navigator.of(context).pop();
          pushScreen(context,
              screen: const EventDetailsPage(),withNavBar: true);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(jsonResponse['message']),
              backgroundColor: Colors.red,
            ),
          );
        }
      } else {
        print(response.statusCode);
        throw Exception('Failed to update event');
      }
    } catch (error) {
      throw Exception(error);
    }
  }

  static Future<List<EventModel>> getAllVendorEvents(int fromId) async {
    try {
      int? vendorId = await UserSimplePreference.getVendorId();
      int? staffId= await UserSimplePreference.getSelectedStaffId();

      const apiUrl =
          '${baseUrl}get_all_vendor_events';

      final body = {
        'vendor_id': vendorId.toString(),
        'staff_id': staffId.toString(),
        'from_id': fromId.toString(),
      };

      final response = await http.post(Uri.parse(apiUrl), body: body);

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        final data = jsonResponse['data'] as List<dynamic>;

        print(data);
        final eventList = data
            .map<EventModel>((event) => EventModel.fromJson(event))
            .toList();
        return eventList;
      } else {
        throw Exception('Failed to fetch events list');
      }
    } catch (error) {
      print(error);
      throw Exception('Network or server error occurred');
    }
  }

  static Future<EventModel> getVendorEventDetails(int eventId) async {
    try {
      int? vendorId = await UserSimplePreference.getVendorId();
      int? staffId= await UserSimplePreference.getSelectedStaffId();

      const apiUrl =
          '${baseUrl}get_vendor_event_details';

      final body = {
        'vendor_id': vendorId.toString(),
        'staff_id': staffId.toString(),
        'event_id': eventId.toString(),
      };

      final response = await http.post(Uri.parse(apiUrl), body: body);

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        final data = jsonResponse['data'];

        print(data);

        final event = EventModel.fromJson(data);
        return event;
      } else {
        throw Exception('Failed to fetch event details');
      }
    } catch (error) {
      throw Exception('Network or server error occurred');
    }
  }

  static Future<List<EventParticipantModel>> getEventParticipants(
      int eventId) async {
    try {
      int? vendorId = await UserSimplePreference.getVendorId();
      int? staffId= await UserSimplePreference.getSelectedStaffId();

      const apiUrl =
          '${baseUrl}get_event_participants';

      final body = {
        'vendor_id': vendorId.toString(),
        'staff_id': staffId.toString(),
        'event_id': eventId.toString(),
      };

      final response = await http.post(Uri.parse(apiUrl), body: body);

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        final data = jsonResponse['data'] as List<dynamic>;

        final participants = data
            .map((participant) => EventParticipantModel.fromJson(participant))
            .toList();
        return participants;
      } else {
        throw Exception('Failed to fetch event participants');
      }
    } catch (error) {
      throw Exception('Network or server error occurred '+error.toString());
    }
  }

  //To delete event
  static Future<void> deleteEvent(int eventId) async {
    print("Delete event is called");
    try {
      int? vendorId = await UserSimplePreference.getVendorId();
      int? staffId= await UserSimplePreference.getSelectedStaffId();

      const apiUrl =
          '${baseUrl}delete_vendor_events';

      final body = {
        'vendor_id': vendorId.toString(),
        'staff_id': staffId.toString(),
        'event_id': eventId.toString(),
      };

      print(body);
      final response = await http.post(Uri.parse(apiUrl), body: body);

      print(response.statusCode);
      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        final message = jsonResponse['message'];

        if (message == 'Event deleted successfully') {
          return;
        } else {
          throw Exception('Failed to delete event');
        }
      } else {
        throw Exception('Failed to delete event');
      }
    } catch (error) {
      throw Exception('Network or server error occurred');
    }
  }
}
