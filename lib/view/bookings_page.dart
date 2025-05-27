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
  int previousStaffId=-1;

  final ScrollController _scrollController = ScrollController();

  int vendorId = -1;
  checkID() async {
    vendorId=await UserSimplePreference.getVendorId();
  }

  @override
  void didUpdateWidget(covariant BookingsPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    print("Did update claled");
    if(UserSimplePreference.getSelectedStaffId()!=previousStaffId){
      previousStaffId=UserSimplePreference.getSelectedStaffId();
      checkID();
      Provider.of<VendorBookingsProvider>(context, listen: false).checkID();
    }
  }

  @override
  void initState() {
    previousStaffId=UserSimplePreference.getSelectedStaffId();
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
        child: UserSimplePreference.checkStaffPermission("VIEW_FIELD_BOOKINGS")?Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(allBookings?"Upcoming Bookings":"All Bookings",
                      style: TextStyle(
                          fontSize: 18,
                          color: Color(0xFF1E1E1E),
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w700)),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        allBookings = !allBookings;
                      });
                      if (allBookings) {
                        provider.getVendorBookings(
                            vendorId.toString(), "1", "0", "0", "0");
                      } else {
                        provider.getVendorBookings(
                            vendorId.toString(), "0", "0", "0", "0");
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 15, vertical: 8),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: allBookings
                              ? const Color(0xFFF15025)
                              : Colors.white,
                          border: allBookings
                              ? Border.all(color: Colors.white, width: 1)
                              : Border.all(
                                  color: const Color(0xFFF15025), width: 1)),
                      child: Text(!allBookings?"All Bookings":"Upcoming Bookings",
                          style: TextStyle(
                              fontSize: 8,
                              color: allBookings
                                  ? Colors.white
                                  : const Color(0xFF1E1E1E),
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w600)),
                    ),
                  )
                ],
              ),
              SizedBox(height: SizeConfig.screenHeight * 0.02),
              Container(
                height: 50,
                width: SizeConfig.screenWidth * 0.95,
                padding: const EdgeInsets.fromLTRB(20.0, 0.0, 20.0, 0.0),
                decoration: BoxDecoration(
                  color: const Color(0xffF7F7F7),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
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
                          hintStyle: TextStyle(
                            fontFamily: 'Poppins',
                            color: Colors.grey.withOpacity(0.7),
                            fontSize: 14.0,
                          ),
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    GestureDetector(
                      onTap: () {
                        provider.getVendorBookings(vendorId.toString(), allBookings?"1":"0",
                            "0", textController.text.trim.toString(), "0");
                      },
                      child: const Icon(
                        Icons.search,
                        color: Color(0xFFC0C0CF),
                        size: 25,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                  // color: Colors.green,
                  margin: const EdgeInsets.symmetric(vertical: 15),
                  height: SizeConfig.screenHeight * 0.04,
                  child: Consumer<DashboardProvider>(
                      builder: (context, value, child) {
                    return ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: value.fieldNames.length,
                        itemBuilder: (BuildContext context, int index) {
                          return GestureDetector(
                            onTap: () {
                              provider.getVendorBookings(
                                  vendorId.toString(),
                                  allBookings?"1":"0",
                                  value.fields[index].id.toString(),
                                  "0",
                                  "0");
                              setState(() {
                                selectedIndex = index;
                              });
                            },
                            child: chipFilter(value.fieldNames[index],
                                selectedIndex == index ? true : false),
                          );
                        });
                  })),
              Expanded(child: Consumer<VendorBookingsProvider>(
                  builder: (context, value, child) {
                if (value.isLoading) {
                  return const Center(
                      child: CircularProgressIndicator(color: primaryOrange));
                }
                if (value.bookingsData.isEmpty) {
                  return const Center(
                      child: Text("No bookings found",
                          style: TextStyle(color: Colors.grey)));
                }
                return RefreshIndicator(
                  color: primaryOrange,
                  onRefresh: ()async{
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
                        return GestureDetector(
                          onTap: () {
                            print(value.bookingsData.length);
                            pushScreen(context,
                                screen: BookingDetailPage(
                                    bookingId: value.bookingsData[index].id),
                                withNavBar: false);
                          },
                          child: bookingCard(
                              true, context, value.bookingsData[index]),
                        );
                      }),
                );
              }))
            ],
          ),
        ):Expanded(child: Center(child: Text("No access to bookings",style: TextStyle(fontSize: 16),),)),
      ),
    );
  }

  Widget chipFilter(String textData, bool select) {
    return Container(
      height: SizeConfig.screenHeight * 0.005,
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      decoration: BoxDecoration(
        color: select ? const Color(0xFFF15025) : const Color(0xFFE6E8E6),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(textData,
          style: TextStyle(
              fontSize: 12,
              color: select ? Colors.white : const Color(0xFF727472),
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600)),
    );
  }

  Widget bookingCard(bool status, BuildContext context, Datum data) {
    return GestureDetector(
      onTap: () {
        // Provider.of<BookingProvider>(context, listen: false)
        //     .getBookingDetails(vendorId.toString(), data.id.toString());

        pushScreen(context,
            withNavBar: false, screen: BookingDetailPage(bookingId: data.id));
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        margin: const EdgeInsets.only(bottom: 20),
        decoration: const BoxDecoration(
            color: Color(0xFFF7F7F7),
            borderRadius: BorderRadius.all(Radius.circular(12))),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Booking ID: ${data.bookingId}',
              style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontSize: 14,
                  fontWeight: FontWeight.w500),
            ),
            Text(
              DateFormat('EEE, dd MMM | hh:mm a').format(data.createdAt),
              style: GoogleFonts.poppins(
                  color: const Color(0xFF6F6F6F),
                  fontSize: 10,
                  fontWeight: FontWeight.w500),
            ),
            SizedBox(
              height: SizeConfig.screenHeight * 0.02,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.all(Radius.circular(10)),
                      child: data.teamProfile!=null || data.userProfile!=null?CachedNetworkImage(
                      imageUrl: data.teamProfile!=null?data.teamProfile!:data.userProfile!,
                        height: SizeConfig.screenHeight * 0.09,
                        width: SizeConfig.screenWidth * 0.25,
                        fit: BoxFit.cover,
                        errorWidget: (error,stack,url){
                          return Image.asset(data.bookingType=='team'?"assets/images/img_team_placeholder.png":"assets/images/img_profile_placeholder.png",height: SizeConfig.screenHeight * 0.09,
                            width: SizeConfig.screenWidth * 0.25,
                            fit: BoxFit.cover,);
                        },
                      ):Image.asset(data.bookingType=='team'?"assets/images/img_team_placeholder.png":"assets/images/img_profile_placeholder.png",height: SizeConfig.screenHeight * 0.09,
                        width: SizeConfig.screenWidth * 0.25,
                        fit: BoxFit.cover,),
                    ),
                    SizedBox(
                      height: SizeConfig.screenHeight * 0.015,
                    ),
                    if (data.status != "CANCELLED" && data.status!="VENDOR_CANCELLED")
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.check_circle,
                            color: Color(0xFF10A203),
                            size: 14,
                          ),
                          SizedBox(
                            width: SizeConfig.screenWidth * 0.01,
                          ),
                          Text(
                            data.status,
                            style: GoogleFonts.poppins(
                                color: const Color(0xFF10A203),
                                fontSize: 12,
                                fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    if (data.status == "CANCELLED" || data.status=="VENDOR_CANCELLED")
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.cancel_rounded,
                            color: Color(0xFFFF0000),
                            size: 14,
                          ),
                          SizedBox(
                            width: SizeConfig.screenWidth * 0.01,
                          ),
                          Text(
                             data.status=="CANCELLED"?'Canceled':"Vendor Cancelled",
                            style: GoogleFonts.poppins(
                                color: const Color(0xFF6F6F6F),
                                fontSize: 12,
                                fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                  ],
                ),
                SizedBox(
                  width: 8
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        data.fieldName,
                        style: GoogleFonts.poppins(
                            color: Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w600),
                      ),
                      SizedBox(
                        height: SizeConfig.screenHeight * 0.01,
                      ),
                      Text(
                        data.userName ?? "username",
                        style: GoogleFonts.poppins(
                            color: const Color(0xFF606063),
                            fontSize: 12,
                            fontWeight: FontWeight.w400),
                      ),
                      SizedBox(
                        height: SizeConfig.screenHeight * 0.01,
                      ),
                      Row(
                        children: [
                          const Icon(Icons.calendar_month_outlined, size: 13),
                          SizedBox(
                            width: SizeConfig.screenWidth * 0.01,
                          ),
                          Expanded(
                            child: Text(
                              "${DateFormat('dd MMM').format(data.bookingDate)}, ${DateFormat('hh:mm a').format(DateFormat('hh:mm:ss').parse(data.startTime))} - ${DateFormat('hh:mm a').format(DateFormat('hh:mm:ss').parse(data.endTime))}",
                              maxLines: 1,
                              overflow: TextOverflow.fade,
                              style: GoogleFonts.poppins(
                                  color: Colors.black,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
