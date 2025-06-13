import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../providers/booking_provider.dart';
import '../providers/offline_booking_provider.dart';
import '../utils/constants.dart';
import '../utils/shared_preferences.dart';
import '../utils/size_config.dart';

class ConfirmOfflineBookingPage extends StatefulWidget {
  const ConfirmOfflineBookingPage({super.key});

  @override
  State<ConfirmOfflineBookingPage> createState() =>
      _ConfirmOfflineBookingPageState();
}

class _ConfirmOfflineBookingPageState extends State<ConfirmOfflineBookingPage> {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<OfflineBookingProvider>(context, listen: true);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Confirm Offline Booking',
          style: GoogleFonts.poppins(
              fontSize: 16, color: Colors.black, fontWeight: FontWeight.w700),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black,
          ),
        ),
      ),
      body: provider.currentField == null
          ? const Center(child: CircularProgressIndicator(color: primaryOrange))
          : SingleChildScrollView(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.only(
                          top: 0, bottom: 10),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                                offset: const Offset(0, 4),
                                blurRadius: 5,
                                spreadRadius: 0,
                                color:
                                    const Color(0xFF323247).withOpacity(0.08))
                          ]),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                  height: SizeConfig.screenHeight * 0.12,
                                  width: SizeConfig.screenWidth * 0.4,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      image: DecorationImage(
                                          image: CachedNetworkImageProvider(
                                            provider.currentField!.fieldImage,
                                          ),
                                          fit: BoxFit.cover))),
                              SizedBox(
                                width: SizeConfig.screenWidth * 0.05,
                              ),
                              SizedBox(
                                height: SizeConfig.screenHeight * 0.12,
                                width: SizeConfig.screenWidth * 0.4,
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(provider.currentField!.fieldName,
                                            overflow: TextOverflow.ellipsis,
                                            style: GoogleFonts.poppins(
                                                fontSize: 16,
                                                color: const Color(0xFF232329),
                                                fontWeight: FontWeight.w600)),
                                        SizedBox(
                                            height: SizeConfig.screenHeight *
                                                0.005),
                                        Text(provider.currentField!.address,
                                            overflow: TextOverflow.ellipsis,
                                            style: GoogleFonts.poppins(
                                                fontSize: 12,
                                                color: const Color(0xFF606063),
                                                fontWeight: FontWeight.w400)),
                                        SizedBox(
                                            height: SizeConfig.screenHeight *
                                                0.005),
                                        Text(
                                            'Rs.${provider.currentField!.hourlyRate} per hour',
                                            overflow: TextOverflow.ellipsis,
                                            style: GoogleFonts.poppins(
                                                fontSize: 14,
                                                color: primaryOrange,
                                                fontWeight: FontWeight.w700)),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Align(
                        alignment: Alignment.centerLeft,
                        child: Text('Selected Date and Time Slot',
                            style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: const Color(0xFF232329),
                                fontWeight: FontWeight.w500))),
                    Container(
                      height: SizeConfig.screenHeight * 0.12,
                      width: SizeConfig.screenWidth * 0.90,
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                          color: bgColor,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                                offset: const Offset(0, 4),
                                blurRadius: 5,
                                spreadRadius: 0,
                                color:
                                    const Color(0xFF0C1A4B).withOpacity(0.08))
                          ]),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 25),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                    DateFormat('MMM, yyyy')
                                        .format(provider.currentDate!),
                                    style: GoogleFonts.poppins(
                                        fontSize: 12,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500)),
                                SizedBox(
                                    height: SizeConfig.screenHeight * 0.01),
                                Container(
                                  padding:
                                      const EdgeInsets.fromLTRB(12, 8, 12, 8),
                                  decoration: BoxDecoration(
                                    color: primaryOrange,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                      DateFormat('dd EEE')
                                          .format(provider.currentDate!),
                                      style: GoogleFonts.poppins(
                                          fontSize: 13,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w500)),
                                )
                              ],
                            ),
                            const VerticalDivider(
                              thickness: 2,
                              color: Color(0xFFDBDBDB),
                              indent: 10,
                              endIndent: 10,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text('Start Time',
                                    style: GoogleFonts.poppins(
                                        fontSize: 12,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500)),
                                SizedBox(
                                    height: SizeConfig.screenHeight * 0.01),
                                Container(
                                  padding:
                                      const EdgeInsets.fromLTRB(12, 8, 12, 8),
                                  decoration: BoxDecoration(
                                    color: primaryOrange,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                      DateFormat('hh:mm a')
                                          .format(provider.currentStartTime!),
                                      style: GoogleFonts.poppins(
                                          fontSize: 13,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w500)),
                                )
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text('End Time',
                                    style: GoogleFonts.poppins(
                                        fontSize: 12,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500)),
                                SizedBox(
                                    height: SizeConfig.screenHeight * 0.01),
                                Container(
                                  padding:
                                      const EdgeInsets.fromLTRB(12, 8, 12, 8),
                                  decoration: BoxDecoration(
                                    color: primaryOrange,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                      DateFormat('hh:mm a')
                                          .format(provider.currentEndTime!),
                                      style: GoogleFonts.poppins(
                                          fontSize: 13,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w500)),
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                    Text(
                      'Customer Details',
                      style: GoogleFonts.poppins(
                        color: const Color(0xFF1E1E1E),
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(
                      height: getProportionateScreenHeight(14),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              provider.currentBookingCustomerName!,
                              style: GoogleFonts.poppins(
                                color: const Color(0xFFF15025),
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              provider.currentBookingTeamName!,
                              style: GoogleFonts.poppins(
                                color: const Color(0xFF333333),
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            Text(
                              provider.mobile!,
                              style: GoogleFonts.poppins(
                                color: const Color(0xFF898A8D),
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                              ),
                            )
                          ],
                        ),
                        TextButton.icon(
                            onPressed: () {
                              provider.setIsBookingLoadingFalse();
                              Navigator.pop(context);
                            },
                            icon: const Icon(
                              Icons.edit,
                              size: 14,
                              color: Color(0xFF898A8D),
                            ),
                            label: Text(
                              'Edit',
                              style: GoogleFonts.poppins(
                                  color: const Color(0xFF898A8D),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  decoration: TextDecoration.underline),
                            ))
                      ],
                    ),
                    SizedBox(
                      height: getProportionateScreenHeight(14),
                    ),
                    Text(
                      'Earning Summary',
                      style: GoogleFonts.poppins(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(
                      height: getProportionateScreenHeight(8),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFF7F7F7),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ...List.generate(provider.currentBillSummary!.length,
                              (index) {
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  provider.currentBillSummary![index].title,
                                  style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400),
                                ),
                                Text(
                                  'Rs${provider.currentBillSummary![index].amount}',
                                  style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400),
                                ),
                              ],
                            );
                          }),

                          // SizedBox(
                          //   height: SizeConfig.screenHeight * 0.01,
                          // ),
                          // Row(
                          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //   children: [
                          //     Text(
                          //       'Convenience Fee',
                          //       style: GoogleFonts.poppins(
                          //           fontSize: 12, fontWeight: FontWeight.w400),
                          //     ),
                          //     Text(
                          //       'Rs120',
                          //       style: GoogleFonts.poppins(
                          //           fontSize: 12, fontWeight: FontWeight.w400),
                          //     ),
                          //   ],
                          // ),
                          SizedBox(
                            height: SizeConfig.screenHeight * 0.02,
                          ),
                          const DottedLine(dashColor: primaryOrange),
                          SizedBox(
                            height: SizeConfig.screenHeight * 0.02,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Grand Total',
                                style: GoogleFonts.poppins(
                                    fontSize: 14, fontWeight: FontWeight.w600),
                              ),
                              Text(
                                '₹${provider.grandTotal}',
                                style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: primaryOrange),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.fromLTRB(0, 20, 0, 10),
                      width: SizeConfig.screenWidth * 0.90,
                      decoration: BoxDecoration(
                        color: bgColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.credit_card,
                                    color: primaryOrange),
                                Text('  Payment Methods',
                                    style: GoogleFonts.poppins(
                                        fontSize: 13,
                                        color: const Color(0xFF232329),
                                        fontWeight: FontWeight.w500)),
                              ],
                            ),
                            Text('Cash',
                                style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: const Color(0xFF232329),
                                    fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 100,
                    )
                  ],
                ),
              ),
            ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(8.0),
        child: provider.isBookingLoading == true
            ? const CircularProgressIndicator(
                color: primaryOrange,
              )
            : ElevatedButton(
                onPressed: () async {
                  provider.setIsOfflineBookingGoing();
                  provider.createOfflineBooking(context).then((value) async {
                    // print(provider.currentBookingDetails!.id);
                    // int? vendorId = UserSimplePreference.getVendorId();

                    // Provider.of<BookingProvider>(context, listen: false)
                    //     .getBookingDetails(vendorId.toString(),
                    //     provider.currentBookingDetails!.id.toString()).then((value){
                    //
                    // }).onError((error,stack){
                    //   showToast(error.toString(),isError:true);
                    //   Navigator.of(context).pop();
                    // });
                    provider.clearFields(context);
                    return null;
                  });
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: primaryOrange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'CONFIRM BOOKING',
                      style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 12),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
