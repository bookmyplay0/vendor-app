import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../providers/field_provider.dart';
import '../providers/my_fields_provider.dart';
import '../providers/offline_booking_provider.dart';
import '../providers/time_period_provider.dart';
import '../utils/constants.dart';
import '../utils/size_config.dart';
import '../widgets/new_time_period.dart';
import '../widgets/custom_button.dart';

class OfflineBookingPage extends StatefulWidget {
  const OfflineBookingPage({super.key});

  @override
  State<OfflineBookingPage> createState() => _OfflineBookingPageState();
}

class _OfflineBookingPageState extends State<OfflineBookingPage> {
  int selectedField = 0;
  int selectedDate = 0;
  final dates = List<DateTime>.generate(
      30,
      (i) => DateTime.utc(
            DateTime.now().year,
            DateTime.now().month,
            DateTime.now().day,
          ).add(Duration(days: i)));
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (Provider.of<MyFieldsProvider>(context, listen: false)
          .allFields
          .isNotEmpty) {
        Provider.of<OfflineBookingProvider>(context, listen: false)
            .clear(context);

        Provider.of<OfflineBookingProvider>(context, listen: false)
                .currentFieldId =
            Provider.of<MyFieldsProvider>(context, listen: false)
                .allFields[0]
                .fieldId;

        Provider.of<OfflineBookingProvider>(context, listen: false)
            .currentDate = dates[0];

        Provider.of<TimePeriodProvider>(context, listen: false).fetchTimeSlot(
            dates[0],
            Provider.of<OfflineBookingProvider>(context, listen: false)
                .currentFieldId!);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<OfflineBookingProvider>(context, listen: true);
    final fieldProvider = Provider.of<MyFieldsProvider>(context);
    final timeProvider = Provider.of<TimePeriodProvider>(context, listen: true);
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            title: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Offline Booking',
                style: textStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF1E1E1E),
                ),
              ),
            ),
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 14.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Consumer<FieldProvider>(
                      builder: (context, fieldProviderModel, child) {
                    return fieldProvider.allFields.isEmpty
                        ? const Text('Please make a field before proceeding')
                        : SizedBox(
                            height: getProportionateScreenHeight(110),
                            child: ListView.separated(
                              padding: EdgeInsets.only(left: 8),
                              separatorBuilder: (_, __) => SizedBox(width: 12),
                              shrinkWrap: true,
                              itemCount: fieldProvider.allFields.length,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                final field = fieldProvider.allFields[index];
                                final isSelected = index == selectedField;
                                return GestureDetector(
                                  onTap: () async {
                                    provider.currentFieldId = field.fieldId;
                                    setState(() {
                                      selectedField = index;
                                    });
                                    await timeProvider.fetchTimeSlot(
                                        dates[selectedDate],
                                        provider.currentFieldId!);
                                  },
                                  child: AnimatedScale(
                                    scale: isSelected ? 1.04 : 1.0,
                                    duration: Duration(milliseconds: 180),
                                    child: Stack(
                                      children: [
                                        AnimatedContainer(
                                          duration: Duration(milliseconds: 200),
                                          width:
                                              getProportionateScreenWidth(180),
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 4, horizontal: 12),
                                          decoration: BoxDecoration(
                                            gradient: isSelected
                                                ? LinearGradient(
                                                    colors: [
                                                      primaryOrange,
                                                      primaryOrange
                                                          .withOpacity(0.7),
                                                    ],
                                                    begin: Alignment.topLeft,
                                                    end: Alignment.bottomRight,
                                                  )
                                                : null,
                                            color: isSelected
                                                ? null
                                                : Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(18),
                                            boxShadow: [
                                              if (isSelected)
                                                BoxShadow(
                                                  color: primaryOrange
                                                      .withOpacity(0.18),
                                                  blurRadius: 18,
                                                  offset: Offset(0, 8),
                                                ),
                                              BoxShadow(
                                                color: Colors.black
                                                    .withOpacity(0.04),
                                                blurRadius: 8,
                                                offset: Offset(0, 2),
                                              ),
                                            ],
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                field.fieldName,
                                                style: textStyle(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w700,
                                                  color: isSelected
                                                      ? Colors.white
                                                      : Colors.black87,
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              SizedBox(height: 4),
                                              Row(
                                                children: [
                                                  Icon(Icons.location_on,
                                                      color: isSelected
                                                          ? Colors.white70
                                                          : borderGrey,
                                                      size: 16),
                                                  SizedBox(width: 4),
                                                  Expanded(
                                                    child: Text(
                                                      field.address,
                                                      style: textStyle(
                                                        fontSize: 11,
                                                        color: isSelected
                                                            ? Colors.white70
                                                            : borderGrey,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                      maxLines: 2,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(height: 4),
                                              Row(
                                                children: [
                                                  Image.asset(
                                                    'assets/icons/rupee-symbol.png',
                                                    width: 16,
                                                    height: 16,
                                                    color: isSelected
                                                        ? Colors.white
                                                        : primaryOrange,
                                                  ),
                                                  SizedBox(width: 4),
                                                  Text(
                                                    'Rs.${field.hourlyRate}/hr',
                                                    style: textStyle(
                                                      color: isSelected
                                                          ? Colors.white
                                                          : primaryOrange,
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                  }),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          width: 5,
                          color: primaryOrange,
                          height: SizeConfig.screenHeight * 0.03,
                        ),
                        SizedBox(
                          width: SizeConfig.screenWidth * 0.02,
                        ),
                        Text(
                          'Available Slots',
                          style: textStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black),
                        ),
                        //
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    height: getProportionateScreenHeight(80),
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: List.generate(dates.length, (int index) {
                        return GestureDetector(
                          onTap: () async {
                            provider.currentDate = dates[index];
                            timeProvider.startTime = "";
                            timeProvider.endTime = "";

                            // provider.fetchTimingGrid();
                            setState(() {
                              selectedDate = index;
                            });
                            print(provider.currentFieldId);
                            await timeProvider.fetchTimeSlot(
                                dates[index], provider.currentFieldId!);
                          },
                          child: Card(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: selectedDate == index
                                    ? primaryOrange
                                    : Colors.white,
                              ),
                              width: 60.0,
                              height: 50.0,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    DateFormat('dd').format(dates[index]),
                                    style: textStyle(
                                        fontSize: 16,
                                        color: selectedDate == index
                                            ? Colors.white
                                            : Colors.black),
                                  ),
                                  Text(
                                    DateFormat('EEE').format(dates[index]),
                                    style: textStyle(
                                        fontSize: 12,
                                        color: selectedDate == index
                                            ? Colors.white
                                            : Colors.black),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  SizedBox(
                    height: getProportionateScreenHeight(16),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          width: 5,
                          color: primaryOrange,
                          height: SizeConfig.screenHeight * 0.03,
                        ),
                        SizedBox(
                          width: SizeConfig.screenWidth * 0.02,
                        ),
                        Text(
                          'Select Time Period',
                          style: textStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // const TimePeriod(),
                  provider.currentDate == null || provider.currentFieldId == -1
                      ? const Text('Please select a field and a date.')
                      : NewTimePeriod(
                          date: provider.currentDate!,
                          fieldId: provider.currentFieldId!,
                        ),
                  SizedBox(
                    height: getProportionateScreenHeight(16),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0, bottom: 8.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          width: 5,
                          color: primaryOrange,
                          height: SizeConfig.screenHeight * 0.03,
                        ),
                        SizedBox(
                          width: SizeConfig.screenWidth * 0.02,
                        ),
                        Text(
                          'Customer Details',
                          style: textStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Card(
                    elevation: 1,
                    margin:
                        EdgeInsets.only(top: 8, bottom: 0, left: 0, right: 0),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                    color: Color(0xFFFCFCFC),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildInputField(
                            label: 'Customer Name',
                            icon: Icons.person,
                            onChanged: (value) =>
                                provider.currentBookingCustomerName = value,
                            initialValue: provider.currentBookingCustomerName,
                          ),
                          SizedBox(height: 22),
                          _buildInputField(
                            label: 'Team Name',
                            icon: Icons.group,
                            onChanged: (value) =>
                                provider.currentBookingTeamName = value,
                            initialValue: provider.currentBookingTeamName,
                          ),
                          SizedBox(height: 22),
                          _buildInputField(
                            label: 'Mobile Number',
                            icon: Icons.phone,
                            keyboardType: TextInputType.phone,
                            onChanged: (value) => provider.mobile = value,
                            initialValue: provider.mobile,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: getProportionateScreenHeight(20)),
                  CustomButton(
                    text: provider.isBookingLoading
                        ? 'Processing...'
                        : 'CONFIRM BOOKING',
                    hasBackground: true,
                    isBordered: false,
                    isLoading: provider.isBookingLoading,
                    textStyle: textStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      letterSpacing: 1.1,
                    ),
                    onButtonClicked: () {
                      if (provider.isBookingLoading) return;
                      if (timeProvider.startTime.isNotEmpty &&
                          timeProvider.endTime.isNotEmpty) {
                        provider.setStartAndEndTime(
                          convertTimeToDateTime(
                              dates[selectedDate], timeProvider.startTime),
                          convertTimeToDateTime(
                              dates[selectedDate], timeProvider.endTime),
                        );
                      }
                      if (provider.currentFieldId == null) {
                        Fluttertoast.showToast(msg: 'Please select a field');
                        return;
                      }
                      if (provider.currentDate == null) {
                        Fluttertoast.showToast(msg: 'Please select a date');
                        return;
                      }
                      if (provider.currentStartTime == null ||
                          timeProvider.startTime.isEmpty) {
                        Fluttertoast.showToast(msg: 'Please select time');
                        return;
                      }
                      if (provider.currentEndTime == null ||
                          timeProvider.endTime.isEmpty) {
                        Fluttertoast.showToast(msg: 'Please select time');
                        return;
                      }
                      if (provider.currentBookingCustomerName == null ||
                          provider.currentBookingCustomerName == '') {
                        Fluttertoast.showToast(msg: 'Please enter a name ');
                        return;
                      }
                      if (provider.currentBookingTeamName == null ||
                          provider.currentBookingTeamName == '') {
                        Fluttertoast.showToast(
                            msg: 'Please enter a team name ');
                        return;
                      }
                      if (provider.mobile == null ||
                          provider.mobile == '' ||
                          provider.mobile?.length != 10) {
                        Fluttertoast.showToast(
                            msg: 'Please enter valid mobile number ');
                        return;
                      }
                      provider.fetchBill(context);
                    },
                  ),
                  SizedBox(height: getProportionateScreenHeight(24)),
                ],
              ),
            ),
          )),
    );
  }

  Widget _buildInputField({
    required String label,
    required IconData icon,
    String? initialValue,
    TextInputType keyboardType = TextInputType.text,
    required Function(String) onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextFormField(
        initialValue: initialValue,
        onChanged: onChanged,
        keyboardType: keyboardType,
        style: textStyle(
            fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black87),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.grey[400]),
          labelText: label,
          labelStyle:
              textStyle(fontWeight: FontWeight.w600, color: Colors.black87),
          floatingLabelStyle:
              textStyle(fontWeight: FontWeight.w700, color: primaryOrange),
          filled: true,
          fillColor: Color(0xFFF7F7F9),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: primaryOrange, width: 1.5),
          ),
          contentPadding: EdgeInsets.symmetric(vertical: 18, horizontal: 16),
        ),
      ),
    );
  }
}

DateTime convertTimeToDateTime(DateTime date, String time) {
  String dateString =
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')} $time';
  return DateTime.parse(dateString);
}
