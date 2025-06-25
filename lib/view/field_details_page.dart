import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';
import '../providers/add_field_provider.dart';
import '../providers/my_fields_provider.dart';
import '../providers/time_period_provider.dart';
import '../utils/shared_preferences.dart';
import '../utils/size_config.dart';
import '../utils/constants.dart';
import 'package:intl/intl.dart';

import '../widgets/amenities_chip.dart';
import '../widgets/new_time_period.dart';
import '../widgets/playing_status.dart';
import 'booking_detail_page.dart';
import 'edit_field_page.dart';
import 'manage_timeslot_page.dart';

class FieldDetailsPage extends StatefulWidget {
  const FieldDetailsPage({super.key});

  @override
  State<FieldDetailsPage> createState() => _FieldDetailsPageState();
}

class _FieldDetailsPageState extends State<FieldDetailsPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool isActive = false;
  AnimatedContainer _buildPageIndicator({int? index}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        color: index == _currentPage ? primaryOrange : Colors.grey.shade300,
      ),
      margin: const EdgeInsets.only(right: 5),
      height: 5,
      curve: Curves.easeIn,
      width: _currentPage == index ? 10 : 5,
    );
  }

  // final List<String> images = [
  //   'https://s3-alpha-sig.figma.com/img/ac54/0227/14b59a596d41bcbad511752a1330b6a6?Expires=1688342400&Signature=merEWKJfpBQbERUjHWiNotlj8Eg2wNkQiElwrhofTUgtC8MkqUojiWRU5njPpek9Q4HQVZLI-CPD9T9YSP6xK1p0whJSP0LMsXTw8IA0bIaF5ILk4AbeAyd1WU-sfM8G3F5LHA5FxQ08nssOzgcr4uZG0WohtcAEYRtkF0WQcUaOuaqGd8~r4Yp5HDDOmgrMHAA9jJ4su2aQFE0DDVIYKv~6Dzj5TqXqdya2rKqkKaJmygvzHxKwLZVSghBd9qj-DszD7wly~l3cOPrZUbt47jmSzMgHCYuhhce1h4CWpLWS5jUK7oxsg5zyLO7HTZP1vP5-y5L7GEa85VONX-7qYw__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
  //   'https://s3-alpha-sig.figma.com/img/3cee/88f5/69ebcf1bb82408a74492362a823c97cf?Expires=1688342400&Signature=LM6LwWwnSJtrpsYpdtPIUZszMqhPEsXZDeS5BgZGMpPWqzMb-3r92d0J3Cq0HWI3s02IfI9Rpmx41aE489K3QiAxqi~4D4y6H4MsxyAKuUVetacyW32WOepdUh7pZAA9BZlPYvE3mFn-0nreUUoj6FctUrEONTElCVSZ~EoZEHJ-wdC3c1iP7ZMOzbDrYWDCEdarz90IFf0OcUwbF~2aacyeAq7uKvSH2PteodKL5IqL-xYxpSMOlgqNrCqbpzhTCT9NaGuUbCUdNW2osIjLHcPXP8St71IBi3MuWhCRdJZZ97DbUYeAkcG0JY-3Ivr-qPRCmeTD-Vgn2K~oN5XjMA__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
  //   'https://s3-alpha-sig.figma.com/img/ac54/0227/14b59a596d41bcbad511752a1330b6a6?Expires=1688342400&Signature=merEWKJfpBQbERUjHWiNotlj8Eg2wNkQiElwrhofTUgtC8MkqUojiWRU5njPpek9Q4HQVZLI-CPD9T9YSP6xK1p0whJSP0LMsXTw8IA0bIaF5ILk4AbeAyd1WU-sfM8G3F5LHA5FxQ08nssOzgcr4uZG0WohtcAEYRtkF0WQcUaOuaqGd8~r4Yp5HDDOmgrMHAA9jJ4su2aQFE0DDVIYKv~6Dzj5TqXqdya2rKqkKaJmygvzHxKwLZVSghBd9qj-DszD7wly~l3cOPrZUbt47jmSzMgHCYuhhce1h4CWpLWS5jUK7oxsg5zyLO7HTZP1vP5-y5L7GEa85VONX-7qYw__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4'
  // ];
  int selectedDate = 0;
  final dates = List<DateTime>.generate(
      30,
      (i) => DateTime.utc(
            DateTime.now().year,
            DateTime.now().month,
            DateTime.now().day,
          ).add(Duration(days: i)));

  final Map<String, Icon> icons = {
    "Parking": const Icon(
      Icons.local_parking_sharp,
      color: secondaryGrey,
    ),
    "Drinking Water": const Icon(
      Icons.local_drink_outlined,
      color: secondaryGrey,
    ),
    "Washrooms": const Icon(
      Icons.shower,
      color: secondaryGrey,
    ),
    "Equipment": const Icon(
      Icons.sports_cricket,
      color: secondaryGrey,
    ),
    'Changing Room': const Icon(
      Icons.meeting_room_outlined,
      color: secondaryGrey,
    ),
    'Seating Lounge': const Icon(
      Icons.chair,
      color: secondaryGrey,
    ),
  };

  // List<DateTime> slots = [];
  // List<String> timeIntervals = [
  //   "10:00AM-11:30AM",
  //   "11:30AM-4:00PM",
  //   "4:00PM-6:00PM",
  //   "6:00PM-12:00AM",
  //   "12:00AM-10:00AM"
  // ];
  //Function to calculate difference between DateTime.now() and a given date in minutes
  int differenceInMinutes(DateTime date) {
    return date.difference(DateTime.now()).inMinutes;
  }

  void deleteFieldDialog(int fieldId) {
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            insetPadding: const EdgeInsets.symmetric(horizontal: 20),
            backgroundColor: Colors.white,
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(20))),
            title: Text(
              'Delete Field',
              style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFFF15025)),
            ),
            content: Text(
              'Are you sure you want to delete this field?',
              style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF615D68)),
            ),
            actionsPadding: const EdgeInsets.only(bottom: 30),
            actions: [
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 20),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                          side: const BorderSide(
                              color: Color(0xFFF15025), width: 2)),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        'Cancel',
                        style: GoogleFonts.poppins(
                            fontSize: 14, color: const Color(0xFFF15025)),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: SizeConfig.screenWidth * 0.05,
                  ),
                  Flexible(
                    child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 20),
                            elevation: 0,
                            backgroundColor: const Color(0xFFF15025),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10))),
                        onPressed: () async {
                          await ApiService.deleteField(
                              fieldId.toString(), context);
                        },
                        child: Text(
                          'Delete',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        )),
                  )
                ],
              ),
            ],
          );
        });
  }

  showLoaderDialog(BuildContext context) {
    AlertDialog alert = AlertDialog(
      content: Row(
        children: [
          const CircularProgressIndicator(),
          Container(
              margin: const EdgeInsets.only(left: 7),
              child: const Text("Loading...")),
        ],
      ),
    );
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MyFieldsProvider>(context, listen: true);

    final addFieldsProvider =
        Provider.of<AddFieldProvider>(context, listen: true);
    final timeProvider = Provider.of<TimePeriodProvider>(context, listen: true);
    return WillPopScope(
      onWillPop: () async {
        provider.currentField = null;
        addFieldsProvider.clearForm();
        return true;
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF6F7FB),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0.5,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () {
              provider.currentField = null;
              Navigator.of(context).pop();
            },
          ),
          actions: [
            if (UserSimplePreference.checkStaffPermission("EDIT_FIELD") ||
                UserSimplePreference.checkStaffPermission("DELETE_FIELD"))
              PopupMenuButton(
                color: Colors.white,
                icon: const Icon(Icons.more_vert, color: Colors.black),
                onSelected: (value) {
                  if (value == 1) {
                    Provider.of<MyFieldsProvider>(context, listen: false)
                        .convertFromContentToFile();
                    Navigator.of(context)
                        .push(MaterialPageRoute(builder: (context) {
                      return const EditFieldPage();
                    }));
                  } else {
                    deleteFieldDialog(provider.currentField!.fieldId);
                  }
                },
                itemBuilder: (context) {
                  return [
                    if (UserSimplePreference.checkStaffPermission(
                        "UPDATE_FIELD"))
                      PopupMenuItem(
                          value: 1,
                          child: Text(
                            'Edit Field',
                            style: GoogleFonts.poppins(
                                fontSize: 14, color: Colors.black),
                          )),
                    if (UserSimplePreference.checkStaffPermission(
                        "DELETE_FIELD"))
                      PopupMenuItem(
                          value: 2,
                          child: Text(
                            'Delete Field',
                            style: GoogleFonts.poppins(
                                fontSize: 14, color: Colors.black),
                          ))
                  ];
                },
              )
          ],
          title: Text(
            'Field Details',
            style: GoogleFonts.poppins(
              color: const Color(0xFF1E1E1E),
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),
        body: provider.currentField == null
            ? const Center(
                child: CircularProgressIndicator(color: primaryOrange),
              )
            : Padding(
                padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      // --- IMAGE CAROUSEL CARD ---
                      Container(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 16,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Card(
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20)),
                          child: Container(
                            height: SizeConfig.screenHeight * 0.32,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.white,
                            ),
                            child: Column(
                              children: [
                                Flexible(
                                  flex: 2,
                                  child: Stack(
                                    children: [
                                      PageView.builder(
                                        itemCount: provider
                                            .currentField!.contents!.length,
                                        pageSnapping: true,
                                        controller: _pageController,
                                        onPageChanged: (page) {
                                          setState(() {
                                            _currentPage = page;
                                          });
                                        },
                                        itemBuilder: (context, pagePosition) {
                                          return ClipRRect(
                                            borderRadius:
                                                const BorderRadius.only(
                                                    topLeft:
                                                        Radius.circular(20),
                                                    topRight:
                                                        Radius.circular(20)),
                                            child: CachedNetworkImage(
                                              imageUrl: provider
                                                  .currentField!
                                                  .contents![pagePosition]
                                                  .filename,
                                              fit: BoxFit.cover,
                                              width: double.infinity,
                                            ),
                                          );
                                        },
                                      ),
                                      Align(
                                        alignment: Alignment.bottomCenter,
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                              bottom: 12.0),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: List.generate(
                                                provider.currentField!.contents!
                                                    .length,
                                                (index) => AnimatedContainer(
                                                      duration: const Duration(
                                                          milliseconds: 400),
                                                      margin: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 3),
                                                      height: 8,
                                                      width:
                                                          _currentPage == index
                                                              ? 24
                                                              : 8,
                                                      decoration: BoxDecoration(
                                                        color: _currentPage ==
                                                                index
                                                            ? primaryOrange
                                                            : Colors
                                                                .grey.shade300,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8),
                                                      ),
                                                    )),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Flexible(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 8),
                                    decoration: const BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.only(
                                            bottomLeft: Radius.circular(20),
                                            bottomRight: Radius.circular(20))),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                provider
                                                    .currentField!.fieldName,
                                                overflow: TextOverflow.ellipsis,
                                                maxLines: 1,
                                                style: GoogleFonts.poppins(
                                                    color: Colors.black,
                                                    fontSize: 18,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                              const SizedBox(height: 2),
                                              Row(
                                                mainAxisSize: MainAxisSize.min,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  const Icon(
                                                    Icons.location_on_outlined,
                                                    color: primaryOrange,
                                                    size: 16,
                                                  ),
                                                  const SizedBox(width: 4),
                                                  Expanded(
                                                    child: Text(
                                                      provider.currentField!
                                                          .address,
                                                      maxLines: 2,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: GoogleFonts.poppins(
                                                          color: const Color(
                                                              0xFF606063),
                                                          fontSize: 13,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            SizedBox(
                                              height:
                                                  getProportionateScreenHeight(
                                                      28),
                                              child: FittedBox(
                                                fit: BoxFit.fill,
                                                child: provider.isChangingStatus
                                                    ? const Center(
                                                        child:
                                                            CircularProgressIndicator(
                                                        color: primaryOrange,
                                                      ))
                                                    : Switch(
                                                        activeColor:
                                                            Colors.white,
                                                        activeTrackColor:
                                                            primaryOrange,
                                                        value: provider
                                                            .currentField!
                                                            .isActive,
                                                        onChanged:
                                                            (value) async {
                                                          await provider
                                                              .setStatus(value,
                                                                  context);
                                                          setState(() {});
                                                        },
                                                      ),
                                              ),
                                            ),
                                            Text(
                                              provider.currentField!.isActive
                                                  ? 'Active'
                                                  : 'Inactive',
                                              style: GoogleFonts.poppins(
                                                color: provider
                                                        .currentField!.isActive
                                                    ? primaryOrange
                                                    : Colors.grey,
                                                fontSize: 13,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            )
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // --- SLOTS & DATES ---
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Slots Available',
                              style: GoogleFonts.poppins(
                                  fontSize: 17,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w600),
                            ),
                            if (UserSimplePreference.checkStaffPermission(
                                "MANAGE_FIELD_TIMINGS"))
                              TextButton(
                                  onPressed: () {
                                    Navigator.of(context).push(
                                        MaterialPageRoute(builder: (context) {
                                      return ManageTimeslotPage(
                                          currentField: provider.currentField!);
                                    }));
                                  },
                                  style: TextButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                      minimumSize: const Size(0, 0)),
                                  child: Text(
                                    'Manage Timeslots',
                                    style: GoogleFonts.poppins(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: primaryOrange,
                                        decoration: TextDecoration.underline,
                                        decorationColor: primaryOrange),
                                  ))
                          ],
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        height: 80.0,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: List.generate(dates.length, (int index) {
                            final bool isSelected = selectedDate == index;
                            return GestureDetector(
                              onTap: () async {
                                setState(() {
                                  selectedDate = index;
                                });
                                await timeProvider.fetchTimeSlot(dates[index],
                                    provider.currentField!.fieldId);
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 250),
                                margin: const EdgeInsets.symmetric(
                                    horizontal: 4, vertical: 4),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  color:
                                      isSelected ? primaryOrange : Colors.white,
                                  boxShadow: isSelected
                                      ? [
                                          BoxShadow(
                                            color:
                                                primaryOrange.withOpacity(0.18),
                                            blurRadius: 8,
                                            offset: const Offset(0, 2),
                                          ),
                                        ]
                                      : [],
                                  border: Border.all(
                                    color: isSelected
                                        ? primaryOrange
                                        : Colors.grey.shade300,
                                    width: 1.2,
                                  ),
                                ),
                                width: 62.0,
                                height: 60.0,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      DateFormat('dd').format(dates[index]),
                                      style: GoogleFonts.poppins(
                                          fontSize: 17,
                                          color: isSelected
                                              ? Colors.white
                                              : Colors.black,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    Text(
                                      DateFormat('EEE').format(dates[index]),
                                      style: GoogleFonts.poppins(
                                          fontSize: 13,
                                          color: isSelected
                                              ? Colors.white
                                              : Colors.black54,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Card(
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          color: Colors.white,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 12, horizontal: 8),
                            child: NewTimePeriod(
                              fieldId: provider.currentField!.fieldId,
                              date: dates[selectedDate],
                              isClickable: false,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      // --- AMENITIES ---
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 0),
                        child: Text(
                          'Amenities',
                          style: GoogleFonts.poppins(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: Colors.black),
                        ),
                      ),
                      Container(
                        alignment: Alignment.centerLeft,
                        margin: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        child: Wrap(
                            spacing: 12.0,
                            runSpacing: 8.0,
                            alignment: WrapAlignment.start,
                            crossAxisAlignment: WrapCrossAlignment.start,
                            runAlignment: WrapAlignment.start,
                            children: List.generate(
                                provider.currentField!.amenities!.length,
                                (index) {
                              return provider.currentField!.amenities![index]
                                          .icon !=
                                      null
                                  ? AmenitiesChip(
                                      label: provider
                                          .currentField!.amenities![index].name,
                                      icon: provider.currentField!
                                          .amenities![index].icon!)
                                  : const SizedBox();
                            })),
                      ),
                      const SizedBox(height: 18),
                      // --- UPCOMING BOOKINGS ---
                      if (UserSimplePreference.checkStaffPermission(
                          "VIEW_FIELD_BOOKINGS")) ...[
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 0),
                          child: Text(
                            'Upcoming Bookings',
                            style: GoogleFonts.poppins(
                                fontSize: 17,
                                color: Colors.black,
                                fontWeight: FontWeight.w600),
                          ),
                        ),
                        provider.currentField!.upcomingBookings!.isNotEmpty
                            ? ListView.builder(
                                shrinkWrap: true,
                                itemCount: provider
                                    .currentField!.upcomingBookings!.length,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  return GestureDetector(
                                    onTap: () async {
                                      int? vendorId = await UserSimplePreference
                                          .getVendorId();
                                      pushScreen(context,
                                          screen: BookingDetailPage(
                                            bookingId: provider.currentField!
                                                .upcomingBookings![index].id,
                                          ),
                                          withNavBar: true);
                                    },
                                    child: Container(
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 16, vertical: 8),
                                      padding: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          boxShadow: [
                                            BoxShadow(
                                                color: Colors.black
                                                    .withOpacity(0.04),
                                                offset: const Offset(0, 2),
                                                blurRadius: 8)
                                          ]),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(100),
                                                child: provider
                                                                .currentField!
                                                                .upcomingBookings![
                                                                    index]
                                                                .userProfile !=
                                                            null &&
                                                        provider
                                                            .currentField!
                                                            .upcomingBookings![
                                                                index]
                                                            .userProfile!
                                                            .isNotEmpty
                                                    ? CachedNetworkImage(
                                                        imageUrl: provider
                                                            .currentField!
                                                            .upcomingBookings![
                                                                index]
                                                            .userProfile!,
                                                        fit: BoxFit.cover,
                                                        height: 48,
                                                        width: 48,
                                                      )
                                                    : Image.asset(
                                                        "assets/images/poster.png",
                                                        fit: BoxFit.cover,
                                                        height: 48,
                                                        width: 48),
                                              ),
                                              const SizedBox(width: 14),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    provider
                                                            .currentField!
                                                            .upcomingBookings![
                                                                index]
                                                            .name ??
                                                        'name',
                                                    style: GoogleFonts.poppins(
                                                        fontSize: 14,
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.w600),
                                                  ),
                                                  const SizedBox(height: 3),
                                                  Text(
                                                    provider
                                                            .currentField!
                                                            .upcomingBookings![
                                                                index]
                                                            .teamName ??
                                                        'Team Name',
                                                    style: GoogleFonts.poppins(
                                                        fontSize: 12,
                                                        color: const Color(
                                                            0xFF606063),
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  )
                                                ],
                                              )
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            children: [
                                              Text(
                                                DateFormat('dd-MMM').format(
                                                  provider
                                                      .currentField!
                                                      .upcomingBookings![index]
                                                      .bookingDate,
                                                ),
                                                style: GoogleFonts.poppins(
                                                    fontSize: 13,
                                                    color: primaryOrange,
                                                    fontWeight:
                                                        FontWeight.w600),
                                              ),
                                              Text(
                                                '${DateFormat('hh:mm a').format(provider.currentField!.upcomingBookings![index].startTime)} - ${DateFormat('hh:mm a').format(provider.currentField!.upcomingBookings![index].endTime)}',
                                                style: GoogleFonts.poppins(
                                                    fontSize: 12,
                                                    color:
                                                        const Color(0xFF606063),
                                                    fontWeight:
                                                        FontWeight.w500),
                                              )
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  );
                                })
                            : Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 24),
                                child: Center(
                                  child: Text(
                                    "No upcoming bookings",
                                    style: GoogleFonts.poppins(
                                        fontSize: 14, color: Colors.grey),
                                  ),
                                ),
                              ),
                      ],
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: provider.currentField?.ongoingBooking == null
            ? const SizedBox()
            : GestureDetector(
                onTap: () async {
                  int? vendorId = await UserSimplePreference.getVendorId();
                  pushScreen(context,
                      screen: BookingDetailPage(
                          bookingId: provider.currentField!.ongoingBooking!.id),
                      withNavBar: true);
                },
                child: Container(
                  width: SizeConfig.screenWidth * 0.92,
                  height: SizeConfig.screenHeight * 0.1,
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: primaryOrange,
                      boxShadow: [
                        BoxShadow(
                          color: primaryOrange.withOpacity(0.18),
                          blurRadius: 16,
                          offset: const Offset(0, 8),
                        ),
                      ]),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            provider.currentField!.ongoingBooking!.teamName ??
                                'team',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            provider.currentField!.ongoingBooking!.name ??
                                'username',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            '${DateFormat('hh:mm a').format(provider.currentField!.ongoingBooking!.startTime)} - ${DateFormat('hh:mm a').format(provider.currentField!.ongoingBooking!.endTime)}',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          )
                        ],
                      ),
                      RefreshingPlayingStatus(
                        endTime: DateFormat("yyyy-MM-dd HH:mm:ss").format(
                            provider.currentField!.ongoingBooking!.endTime),
                        isDetailPage: true,
                      )
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
