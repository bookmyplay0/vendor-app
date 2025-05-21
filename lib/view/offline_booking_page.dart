import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:futsal_arena_vendor/providers/field_provider.dart';
import 'package:futsal_arena_vendor/providers/my_fields_provider.dart';
import 'package:futsal_arena_vendor/providers/offline_booking_provider.dart';
import 'package:futsal_arena_vendor/providers/time_period_provider.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';
import 'package:futsal_arena_vendor/utils/size_config.dart';
import 'package:futsal_arena_vendor/widgets/new_time_period.dart';
import 'package:futsal_arena_vendor/widgets/time_period_new.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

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
      if(Provider.of<MyFieldsProvider>(context,
          listen: false).allFields.isNotEmpty){
        Provider.of<OfflineBookingProvider>(context,
            listen: false).clear(context);

        Provider.of<OfflineBookingProvider>(context,
            listen: false)
            .currentFieldId = Provider.of<MyFieldsProvider>(
            context,
            listen: false)
            .allFields[0]
            .fieldId;

        Provider.of<OfflineBookingProvider>(context,
            listen: false)
            .currentDate =dates[0];

        Provider.of<TimePeriodProvider>(context, listen: false).fetchTimeSlot(
            dates[0], Provider.of<OfflineBookingProvider>(context, listen: false).currentFieldId!);
      }
    });

  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<OfflineBookingProvider>(context, listen: true);
    final fieldProvider = Provider.of<MyFieldsProvider>(context);
    final timeProvider = Provider.of<TimePeriodProvider>(context, listen: true);
    return GestureDetector(
      onTap: (){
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
                style: GoogleFonts.poppins(
                  color: const Color(0xFF1E1E1E),
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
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
              SizedBox(
                height: getProportionateScreenHeight(50),
              ),
              Consumer<FieldProvider>(
                  builder: (context, fieldProviderModel, child) {
                return fieldProvider.allFields.isEmpty
                    ? const Text('Please make a field before proceeding')
                    : SizedBox(
                        height: getProportionateScreenHeight(136),
                        child: ListView.builder(
                            shrinkWrap: true,
                            itemCount: fieldProvider.allFields.length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () async {
                                  print("Gesture detected at here");
                                  provider.currentFieldId =
                                      fieldProvider.allFields[index].fieldId;
                                  setState(() {
                                    selectedField = index;
                                  });
                                  await timeProvider.fetchTimeSlot(
                                      dates[index], provider.currentFieldId!);
                                },
                                child: Container(
                                  width: getProportionateScreenWidth(160),
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 14, vertical: 16),
                                  alignment: Alignment.centerLeft,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 14, vertical: 16),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: index==selectedField?primaryOrange.withOpacity(0.05):Colors.white,
                                    border: index == selectedField
                                        ? Border.all(
                                            color: primaryOrange,
                                            width: 1)
                                        : Border.all(color: borderGrey,width: 1),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        fieldProvider.allFields[index].fieldName,
                                        style: GoogleFonts.poppins(
                                          color: const Color(0xFF606063),
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      Text(
                                        fieldProvider.allFields[index].address,
                                        maxLines: 3,
                                        style: GoogleFonts.poppins(
                                          color: const Color(0xFF606063),
                                          fontSize: 8,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(height: 5,),
                                      Text(
                                        'Rs.${fieldProvider.allFields[index].hourlyRate}/hr',
                                        style: GoogleFonts.poppins(
                                          color: const Color(0xFFF15025),
                                          fontSize: 8,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              );
                            }),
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
                      style: GoogleFonts.poppins(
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
                                style: GoogleFonts.poppins(
                                    fontSize: 16,
                                    color: selectedDate == index
                                        ? Colors.white
                                        : Colors.black),
                              ),
                              Text(
                                DateFormat('EEE').format(dates[index]),
                                style: GoogleFonts.poppins(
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
              Center(
                child: Text(
                  'Select Time Period',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Colors.transparent, // Step 2 SEE HERE
                    shadows: [
                      const Shadow(offset: Offset(0, -10), color: Colors.black)
                    ], // Step 3 SEE HERE
                    decoration: TextDecoration.underline,
                    decorationThickness: 5,
                    decorationColor: primaryOrange,
                  ),
                ),
              ),
              // const TimePeriod(),
              provider.currentDate == null || provider.currentFieldId == -1
                  ? const Text('Please select a field and a date.')
                  : NewTimePeriod(
                      date: provider.currentDate!,
                      fieldId: provider.currentFieldId!,
                    ),
              const Divider(
                color: Colors.black,
                indent: 16,
                endIndent: 16,
                thickness: 1,
              ),
              SizedBox(
                height: getProportionateScreenHeight(16),
              ),
              Text(
                'Customer Details',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(
                height: 8,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: const Color(0xFFF7F7F7),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'Customer Name ',
                            style: GoogleFonts.lora(
                              color: const Color(0xFF333333),
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextSpan(
                            text: '*',
                            style: GoogleFonts.lora(
                              color: const Color(0xFFFF0000),
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    TextField(
                      cursorColor: Colors.black,
                      onChanged: (value) {
                        provider.currentBookingCustomerName = value;
                      },
                      decoration: InputDecoration(
                          contentPadding: const EdgeInsets.only(left: 10),
                          enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                              borderSide: BorderSide.none),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                              borderSide: const BorderSide(color: primaryOrange)),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5)),
                          filled: true,
                          fillColor: Colors.white),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'Team Name',
                            style: GoogleFonts.lora(
                              color: const Color(0xFF333333),
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextSpan(
                            text: '*',
                            style: GoogleFonts.lora(
                              color: const Color(0xFFFF0000),
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    TextField(
                      cursorColor: Colors.black,
                      onChanged: (value) {
                        provider.currentBookingTeamName = value;
                      },
                      decoration: InputDecoration(
                          contentPadding: const EdgeInsets.only(left: 10),
                          enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                              borderSide: BorderSide.none),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                              borderSide: const BorderSide(color: primaryOrange)),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5)),
                          filled: true,
                          fillColor: Colors.white),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'Mobile Number ',
                            style: GoogleFonts.lora(
                              color: const Color(0xFF333333),
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextSpan(
                            text: '*',
                            style: GoogleFonts.lora(
                              color: const Color(0xFFFF0000),
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    TextField(
                      cursorColor: Colors.black,
                      onChanged: (value) {
                        provider.mobile = value;
                      },
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.only(left: 10),
                        enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                            borderSide: BorderSide.none),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                            borderSide: const BorderSide(color: primaryOrange)),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5)),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(
                height: getProportionateScreenHeight(16),
              ),
              provider.isBookingLoading
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: primaryOrange,
                      ),
                    )
                  : GestureDetector(
                      onTap: () {
                        if (timeProvider.startTime.isNotEmpty &&
                            timeProvider.endTime.isNotEmpty) {
                          provider.setStartAndEndTime(
                              convertTimeToDateTime(
                                  dates[selectedDate], timeProvider.startTime),
                              convertTimeToDateTime(
                                  dates[selectedDate], timeProvider.endTime));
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
                          Fluttertoast.showToast(
                              msg: 'Please select time');
                          return;
                        }
                        if (provider.currentEndTime == null ||
                            timeProvider.endTime.isEmpty) {
                          Fluttertoast.showToast(
                              msg: 'Please select time');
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

                        provider.fetchBill(context).then((value) {
                          // timeProvider.clear();
                        });
                      },
                      child: Container(
                        alignment: Alignment.center,
                        padding: EdgeInsets.symmetric(
                            vertical: getProportionateScreenHeight(10)),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: primaryOrange,
                        ),
                        child: Text(
                          'CONFIRM BOOKING',
                          style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 12),
                        ),
                      ),
                    ),
              SizedBox(
                height: getProportionateScreenHeight(16),
              ),
            ],
          ),
        ),
      )),
    );
  }
}

DateTime convertTimeToDateTime(DateTime date, String time) {
  String dateString =
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')} $time';
  return DateTime.parse(dateString);
}
