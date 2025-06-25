import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/vendor_bookings_model.dart';
import '../providers/booking_provider.dart';
import '../providers/dashboard_provider.dart';
import '../providers/offline_booking_provider.dart';
import '../providers/vendor_bookings_provider.dart';
import '../utils/constants.dart';
import '../utils/shared_preferences.dart';
import '../utils/size_config.dart';
import 'booking_detail_page.dart';

class BookingsPage extends StatefulWidget {
  const BookingsPage({Key? key}) : super(key: key);

  @override
  State<BookingsPage> createState() => _BookingsPageState();
}

class _BookingsPageState extends State<BookingsPage> {
  final textController = TextEditingController();
  bool allBookings = true;
  List<String> filterList = [];
  int selectedIndex = -1;
  String bookingId = "0";
  String searchText = "";
  int previousStaffId = -1;

  final ScrollController _scrollController = ScrollController();

  int vendorId = -1;
  checkID() async {
    vendorId = await UserSimplePreference.getVendorId();
  }

  @override
  void didUpdateWidget(covariant BookingsPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    print("Did update claled");
    if (UserSimplePreference.getSelectedStaffId() != previousStaffId) {
      previousStaffId = UserSimplePreference.getSelectedStaffId();
      checkID();
      Provider.of<VendorBookingsProvider>(context, listen: false).checkID();
    }
  }

  @override
  void initState() {
    previousStaffId = UserSimplePreference.getSelectedStaffId();
    checkID();
    print("Bookings page opened");
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Provider.of<VendorBookingsProvider>(context, listen: false).checkID();
      //  bookingId = Provider.of<VendorBookingsProvider>(context, listen: false)
      //   .lastBookingId;
    });

    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        Provider.of<VendorBookingsProvider>(context, listen: false)
            .addToVendorBooking(vendorId.toString(), "1", "0", "0");
      }
    });

    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<VendorBookingsProvider>(context, listen: true);
    final offlineBookingsProvider =
        Provider.of<OfflineBookingProvider>(context, listen: false);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: UserSimplePreference.checkStaffPermission("VIEW_FIELD_BOOKINGS")
            ? Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          allBookings ? "Upcoming Bookings" : "All Bookings",
                          style: textStyle(
                            fontSize: 20,
                            color: Color(0xFF1E1E1E),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        AnimatedContainer(
                          duration: Duration(milliseconds: 200),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: primaryOrange, width: 1),
                          ),
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  if (!allBookings) {
                                    setState(() {
                                      allBookings = true;
                                    });
                                    provider.getVendorBookings(
                                        vendorId.toString(),
                                        "1",
                                        "0",
                                        "0",
                                        "0");
                                  }
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: allBookings
                                        ? primaryOrange
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    "Upcoming",
                                    style: textStyle(
                                      fontSize: 12,
                                      color: allBookings
                                          ? Colors.white
                                          : primaryOrange,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  if (allBookings) {
                                    setState(() {
                                      allBookings = false;
                                    });
                                    provider.getVendorBookings(
                                        vendorId.toString(),
                                        "0",
                                        "0",
                                        "0",
                                        "0");
                                  }
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: !allBookings
                                        ? primaryOrange
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    "All",
                                    style: textStyle(
                                      fontSize: 12,
                                      color: !allBookings
                                          ? Colors.white
                                          : primaryOrange,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 18),
                    Container(
                      height: 48,
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: Color(0xffF7F7F7),
                        borderRadius: BorderRadius.circular(24.0),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.03),
                            blurRadius: 6,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        children: <Widget>[
                          Expanded(
                            child: TextField(
                              controller: textController,
                              onChanged: (value) {
                                setState(() {
                                  searchText = value;
                                });
                              },
                              decoration: InputDecoration(
                                hintText: "Search by name",
                                hintStyle: textStyle(
                                  color: Colors.grey.withOpacity(0.7),
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.w400,
                                ),
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                              ),
                              style: textStyle(
                                  fontSize: 15, color: Colors.black87),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              provider.getVendorBookings(
                                  vendorId.toString(),
                                  allBookings ? "1" : "0",
                                  "0",
                                  textController.text.trim(),
                                  "0");
                            },
                            child: Icon(
                              Icons.search,
                              color: primaryOrange,
                              size: 24,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16),
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      height: 36,
                      child: Consumer<DashboardProvider>(
                        builder: (context, value, child) {
                          return ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: value.fieldNames.length,
                            separatorBuilder: (_, __) => SizedBox(width: 8),
                            itemBuilder: (BuildContext context, int index) {
                              return ChoiceChip(
                                label: Text(value.fieldNames[index],
                                    style: textStyle(
                                      fontSize: 13,
                                      color: selectedIndex == index
                                          ? Colors.white
                                          : Color(0xFF727472),
                                      fontWeight: FontWeight.w600,
                                    )),
                                selected: selectedIndex == index,
                                selectedColor: primaryOrange,
                                backgroundColor: Color(0xFFE6E8E6),
                                checkmarkColor: selectedIndex == index
                                    ? Colors.white
                                    : Color(0xFF727472),
                                onSelected: (selected) {
                                  provider.getVendorBookings(
                                      vendorId.toString(),
                                      allBookings ? "1" : "0",
                                      value.fields[index].id.toString(),
                                      "0",
                                      "0");
                                  setState(() {
                                    selectedIndex = index;
                                  });
                                },
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20)),
                              );
                            },
                          );
                        },
                      ),
                    ),
                    Expanded(
                      child: Consumer<VendorBookingsProvider>(
                        builder: (context, value, child) {
                          if (value.isLoading) {
                            return const Center(
                                child: CircularProgressIndicator(
                                    color: primaryOrange));
                          }
                          if (value.bookingsData.isEmpty) {
                            return Center(
                                child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.event_busy,
                                    color: Colors.grey[300], size: 60),
                                SizedBox(height: 12),
                                Text("No bookings found",
                                    style: textStyle(
                                        color: Colors.grey,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500)),
                              ],
                            ));
                          }
                          return RefreshIndicator(
                            color: primaryOrange,
                            onRefresh: () async {
                              if (allBookings) {
                                await provider.getVendorBookings(
                                    vendorId.toString(), "1", "0", "0", "0");
                              } else {
                                await provider.getVendorBookings(
                                    vendorId.toString(), "0", "0", "0", "0");
                              }
                            },
                            child: ListView.builder(
                              controller: _scrollController,
                              itemCount: value.bookingsData.length,
                              itemBuilder: (BuildContext context, int index) {
                                return bookingCardModern(
                                    context, value.bookingsData[index]);
                              },
                            ),
                          );
                        },
                      ),
                    )
                  ],
                ),
              )
            : Expanded(
                child: Center(
                child: Text(
                  "No access to bookings",
                  style: TextStyle(fontSize: 16),
                ),
              )),
      ),
    );
  }

  Widget bookingCardModern(BuildContext context, Datum data) {
    Color statusColor;
    String statusText;
    IconData statusIcon;
    if (data.status == "CANCELLED" || data.status == "VENDOR_CANCELLED") {
      statusColor = Colors.redAccent;
      statusText =
          data.status == "CANCELLED" ? "Cancelled" : "Vendor Cancelled";
      statusIcon = Icons.cancel_rounded;
    } else {
      statusColor = Color(0xFF10A203);
      statusText = data.status;
      statusIcon = Icons.check_circle;
    }
    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 18),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      color: Color(0xFFF7F7F7),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 6,
              height: 80,
              decoration: BoxDecoration(
                color: statusColor,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            SizedBox(width: 14),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: data.teamProfile != null || data.userProfile != null
                  ? CachedNetworkImage(
                      imageUrl: data.teamProfile != null
                          ? data.teamProfile!
                          : data.userProfile!,
                      height: 80,
                      width: 80,
                      fit: BoxFit.cover,
                      errorWidget: (error, stack, url) {
                        return Image.asset(
                          data.bookingType == 'team'
                              ? "assets/images/img_team_placeholder.png"
                              : "assets/images/img_profile_placeholder.png",
                          height: 80,
                          width: 80,
                          fit: BoxFit.cover,
                        );
                      },
                    )
                  : Image.asset(
                      data.bookingType == 'team'
                          ? "assets/images/img_team_placeholder.png"
                          : "assets/images/img_profile_placeholder.png",
                      height: 80,
                      width: 80,
                      fit: BoxFit.cover,
                    ),
            ),
            SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(statusIcon, color: statusColor, size: 16),
                      SizedBox(width: 6),
                      Text(statusText,
                          style: textStyle(
                              fontSize: 13,
                              color: statusColor,
                              fontWeight: FontWeight.w700)),
                    ],
                  ),
                  SizedBox(height: 4),
                  Text(
                    data.fieldName,
                    style: textStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 2),
                  Text(
                    data.userName ?? "username",
                    style: textStyle(
                        color: Color(0xFF606063),
                        fontSize: 12,
                        fontWeight: FontWeight.w400),
                  ),
                  SizedBox(height: 2),
                  Row(
                    children: [
                      Icon(Icons.calendar_month_outlined,
                          size: 13, color: Colors.black54),
                      SizedBox(width: 4),
                      Text(
                        "${DateFormat('dd MMM').format(data.bookingDate)}, ${DateFormat('hh:mm a').format(DateFormat('hh:mm:ss').parse(data.startTime))} - ${DateFormat('hh:mm a').format(DateFormat('hh:mm:ss').parse(data.endTime))}",
                        maxLines: 1,
                        overflow: TextOverflow.fade,
                        style: textStyle(
                            color: Colors.black,
                            fontSize: 11,
                            fontWeight: FontWeight.w600),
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
  }
}
