import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/time_model.dart';
import '../utils/constants.dart';
import '../utils/shared_preferences.dart';
import '../widgets/loading_dialog.dart';

class TimeCategory {
  final DateTime startTime;
  final DateTime endTime;

  TimeCategory({required this.startTime, required this.endTime});
}

class TimeProvider extends ChangeNotifier {
  final dates = List<DateTime>.generate(
      30,
      (i) => DateTime.utc(
            DateTime.now().year,
            DateTime.now().month,
            DateTime.now().day,
          ).add(Duration(days: i)));

  int selectedDate = -1;

  void removeDate(int index) {
    dates.removeAt(index);
    notifyListeners();
  }

  DateTime? startTime;
  DateTime? endTime;

  void setStartTime(DateTime? time) {
    startTime = time;
    notifyListeners();
  }

  void setEndTime(DateTime? time) {
    endTime = time;
    notifyListeners();
  }

  List<DateTime> startTimeList = List.generate(
    24,
    (index) => DateTime(DateTime.now().year, DateTime.now().month,
            DateTime.now().day, 0, 0, 0)
        .add(Duration(hours:  index)),
  );
  List<DateTime> endTimeList = List.generate(
    24, // 48 elements for 24 hours with 30-minute increments
    (index) => DateTime(DateTime.now().year, DateTime.now().month,
            DateTime.now().day, 0, 0, 0)
        .add(Duration(hours: index)),
  );
  int selectedStartTime = 0;
  bool flagStart = false;

  //To update selectedStartTime
  void updateSelectedStartTime(int index) {
    flagStart = true;
    selectedStartTime = index;
    notifyListeners();
  }

  bool flagEnd = false;
  int selectedEndTime = 0;
  //To update selectedEndTime
  void updateSelectedEndTime(int index) {
    flagEnd = true;
    selectedEndTime = index;

    notifyListeners();
  }

  //DEFAULT TIME SLOT............................................................................................

  List<Timeslot> defaultTimeCategories = [];
  List<CustomDate> customDates = [];
  bool isLoading = false;

  //List of default time slots
  final _urlGetDefaultTime = "${baseUrl}get_vendor_field_default_timeslot";
  DefaultTimeSlot? defaultTimeSlot;
  String defaultCode = "";
  Future<void> getDefaultTimeSlots(int fieldID) async {
    isLoading = true;
    notifyListeners();

    int? staffId= await UserSimplePreference.getSelectedStaffId();
    int? vendorId=await UserSimplePreference.getVendorId();

    try {
      var url = Uri.parse(_urlGetDefaultTime);
      var queryParams = {
        "vendor_id": vendorId.toString(),
        'staff_id':staffId.toString(),
        "field_id": fieldID.toString()
      };

      print("Calling timeslot");
      print(jsonEncode(queryParams));
      var response = await http.post(url, body: queryParams);
          if (response.statusCode == 200) {
            var jsonResponse = jsonDecode(response.body);
            defaultTimeSlot = DefaultTimeSlot.fromJson(jsonResponse);
            defaultCode = defaultTimeSlot?.code ?? "";
          } else {
            showToast("Something went wrong !");
          }


      if (defaultCode == "FC_01") {
        showToast("  Validation Error  ");
      }
      else if (defaultCode == "SC_01") {
        defaultTimeCategories = defaultTimeSlot?.data.defaultTimeslots ?? [];
        customDates = defaultTimeSlot?.data.customDates ?? [];
      }
      print("timeslot default");
      print(jsonEncode(defaultTimeCategories));
    } catch (e) {
      print("timeslot error");
      print(e.toString());
    }
    isLoading = false;
    notifyListeners();
  }

  //ADD default time slot
  final _urlAddDefaultTime = "${baseUrl}add_vendor_field_default_timeslot";
  AddDefaultTimeSlot? addDefaultTimeSlot;
  String defaultAddCode = "";
  Future<void> addDefaultTimeSlots(int fieldID,BuildContext context) async {
    print("Adding new timeslot");
    showDialog(
        context: context,
        builder: (context) => const LoadingDialog(Message: 'Adding time slot...',)
    );
    try {
      var url = Uri.parse(_urlAddDefaultTime);
      int? vendorId= await UserSimplePreference.getVendorId();
      int? staffId= await UserSimplePreference.getSelectedStaffId();

      var queryParams = {
        "vendor_id": vendorId.toString(),
        "field_id": fieldID.toString(),
        'staff_id': staffId.toString(),
        "start_time": DateFormat('HH:mm:ss')
            .format(DateFormat("yyyy-MM-dd HH:mm:ss")
                .parse(startTimeList[selectedStartTime].toString()))
            .toString(),
        "end_time": DateFormat('HH:mm:ss')
            .format(DateFormat("yyyy-MM-dd HH:mm:ss")
                .parse(endTimeList[selectedEndTime].toString()))
            .toString(),
      };

      print(queryParams);

      var response = await http.post(url, body: queryParams);
            if (response.statusCode == 200) {
              var jsonResponse = jsonDecode(response.body);
              addDefaultTimeSlot = AddDefaultTimeSlot.fromJson(jsonResponse);
              defaultAddCode = addDefaultTimeSlot?.code ?? "";
            } else {
              showToast("Something went wrong !");
            }
      if (defaultAddCode == "FC_01") {
        showToast(addDefaultTimeSlot?.message ??"  Validation Error  ");
      } else if (defaultAddCode == "FC_02") {
        showToast(addDefaultTimeSlot?.message ??"  Timeslot mismatch  ");
      } else if (defaultAddCode == "SC_01") {
        getDefaultTimeSlots(fieldID);
        showToast(addDefaultTimeSlot?.message ??"Timeslot added",isError: false);
      }
    } catch (e) {
      print(e);
    }
    Navigator.of(context, rootNavigator: true).pop();
    Navigator.pop(context);
    notifyListeners();
  }

  //DELETE default time slot
  final _urlDeleteDefaultTime =
      "${baseUrl}remove_vendor_field_default_timeslot";
  DeleteDefaultTimeSlot? deleteDefaultTimeSlot;
  String defaultDeleteCode = "";
  Future<void> deleteDefaultTimeSlots(int fieldID,String id,BuildContext context) async {
    print("Deleting timeslot");
    showDialog(
        context: context,
        builder: (context) => const LoadingDialog(Message: 'Deleting time slot...',)
    );
    try {
      var url = Uri.parse(_urlDeleteDefaultTime);
      int? vendorId= await UserSimplePreference.getVendorId();
      int? staffId= await UserSimplePreference.getSelectedStaffId();

      var queryParams = {
        'vendor_id': vendorId.toString(),
        "field_id": fieldID.toString(),
        'staff_id': staffId.toString(),
        "id": id
      };
      var response = await http.post(url, body: queryParams);
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        deleteDefaultTimeSlot = DeleteDefaultTimeSlot.fromJson(jsonResponse);
        defaultDeleteCode = deleteDefaultTimeSlot?.code ?? "";
      } else {
        showToast("Something went wrong !");
      }
      if (defaultDeleteCode == "FC_01") {
        showToast("  Validation Error  ");
      } else if (defaultDeleteCode == "SC_01") {
        getDefaultTimeSlots(fieldID);
        showToast("Timeslot removed",isError: false);
      }
    } catch (e) {
    }
    Navigator.of(context, rootNavigator: true).pop();
    isLoading = false;
    notifyListeners();
  }


  //CUSTOM TIME SLOT............................................................................................

  List<CustomDatum> customTimeCategories = [];

  //List of custom time slots
  final _urlGetCustomTime = "${baseUrl}get_vendor_field_datewise_timeslot";
  CustomTimeSlot? customTimeSlot;
  String customCode = "";
  Future<void> getCustomTimeSlots(int fieldID,String dateData) async {
    int? vendorId= await UserSimplePreference.getVendorId();
    int? staffId= await UserSimplePreference.getSelectedStaffId();

    try {
      var url = Uri.parse(_urlGetCustomTime);
      var queryParams = {
        'vendor_id': vendorId,
        'staff_id': staffId.toString(),
        "field_id": fieldID,
        "date": dateData
      };
      var response = await http.post(url, body: queryParams);
          if (response.statusCode == 200) {
            var jsonResponse = jsonDecode(response.body);
            customTimeSlot = CustomTimeSlot.fromJson(jsonResponse);
            customCode = customTimeSlot?.code ?? "";
          }
      if (customCode == "FC_01") {
        showToast("  Validation Error  ");
      } else if (customCode == "SC_01") {
        customTimeCategories = customTimeSlot!.data;
      }
    } catch (e) {
    }
    notifyListeners();
  }

  //ADD custom time slot
  final _urlAddCustomTime = "${baseUrl}add_vendor_datewise_timeslot";
  AddCustomTimeSlot? addCustomTimeSlot;
  String customAddCode = "";

  Future<void> addCustomTimeSlots(int fieldID,String dateData, BuildContext context) async {
    showDialog(
        context: context,
        builder: (context) => const LoadingDialog(Message: 'Adding time slot...',)
    );

    try {
      var url = Uri.parse(_urlAddCustomTime);
      int? vendorId= await UserSimplePreference.getVendorId();
      int? staffId= await UserSimplePreference.getSelectedStaffId();

      var queryParams = {
        'vendor_id':vendorId.toString(),
        'staff_id':staffId.toString(),
        "field_id": fieldID.toString(),
        "date": dateData,
        "start_time": DateFormat('HH:mm:ss').format(
            DateFormat("yyyy-MM-dd HH:mm:ss")
                .parse(startTimeList[selectedStartTime].toString())),
        "end_time": DateFormat('HH:mm:ss').format(
            DateFormat("yyyy-MM-dd HH:mm:ss")
                .parse(endTimeList[selectedEndTime].toString())),
      };
      print(queryParams);
      var response = await http.post(url, body: queryParams);
          if (response.statusCode == 200) {
            var jsonResponse = jsonDecode(response.body);
            addCustomTimeSlot = AddCustomTimeSlot.fromJson(jsonResponse);
            customAddCode = addCustomTimeSlot?.code ?? "";
          } else {
            showToast("Something went wrong !");
          }

      if (customAddCode == "FC_01") {
        showToast("  Validation Error  ");
      } else if (customAddCode == "FC_02") {
        showToast("  Timeslot mismatch  ");
      } else if (customAddCode == "SC_01") {
        getDefaultTimeSlots(fieldID);
        showToast("Timeslot added",isError: false);
      }
    } catch (e) {
      print(e.toString());
    }
    getCustomTimeSlots(fieldID,dateData);
    Navigator.of(context, rootNavigator: true).pop();
    notifyListeners();
  }

  //DELETE custom time slot
  final _urlDeleteCustomTime =
      "${baseUrl}remove_vendor_field_datewise_timeslot";
  DeleteDefaultTimeSlot? deleteCustomTimeSlot;
  String customDeleteCode = "";
  Future<void> deleteCustomTimeSlots(int fieldID,String id, String dateData,BuildContext context) async {

    showDialog(
        context: context,
        builder: (context) => const LoadingDialog(Message: 'Deleting time slot...',)
    );

    try {
      var url = Uri.parse(_urlDeleteCustomTime);
      int? vendorId= await UserSimplePreference.getVendorId();
      int? staffId= await UserSimplePreference.getSelectedStaffId();

      var queryParams = {
        'vendor_id':vendorId,
        'staff_id':staffId.toString(),
        "field_id": fieldID.toString(),
        "date": dateData,
        "id": id};
      var response = await http.post(url, body: queryParams);
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        deleteCustomTimeSlot = DeleteDefaultTimeSlot.fromJson(jsonResponse);
        customDeleteCode = deleteCustomTimeSlot?.code ?? "";
      } else {
        showToast("Something went wrong !");
      }
      if (customDeleteCode == "FC_01") {
        showToast("  Validation Error  ");
      } else if (customDeleteCode == "SC_01") {
        showToast("Timeslot removed",isError: false);
        getDefaultTimeSlots(fieldID);
        getCustomTimeSlots(fieldID,dateData);
      }
    } catch (e) {
    }
    Navigator.of(context, rootNavigator: true).pop();
    isLoading = false;
    notifyListeners();
  }

  //DELETE custom date slot
  final _urlDeleteCustomDate = "${baseUrl}delete_custome_timeslot_date";
  DeleteCustomDate? deleteCustomDate;
  String customDeleteCode2 = "";
  Future<void> deleteCustomDateSlots(int fieldID, String dateData,BuildContext context) async {

    showDialog(
        context: context,
        builder: (context) => const LoadingDialog(Message: 'Deleting time slot...',)
    );

    try {
      var url = Uri.parse(_urlDeleteCustomDate);
      int? staffId= await UserSimplePreference.getSelectedStaffId();
      int? vendorId=await UserSimplePreference.getVendorId();

      var queryParams = {
        "vendor_id" : vendorId.toString(),
        'staff_id': staffId.toString(),
        "field_id": fieldID.toString(),
        "date": dateData,
      };
      var response = await http.post(url, body: queryParams);
          if (response.statusCode == 200) {
            var jsonResponse = jsonDecode(response.body);
            deleteCustomDate = DeleteCustomDate.fromJson(jsonResponse);
            customDeleteCode2 = deleteCustomDate?.code ?? "";
          } else {
            showToast("Something went wrong !");
          }

      if (customDeleteCode2 == "FC_01") {
        showToast("  Validation Error  ");
      }
      else if (customDeleteCode2 == "FC_02") {
        showToast(" Field not found  ");
      }
      else if (customDeleteCode2 == "SC_01") {
        showToast("Timeslot date deleted",isError: false);
        getDefaultTimeSlots(fieldID);
        getCustomTimeSlots(fieldID,dateData);
      }
    } catch (e) {
    }

    Navigator.of(context, rootNavigator: true).pop();
    notifyListeners();

  }



  void removeCustomTimeCategories(int index) {
    customTimeCategories.removeAt(index);
    notifyListeners();
  }
}
