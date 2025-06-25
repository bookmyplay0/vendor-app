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
              fontSize: 18, color: Colors.black, fontWeight: FontWeight.w700),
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
                    Card(
                      elevation: 1,
                      margin: const EdgeInsets.only(bottom: 18),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                      color: Color(0xFFFCFCFC),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: CachedNetworkImage(
                                imageUrl: provider.currentField!.fieldImage,
                                width: 90,
                                height: 70,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(provider.currentField!.fieldName,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.poppins(
                                          fontSize: 16,
                                          color: const Color(0xFF232329),
                                          fontWeight: FontWeight.w600)),
                                  SizedBox(height: 4),
                                  Text(provider.currentField!.address,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.poppins(
                                          fontSize: 12,
                                          color: const Color(0xFF606063),
                                          fontWeight: FontWeight.w400)),
                                  SizedBox(height: 4),
                                  Text(
                                      'Rs.${provider.currentField!.hourlyRate} per hour',
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.poppins(
                                          fontSize: 14,
                                          color: primaryOrange,
                                          fontWeight: FontWeight.w700)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Card(
                      elevation: 0,
                      margin: const EdgeInsets.only(bottom: 18),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                      color: Color(0xFFF7F7F7),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Date',
                                    style: GoogleFonts.poppins(
                                        fontSize: 12,
                                        color: Colors.black54,
                                        fontWeight: FontWeight.w500)),
                                SizedBox(height: 6),
                                Text(
                                    DateFormat('dd MMM, yyyy')
                                        .format(provider.currentDate!),
                                    style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600)),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Start Time',
                                    style: GoogleFonts.poppins(
                                        fontSize: 12,
                                        color: Colors.black54,
                                        fontWeight: FontWeight.w500)),
                                SizedBox(height: 6),
                                Text(
                                    DateFormat('hh:mm a')
                                        .format(provider.currentStartTime!),
                                    style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600)),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('End Time',
                                    style: GoogleFonts.poppins(
                                        fontSize: 12,
                                        color: Colors.black54,
                                        fontWeight: FontWeight.w500)),
                                SizedBox(height: 6),
                                Text(
                                    DateFormat('hh:mm a')
                                        .format(provider.currentEndTime!),
                                    style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            width: 5,
                            color: primaryOrange,
                            height: 22,
                          ),
                          SizedBox(width: 8),
                          Text('Customer Details',
                              style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black)),
                          Spacer(),
                          IconButton(
                            icon: Icon(Icons.edit,
                                size: 18, color: Color(0xFF898A8D)),
                            onPressed: () {
                              provider.setIsBookingLoadingFalse();
                              Navigator.pop(context);
                            },
                          ),
                        ],
                      ),
                    ),
                    Card(
                      elevation: 0,
                      margin: const EdgeInsets.only(bottom: 18),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                      color: Color(0xFFF7F7F7),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(provider.currentBookingCustomerName!,
                                style: GoogleFonts.poppins(
                                    color: primaryOrange,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600)),
                            SizedBox(height: 2),
                            Text(provider.currentBookingTeamName!,
                                style: GoogleFonts.poppins(
                                    color: const Color(0xFF333333),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400)),
                            SizedBox(height: 2),
                            Text(provider.mobile!,
                                style: GoogleFonts.poppins(
                                    color: const Color(0xFF898A8D),
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400)),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            width: 5,
                            color: primaryOrange,
                            height: 22,
                          ),
                          SizedBox(width: 8),
                          Text('Earning Summary',
                              style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black)),
                        ],
                      ),
                    ),
                    Card(
                      elevation: 0,
                      margin: const EdgeInsets.only(bottom: 18),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                      color: Color(0xFFF7F7F7),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 16),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ...List.generate(
                                provider.currentBillSummary!.length, (index) {
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 2.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                        provider
                                            .currentBillSummary![index].title,
                                        style: GoogleFonts.poppins(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400)),
                                    Text(
                                        'Rs${provider.currentBillSummary![index].amount}',
                                        style: GoogleFonts.poppins(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400)),
                                  ],
                                ),
                              );
                            }),
                            SizedBox(height: 10),
                            const DottedLine(dashColor: primaryOrange),
                            SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Grand Total',
                                    style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600)),
                                Text('₹${provider.grandTotal}',
                                    style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: primaryOrange)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            width: 5,
                            color: primaryOrange,
                            height: 22,
                          ),
                          SizedBox(width: 8),
                          Text('Payment Method',
                              style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black)),
                        ],
                      ),
                    ),
                    Card(
                      elevation: 0,
                      margin: const EdgeInsets.only(bottom: 18),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                      color: Color(0xFFF7F7F7),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.credit_card,
                                    color: primaryOrange),
                                Text('  Cash',
                                    style: GoogleFonts.poppins(
                                        fontSize: 13,
                                        color: Color(0xFF232329),
                                        fontWeight: FontWeight.w500)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    provider.isBookingLoading == true
                        ? const Center(
                            child:
                                CircularProgressIndicator(color: primaryOrange))
                        : SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () async {
                                provider.setIsOfflineBookingGoing();
                                provider
                                    .createOfflineBooking(context)
                                    .then((value) async {
                                  provider.clearFields(context);
                                  return null;
                                });
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: primaryOrange,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 18),
                              ),
                              child: Text(
                                'CONFIRM BOOKING',
                                style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 15,
                                    letterSpacing: 1.1),
                              ),
                            ),
                          ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
    );
  }
}
