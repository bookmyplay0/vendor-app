import 'dart:convert';

import 'package:RegisterMyPlayOwner/providers/time_period_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

import '../models/booking_detail_model.dart';
import '../models/booking_model.dart';
import '../services/booking_service.dart';
import '../utils/shared_preferences.dart';
import '../view/confirm_offline_booking_page.dart';

class OfflineBookingProvider extends ChangeNotifier {
  int? currentFieldId;
  DateTime? currentDate;
  DateTime? currentStartTime;
  DateTime? currentEndTime;
  String? currentBookingCustomerName;
  String? currentBookingTeamName;
  String? mobile;
  int? grandTotal;
  List<BillSummaryModel>? currentBillSummary;
  BookingFieldModel? currentField;
  bool isBookingLoading = false;
  //To fetch Timing Grid

  Future<void> fetchBill(BuildContext context) async {
    const apiUrl =
        'https://bookmyplay.in/futsalv2/public/api/get_offline_booking_details';
    if (currentBookingCustomerName == '' ||
        currentBookingTeamName == '' ||
        mobile == '' && context.mounted) {
      isBookingLoading = false;
      notifyListeners();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all the fields'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // try {
    isBookingLoading = true;
    notifyListeners();
    int? vendorId = await UserSimplePreference.getVendorId();
    int? staffId = await UserSimplePreference.getSelectedStaffId();

    final body = {
      'vendor_id': vendorId.toString(),
      'staff_id': staffId.toString(),
      'field_id': currentFieldId,
      'date': DateFormat('yyyy-MM-dd').format(currentDate!),
      'start_time': DateFormat('HH:mm').format(currentStartTime!),
      'end_time': DateFormat('HH:mm').format(currentEndTime!),
    };

    print(body);

    final response = await http.post(Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json'}, body: jsonEncode(body));

    if (response.statusCode == 200) {
      final jsonResponse = jsonDecode(response.body);

      final data = jsonResponse['data'];
      if (data == null ||
          data['grand_total'] == null ||
          data['field'] == null ||
          data['bill_summary'] == null) {
        isBookingLoading = false;
        notifyListeners();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                jsonResponse['message'] ?? 'Failed to fetch booking details.'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      grandTotal = data['grand_total'];

      final fieldData = data['field'];
      currentField = BookingFieldModel.fromJson(fieldData);

      final billSummaryData = data['bill_summary'] as List<dynamic>;

      print("Bill summary");
      print(billSummaryData.first.toString());
      currentBillSummary = billSummaryData
          .map<BillSummaryModel>((item) => BillSummaryModel.fromJson(item))
          .toList();

      notifyListeners();

      if (context.mounted && jsonResponse['code'] == "SC_01") {
        pushScreen(context,
            screen: const ConfirmOfflineBookingPage(), withNavBar: true);
        // clear();
      }
    } else {
      throw Exception('Failed to fetch data');
    }
    isBookingLoading = false;
    notifyListeners();
    // } catch (error) {
    //   isBookingLoading = false;
    //   notifyListeners();
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     SnackBar(
    //       content: Text(
    //         'Please Fill all the details',
    //         style: GoogleFonts.poppins(
    //           fontSize: 14,
    //           color: primaryOrange,
    //           fontWeight: FontWeight.w500,
    //         ),
    //       ),
    //     ),
    //   );
    //   throw Exception(error);
    // }
  }

  BookingDetailsModel? currentBookingDetails;
  Future<void> createOfflineBooking(BuildContext context) async {
    isBookingLoading = true;
    notifyListeners();

    currentBookingDetails = await BookingService().createOfflineBooking(
        fieldId: currentFieldId!,
        date: currentDate!,
        startTime: currentStartTime!,
        endTime: currentEndTime!,
        customerName: currentBookingCustomerName!,
        teamName: currentBookingTeamName!,
        mobileNumber: mobile!,
        grandTotal: grandTotal!,
        billSummary: currentBillSummary!,
        context: context);

    isBookingLoading = false;
    notifyListeners();
  }

  bool isOfflineBookingGoing = false;
  setIsOfflineBookingGoing() {
    isOfflineBookingGoing = !isOfflineBookingGoing;
    notifyListeners();
  }
  //To set the currentBookingDetails using id

  Future<void> setCurrentBookingDetails(int id, BuildContext context) async {
    isBookingLoading = true;
    notifyListeners();
    currentBookingDetails =
        await BookingService().fetchBookingDetails(id.toString());
    isBookingLoading = false;
    notifyListeners();
  }

  //Set isBOokingLoading false
  void setIsBookingLoadingFalse() {
    isBookingLoading = false;
    notifyListeners();
  }

  //to clear
  void clearFields(BuildContext context) {
    currentFieldId = null;
    currentDate = null;
    currentStartTime = DateTime(
        DateTime.now().year, DateTime.now().month, DateTime.now().day, 17, 30);
    currentEndTime = DateTime(
        DateTime.now().year, DateTime.now().month, DateTime.now().day, 18, 30);
    currentBookingCustomerName = null;
    currentBookingTeamName = null;
    mobile = null;
    grandTotal = null;
    currentBillSummary = null;
    currentField = null;
    isBookingLoading = false;
    // timingGrid = null;
    Provider.of<TimePeriodProvider>(context, listen: false).clear();
  }

  //to clear
  void clear(BuildContext context) {
    currentFieldId = null;
    currentDate = null;
    currentStartTime = DateTime(
        DateTime.now().year, DateTime.now().month, DateTime.now().day, 17, 30);
    currentEndTime = DateTime(
        DateTime.now().year, DateTime.now().month, DateTime.now().day, 18, 30);
    currentBookingCustomerName = null;
    currentBookingTeamName = null;
    mobile = null;
    grandTotal = null;
    currentBillSummary = null;
    currentField = null;
    isBookingLoading = false;
    // timingGrid = null;
    currentBookingDetails = null;
    Provider.of<TimePeriodProvider>(context, listen: false).clear();
  }

  void setStartAndEndTime(DateTime? startDate, DateTime? endDate) {
    currentStartTime = startDate;
    currentEndTime = endDate;
    notifyListeners();
  }
}
