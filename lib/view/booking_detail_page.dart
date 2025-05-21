import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:futsal_arena_vendor/models/booking_detail_model.dart';
import 'package:futsal_arena_vendor/providers/offline_booking_provider.dart';
import 'package:futsal_arena_vendor/services/booking_service.dart';
import 'package:futsal_arena_vendor/utils/shared_preferences.dart';
import 'package:futsal_arena_vendor/view/main_page.dart';
import 'package:futsal_arena_vendor/view/transaction_details_page.dart';
import 'package:intl/intl.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

import '../providers/booking_provider.dart';
import '../utils/constants.dart';
import '../utils/size_config.dart';
import '../widgets/dashed_line.dart';

class BookingDetailPage extends StatefulWidget {
  int? bookingId = -1;

  BookingDetailPage({this.bookingId});

  @override
  State<BookingDetailPage> createState() => _BookingDetailPageState();
}

class _BookingDetailPageState extends State<BookingDetailPage> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      if (widget.bookingId != -1) {
        Provider.of<OfflineBookingProvider>(context, listen: false)
            .setCurrentBookingDetails(widget.bookingId!, context);
      }
    });
    super.initState();
  }

  bool completedVisible = true;

  @override
  Widget build(BuildContext context) {
    final offlineBookingProvider =
        Provider.of<OfflineBookingProvider>(context, listen: true);
    final currentBooking = offlineBookingProvider.currentBookingDetails;

    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark));

    return WillPopScope(
      onWillPop: () async {
        if (offlineBookingProvider.isOfflineBookingGoing) {
          offlineBookingProvider.setIsOfflineBookingGoing();
          Navigator.push(context, MaterialPageRoute(builder: (context) {
            return const MainPage();
          }));
        } else {
          Navigator.pop(context);
        }
        return true;
      },
      child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            leading: IconButton(
                onPressed: () {
                  if (offlineBookingProvider
                      .isOfflineBookingGoing) {
                    offlineBookingProvider
                        .setIsOfflineBookingGoing();
                    offlineBookingProvider
                        .clear(context);
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => const MainPage()),
                          (Route<dynamic> route) => false, // This removes all previous routes
                    );
                  } else {
                    Navigator.pop(context);
                  }
                },
                icon: const Icon(
                    Icons.arrow_back_rounded,
                    color: Color(0xFF232329))),
            title: Align(
              alignment: Alignment.centerLeft,
              child: Text('Booking Details',
                  style: TextStyle(
                      fontSize: 18,
                      color: Color(0xFF232329),
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w700)),
            ),
          ),
          body: SafeArea(
              child: currentBooking == null ||
                      offlineBookingProvider.isBookingLoading
                  ? const Center(
                      child: CircularProgressIndicator(color: primaryOrange),
                    )
                  : SingleChildScrollView(
                      child: Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.only(bottom: 15,top: 5),
                            width: SizeConfig.screenWidth * 0.90,
                            decoration: BoxDecoration(
                              color: bgColor,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 15, horizontal: 20),
                                child: Row(children: [
                                  const ImageIcon(
                                      AssetImage(
                                          "assets/icons/bookingConfirm.png"),
                                      size: 22,
                                      color: primaryOrange),
                                  Text(
                                      '   ${currentBooking.statusMessage ?? currentBooking.status}',
                                      style: const TextStyle(
                                          fontSize: 13,
                                          color: Color(0xFF232329),
                                          fontFamily: 'Poppins',
                                          fontWeight: FontWeight.w500)),
                                ])),
                          ),
                          Container(
                            width: SizeConfig.screenWidth * 0.90,
                            decoration: BoxDecoration(
                                color: bgColor,
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                      offset: const Offset(0, 4),
                                      blurRadius: 5,
                                      spreadRadius: 0,
                                      color: const Color(0xFF323247)
                                          .withOpacity(0.08))
                                ]),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 15, vertical: 15),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                      'Booking ID: ${currentBooking.bookingId}',
                                      style: const TextStyle(
                                          fontSize: 14,
                                          color: Colors.black,
                                          fontFamily: 'Poppins',
                                          fontWeight: FontWeight.w500)),
                                  SizedBox(
                                      height: SizeConfig.screenHeight * 0.01),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                          height:
                                              SizeConfig.screenHeight * 0.14,
                                          width: SizeConfig.screenWidth * 0.35,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              image: DecorationImage(
                                                  image: CachedNetworkImageProvider(
                                                      currentBooking
                                                          .fieldImage),
                                                  fit: BoxFit.cover))),
                                      SizedBox(
                                        height: SizeConfig.screenHeight * 0.14,
                                        width: SizeConfig.screenWidth * 0.4,
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(currentBooking.fieldName,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: const TextStyle(
                                                        fontSize: 16,
                                                        color:
                                                            Color(0xFF232329),
                                                        fontFamily: 'Poppins',
                                                        fontWeight:
                                                            FontWeight.w600)),
                                                SizedBox(
                                                    height: SizeConfig
                                                            .screenHeight *
                                                        0.005),
                                                Text(currentBooking.address,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: const TextStyle(
                                                        fontSize: 12,
                                                        color:
                                                            Color(0xFF606063),
                                                        fontFamily: 'Poppins',
                                                        fontWeight:
                                                            FontWeight.w400)),
                                                SizedBox(
                                                    height: SizeConfig
                                                            .screenHeight *
                                                        0.005),
                                                Text(
                                                    'Rs.${currentBooking.hourlyRate} per hour',
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: const TextStyle(
                                                        fontSize: 14,
                                                        color: primaryOrange,
                                                        fontFamily: 'Poppins',
                                                        fontWeight:
                                                            FontWeight.w700)),
                                              ],
                                            ),
                                            SizedBox(
                                                height:
                                                    SizeConfig.screenHeight *
                                                        0.03),
                                            Align(
                                                alignment:
                                                    Alignment.bottomRight,
                                                child: Text(
                                                    DateFormat(
                                                            'EEE, dd MMM | hh:mm a')
                                                        .format(DateTime.now()),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: const TextStyle(
                                                        fontSize: 11,
                                                        color:
                                                            Color(0xFF6F6F6F),
                                                        fontFamily: 'Poppins',
                                                        fontWeight:
                                                            FontWeight.w500))),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          if (currentBooking.offlineId > 0) ...[
                            const Padding(
                              padding: EdgeInsets.fromLTRB(20, 20, 0, 0),
                              child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text('Offline Booking',
                                      style: TextStyle(
                                          fontSize: 16,
                                          color: Color(0xFF232329),
                                          fontFamily: 'Poppins',
                                          fontWeight: FontWeight.w500))),
                            ),
                            Container(
                              margin: const EdgeInsets.only(top: 10),
                              width: SizeConfig.screenWidth * 0.90,
                              decoration: BoxDecoration(
                                  color: bgColor,
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [
                                    BoxShadow(
                                        offset: const Offset(0, 4),
                                        blurRadius: 1,
                                        spreadRadius: 0,
                                        color: const Color(0xff0000000)
                                            .withOpacity(0.05))
                                  ]),
                              child: Padding(
                                padding: const EdgeInsets.all(15),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                        width: SizeConfig.screenWidth * 0.03),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                            currentBooking
                                                .offlineBooking!.customerName,
                                            style: const TextStyle(
                                                fontSize: 12,
                                                color: Color(0xFF1E1E1E),
                                                fontFamily: 'Poppins',
                                                fontWeight: FontWeight.w600)),
                                        SizedBox(
                                            height: SizeConfig.screenHeight *
                                                0.005),
                                        Text(
                                            currentBooking
                                                .offlineBooking!.teamName,
                                            style: const TextStyle(
                                                fontSize: 10,
                                                color: Color(0xFF606063),
                                                fontFamily: 'Poppins',
                                                fontWeight: FontWeight.w600)),
                                        SizedBox(
                                            height: SizeConfig.screenHeight *
                                                0.005),
                                        Text(
                                            currentBooking
                                                .offlineBooking!.mobileNumber,
                                            style: const TextStyle(
                                                fontSize: 8,
                                                color: Color(0xFF6F6F6F),
                                                fontFamily: 'Poppins',
                                                fontWeight: FontWeight.w400)),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                          if (currentBooking.offlineId <= 0) ...[
                            const Padding(
                              padding: EdgeInsets.fromLTRB(20, 20, 0, 0),
                              child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text('User Team',
                                      style: TextStyle(
                                          fontSize: 16,
                                          color: Color(0xFF232329),
                                          fontFamily: 'Poppins',
                                          fontWeight: FontWeight.w500))),
                            ),
                            Container(
                              margin: const EdgeInsets.only(top: 10),
                              width: SizeConfig.screenWidth * 0.90,
                              decoration: BoxDecoration(
                                  color: bgColor,
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [
                                    BoxShadow(
                                        offset: const Offset(0, 4),
                                        blurRadius: 1,
                                        spreadRadius: 0,
                                        color: const Color(0xff0000000)
                                            .withOpacity(0.05))
                                  ]),
                              child: Stack(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(15),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            CircleAvatar(
                                                radius:
                                                    SizeConfig.screenHeight * 0.035,
                                                backgroundImage: CachedNetworkImageProvider(
                                                    currentBooking.user!.profile)),
                                            SizedBox(
                                                width:
                                                    SizeConfig.screenWidth * 0.03),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(currentBooking.user!.name,
                                                    style: const TextStyle(
                                                        fontSize: 12,
                                                        color: Color(0xFF1E1E1E),
                                                        fontFamily: 'Poppins',
                                                        fontWeight:
                                                            FontWeight.w600)),
                                                SizedBox(
                                                    height:
                                                        SizeConfig.screenHeight *
                                                            0.005),
                                                Text(currentBooking.user!.teamName,
                                                    style: const TextStyle(
                                                        fontSize: 10,
                                                        color: Color(0xFF606063),
                                                        fontFamily: 'Poppins',
                                                        fontWeight:
                                                            FontWeight.w600)),
                                                SizedBox(
                                                    height:
                                                        SizeConfig.screenHeight *
                                                            0.005),
                                                Text(currentBooking.user!.teamCity,
                                                    style: const TextStyle(
                                                        fontSize: 8,
                                                        color: Color(0xFF6F6F6F),
                                                        fontFamily: 'Poppins',
                                                        fontWeight:
                                                            FontWeight.w400)),
                                              ],
                                            ),
                                          ],
                                        ),

                                        if(currentBooking.user!.mobile.isNotEmpty)
                                        Row(
                                          children: [
                                            InkWell(
                                              onTap: (){
                                                Utils.callNumber(currentBooking.user!.mobile);
                                              },
                                              child: Icon(Icons.call,
                                                  color: Color(0xFF383737), size: 18),
                                            ),
                                            SizedBox(
                                                width:
                                                    SizeConfig.screenWidth * 0.03),
                                            InkWell(
                                              onTap: (){
                                                Utils.openUrl("https://wa.me/+91${currentBooking.user!.mobile}");
                                              },
                                              child: Image.asset("assets/icons/whatsapp.png",
                                                  width: 20, height: 20),
                                            )
                                          ],
                                        )
                                      ],
                                    ),
                                  ),

                                  if(currentBooking.winnerTeamId!=-1 && currentBooking.winnerTeamId==currentBooking.user!.id)
                                  Positioned.fill(
                                    child: IgnorePointer(
                                      child: Center(
                                        child: Opacity(
                                          opacity: 0.8, // Adjust transparency
                                          child: Image.asset(
                                            "assets/images/img_winner.png", // Ensure image is added to assets
                                            width: 100,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (currentBooking.isChallenge == 1 && currentBooking.opponent!=null) ...[
                              const Padding(
                                padding: EdgeInsets.fromLTRB(20, 20, 0, 0),
                                child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text('Challenged Team',
                                        style: TextStyle(
                                            fontSize: 16,
                                            color: Color(0xFF232329),
                                            fontFamily: 'Poppins',
                                            fontWeight: FontWeight.w500))),
                              ),


                              Container(
                                margin: const EdgeInsets.only(top: 10),
                                width: SizeConfig.screenWidth * 0.90,
                                decoration: BoxDecoration(
                                    color: bgColor,
                                    borderRadius: BorderRadius.circular(12),
                                    boxShadow: [
                                      BoxShadow(
                                          offset: const Offset(0, 4),
                                          blurRadius: 1,
                                          spreadRadius: 0,
                                          color: const Color(0xff0000000)
                                              .withOpacity(0.05))
                                    ]),
                                child: Stack(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(15),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              CircleAvatar(
                                                radius:
                                                    SizeConfig.screenHeight * 0.035,
                                                backgroundImage: CachedNetworkImageProvider(
                                                    currentBooking
                                                        .opponent!.profile),
                                              ),
                                              SizedBox(
                                                  width: SizeConfig.screenWidth *
                                                      0.03),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                      currentBooking.opponent!.name,
                                                      style: const TextStyle(
                                                          fontSize: 12,
                                                          color: Color(0xFF1E1E1E),
                                                          fontFamily: 'Poppins',
                                                          fontWeight:
                                                              FontWeight.w600)),
                                                  SizedBox(
                                                      height:
                                                          SizeConfig.screenHeight *
                                                              0.005),
                                                  Text(
                                                      currentBooking
                                                          .opponent!.teamName,
                                                      style: const TextStyle(
                                                          fontSize: 10,
                                                          color: Color(0xFF606063),
                                                          fontFamily: 'Poppins',
                                                          fontWeight:
                                                              FontWeight.w600)),
                                                  SizedBox(
                                                      height:
                                                          SizeConfig.screenHeight *
                                                              0.005),
                                                  Text(
                                                      currentBooking
                                                          .opponent!.teamCity,
                                                      style: const TextStyle(
                                                          fontSize: 8,
                                                          color: Color(0xFF6F6F6F),
                                                          fontFamily: 'Poppins',
                                                          fontWeight:
                                                              FontWeight.w400)),
                                                ],
                                              ),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              const Icon(Icons.call,
                                                  color: Color(0xFF383737),
                                                  size: 18),
                                              SizedBox(
                                                  width: SizeConfig.screenWidth *
                                                      0.03),
                                              Image.asset(
                                                  "assets/icons/whatsapp.png",
                                                  width: 20,
                                                  height: 20)
                                            ],
                                          )
                                        ],
                                      ),
                                    ),

                                    if(currentBooking.winnerTeamId!=-1 && currentBooking.winnerTeamId==currentBooking.opponent!.id)
                                      Positioned.fill(
                                        child: IgnorePointer(
                                          child: Center(
                                            child: Opacity(
                                              opacity: 0.8, // Adjust transparency
                                              child: Image.asset(
                                                "assets/images/img_winner.png", // Ensure image is added to assets
                                                width: 100,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ]
                          ],
                          const Padding(
                            padding: EdgeInsets.fromLTRB(20, 20, 0, 0),
                            child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text('Selected Date and Time Slot',
                                    style: TextStyle(
                                        fontSize: 14,
                                        color: Color(0xFF232329),
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.w500))),
                          ),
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
                                      color: const Color(0xFF0C1A4B)
                                          .withOpacity(0.08))
                                ]),
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 25),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                          DateFormat('MMM, yyyy').format(
                                              currentBooking.bookingDate),

                                          // 'May, 2023',
                                          style: const TextStyle(
                                              fontSize: 12,
                                              color: Colors.black,
                                              fontFamily: 'Poppins',
                                              fontWeight: FontWeight.w500)),
                                      SizedBox(
                                          height:
                                              SizeConfig.screenHeight * 0.01),
                                      Container(
                                        padding: const EdgeInsets.fromLTRB(
                                            12, 8, 12, 8),
                                        decoration: BoxDecoration(
                                          color: primaryOrange,
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: Text(
                                            DateFormat('dd EEE').format(
                                                currentBooking.bookingDate),

                                            // '23 Tue',
                                            style: const TextStyle(
                                                fontSize: 13,
                                                color: Colors.white,
                                                fontFamily: 'Poppins',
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Text('Start Time',
                                          style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.black,
                                              fontFamily: 'Poppins',
                                              fontWeight: FontWeight.w500)),
                                      SizedBox(
                                          height:
                                              SizeConfig.screenHeight * 0.01),
                                      Container(
                                        padding: const EdgeInsets.fromLTRB(
                                            12, 8, 12, 8),
                                        decoration: BoxDecoration(
                                          color: primaryOrange,
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: Text(
                                            DateFormat('hh:mm a').format(
                                                currentBooking.startTime),
                                            // '8:00 AM',
                                            style: const TextStyle(
                                                fontSize: 13,
                                                color: Colors.white,
                                                fontFamily: 'Poppins',
                                                fontWeight: FontWeight.w500)),
                                      )
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Text('End Time',
                                          style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.black,
                                              fontFamily: 'Poppins',
                                              fontWeight: FontWeight.w500)),
                                      SizedBox(
                                          height:
                                              SizeConfig.screenHeight * 0.01),
                                      Container(
                                        padding: const EdgeInsets.fromLTRB(
                                            12, 8, 12, 8),
                                        decoration: BoxDecoration(
                                          color: primaryOrange,
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: Text(
                                            DateFormat('hh:mm a')
                                                .format(currentBooking.endTime),

                                            //'9:00 AM',
                                            style: const TextStyle(
                                                fontSize: 13,
                                                color: Colors.white,
                                                fontFamily: 'Poppins',
                                                fontWeight: FontWeight.w500)),
                                      )
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.fromLTRB(20, 20, 0, 10),
                            child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text('Earning Summary',
                                    style: TextStyle(
                                        fontSize: 16,
                                        color: Color(0xFF232329),
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.w500))),
                          ),
                          Container(
                            width: SizeConfig.screenWidth * 0.90,
                            decoration: BoxDecoration(
                                color: bgColor,
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                      offset: const Offset(0, 4),
                                      blurRadius: 5,
                                      spreadRadius: 0,
                                      color: const Color(0xff0c1a4b08)
                                          .withOpacity(0.08))
                                ]),
                            child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 20),
                                child: Column(
                                  children: [
                                    ...List.generate(
                                        currentBooking.earningSummary.length,
                                        (index) {
                                      return Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                              currentBooking
                                                  .earningSummary[index].title,
                                              style: const TextStyle(
                                                  fontSize: 13,
                                                  color: Color(0xFF232329),
                                                  fontFamily: 'Poppins',
                                                  fontWeight: FontWeight.w500)),
                                          Text(
                                              '${currentBooking.earningSummary[index].sumType!='ADD'?"- ":""}₹ ${currentBooking.earningSummary[index].amount}',
                                              style: const TextStyle(
                                                  fontSize: 12,
                                                  color: Color(0xFF232329),
                                                  fontFamily: 'Poppins',
                                                  fontWeight: FontWeight.w400)),
                                        ],
                                      );
                                    }),

                                    // SizedBox(height: SizeConfig.screenHeight * 0.01),
                                    // const Row(
                                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    //   children: [
                                    //     Text('Commission fee',
                                    //         style: TextStyle(
                                    //             fontSize: 13,
                                    //             color: Color(0xFF232329),
                                    //             fontFamily: 'Poppins',
                                    //             fontWeight: FontWeight.w500)),
                                    //     Text('₹ 120',
                                    //         style: TextStyle(
                                    //             fontSize: 12,
                                    //             color: Color(0xFF232329),
                                    //             fontFamily: 'Poppins',
                                    //             fontWeight: FontWeight.w400)),
                                    //   ],
                                    // ),
                                    SizedBox(
                                        height: SizeConfig.screenHeight * 0.02),
                                    SizedBox(
                                      height: 1,
                                      width: double.infinity,
                                      child: CustomPaint(
                                        painter: DashedLinePainter(),
                                      ),
                                    ),
                                    SizedBox(
                                        height: SizeConfig.screenHeight * 0.02),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        const Text('Grand Total',
                                            style: TextStyle(
                                                fontSize: 14,
                                                color: Color(0xFF232329),
                                                fontFamily: 'Poppins',
                                                fontWeight: FontWeight.w600)),
                                        Text('₹ ${currentBooking.earningTotal}',
                                            style: const TextStyle(
                                                fontSize: 14,
                                                color: primaryOrange,
                                                fontFamily: 'Poppins',
                                                fontWeight: FontWeight.bold)),
                                      ],
                                    ),
                                  ],
                                )),
                          ),
                          Container(
                            margin: const EdgeInsets.fromLTRB(0, 20, 0, 10),
                            width: SizeConfig.screenWidth * 0.90,
                            decoration: BoxDecoration(
                              color: bgColor,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(15),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Icon(Icons.credit_card,
                                          color: primaryOrange),
                                      Text('  Payment Methods',
                                          style: TextStyle(
                                              fontSize: 13,
                                              color: Color(0xFF232329),
                                              fontFamily: 'Poppins',
                                              fontWeight: FontWeight.w500)),
                                    ],
                                  ),
                                  Text(currentBooking.transaction!.txnMode,
                                      style: TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF232329),
                                          fontFamily: 'Poppins',
                                          fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                          ),
                          if (currentBooking.transaction != null)
                            Container(
                              margin: const EdgeInsets.fromLTRB(0, 5, 0, 10),
                              width: SizeConfig.screenWidth * 0.90,
                              decoration: BoxDecoration(
                                  color: bgColor,
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [
                                    BoxShadow(
                                        offset: const Offset(0, 4),
                                        blurRadius: 5,
                                        spreadRadius: 0,
                                        color: const Color(0xff0c1a4b08)
                                            .withOpacity(0.08))
                                  ]),
                              child: Padding(
                                padding: const EdgeInsets.all(15),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Transaction Id',
                                        style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.black,
                                            fontFamily: 'Poppins',
                                            fontWeight: FontWeight.w700)),
                                    SizedBox(
                                        height:
                                            SizeConfig.screenHeight * 0.005),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(currentBooking.transaction!.txnId,
                                            style: const TextStyle(
                                                fontSize: 13,
                                                color: Color(0xFF232329),
                                                fontFamily: 'Poppins',
                                                fontWeight: FontWeight.w400)),
                                        GestureDetector(
                                          onTap: () => _copyToClipboard(
                                              currentBooking
                                                  .transaction!.txnId),
                                          child: const Text('COPY',
                                              style: TextStyle(
                                                  fontSize: 11,
                                                  color: primaryOrange,
                                                  fontFamily: 'Poppins',
                                                  fontWeight: FontWeight.w600)),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          GestureDetector(
                            onTap: () {
                              pushScreen(context,
                                  screen: TransactionDetailsPage(
                                      transID: currentBooking.transaction!.id
                                          .toString()),
                                  withNavBar: false);
                            },
                            child: Container(
                              margin: const EdgeInsets.fromLTRB(0, 5, 0, 10),
                              width: SizeConfig.screenWidth * 0.90,
                              decoration: BoxDecoration(
                                color: bgColor,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Padding(
                                padding: EdgeInsets.all(15),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('Transactions Details',
                                        style: TextStyle(
                                            fontSize: 14,
                                            color: primaryOrange,
                                            fontFamily: 'Poppins',
                                            fontWeight: FontWeight.w500)),
                                    ImageIcon(
                                        AssetImage(
                                            "assets/icons/transDetails.png"),
                                        size: 16,
                                        color: primaryOrange),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          if (currentBooking.status == "BOOKED" && UserSimplePreference.checkStaffPermission("MARK_WINNER"))
                            GestureDetector(
                              onTap: () {
                                if(currentBooking.bookingType=='team' && currentBooking.user!=null && currentBooking.opponent!=null){
                                  //Ask the winner via dialog.
                                  showWinnerSelectionDialog(context,currentBooking.id,currentBooking.user,currentBooking.opponent);
                                }else{
                                  BookingService().markBookingPlayCompleted(
                                      currentBooking.id,-1, context).then((value){
                                    Provider.of<OfflineBookingProvider>(context, listen: false)
                                        .setCurrentBookingDetails(widget.bookingId!, context);
                                  });
                                }
                              },
                              child: Container(
                                margin:
                                    const EdgeInsets.fromLTRB(0, 5, 0, 10),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16),
                                width: SizeConfig.screenWidth * 0.90,
                                decoration: BoxDecoration(
                                  color: primaryOrange,
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: const Center(
                                    child: Text('Play completed',
                                        style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.white,
                                            fontFamily: 'Poppins',
                                            fontWeight: FontWeight.w500))),
                              ),
                            ),

                          if((currentBooking.status == "BOOKED" || currentBooking.status=="PARTIAL") && currentBooking.status!="COMPLETED" && currentBooking.status!="CANCELLED" && currentBooking.status!="VENDOR_CANCELLED")
                            GestureDetector(
                              onTap: () {

                              },
                              child: Container(
                                margin:
                                const EdgeInsets.fromLTRB(0, 5, 0, 10),
                                padding:
                                const EdgeInsets.symmetric(vertical: 16),
                                width: SizeConfig.screenWidth * 0.90,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: const Center(
                                    child: Text('Cancel Booking',
                                        style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.black,
                                            fontFamily: 'Poppins',
                                            fontWeight: FontWeight.w500))),
                              ),
                            ),
                        ],
                      ),
                    ))),
    );
  }

  void showWinnerSelectionDialog(BuildContext context,int bookingId,UserModel? user, UserModel? opponent){
    int? selectedTeam;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              backgroundColor: Colors.white,
              title: Text("Select the Winner"),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() => selectedTeam = 0);
                    },
                    child: Container(
                      margin: EdgeInsets.symmetric(vertical: 5,horizontal:5),
                      width: double.infinity,
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: selectedTeam == 0 ? primaryOrange.withValues(alpha: 0.2) : Colors.white,
                        border: Border.all(
                          color: selectedTeam == 0 ? primaryOrange : Colors.grey,
                          width: selectedTeam == 0 ? 2 : 1,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(user!.teamName,
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold)),
                          Text(user.teamCity,
                              style: TextStyle(fontSize: 14, color: Colors.grey),maxLines: 1,),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() => selectedTeam = 1);
                    },
                    child: Container(
                      margin: EdgeInsets.symmetric(vertical: 5,horizontal:5),
                      width: double.infinity,
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: selectedTeam == 1 ? primaryOrange.withValues(alpha: 0.2) : Colors.white,
                        border: Border.all(
                          color: selectedTeam == 1 ? primaryOrange : Colors.grey,
                          width: selectedTeam == 1 ? 2 : 1,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(opponent!.teamName,
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold)),
                          Text(opponent!.teamCity,
                              style: TextStyle(fontSize: 14, color: Colors.grey),maxLines: 1,),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text("Cancel", style: TextStyle(color: Colors.black)),
                ),
                ElevatedButton(
                  onPressed: selectedTeam != null
                      ? () {
                    int winnerTeamId=-1;
                    if(selectedTeam==0){
                      winnerTeamId=user.id;
                    }else{
                      winnerTeamId=opponent.id;
                    }
                    BookingService().markBookingPlayCompleted(
                        bookingId,winnerTeamId, context).then((value){
                      Navigator.pop(context);
                      Provider.of<OfflineBookingProvider>(context, listen: false)
                          .setCurrentBookingDetails(widget.bookingId!, context);
                    });
                  }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryOrange,
                  ),
                  child: Text("Confirm",style: TextStyle(color: Colors.white),),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _copyToClipboard(String text) {
    Clipboard.setData(ClipboardData(text: text));
  }
}
