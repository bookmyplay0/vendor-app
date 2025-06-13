import 'package:RegisterMyPlayOwner/providers/add_field_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';
import '../models/dashboard_model.dart';
import '../providers/booking_provider.dart';
import '../providers/dashboard_provider.dart';
import '../providers/event_provider.dart';
import '../providers/my_fields_provider.dart';
import '../providers/offline_booking_provider.dart';
import '../utils/constants.dart';
import '../utils/shared_preferences.dart';
import '../utils/size_config.dart';
import '../widgets/dashboard_text_cards.dart';
import '../widgets/events_slider.dart';
import '../widgets/my_fields_slider.dart';
import '../widgets/ongoing_matches.dart';
import 'add_field_page.dart';
import 'booking_detail_page.dart';
import 'create_event_page.dart';
import 'myvendor/my_vendor_model.dart';
import 'myvendor/my_vendor_provider.dart';
import 'notifications/notification.dart';
import 'offline_booking_page.dart';

class VendorDashboard extends StatefulWidget {
  const VendorDashboard({super.key});

  @override
  State<VendorDashboard> createState() => _VendorDashboardState();
}

class _VendorDashboardState extends State<VendorDashboard> {
  late MyVendorProvider _myVendorProvider;
  int selectedStaffId = -1;
  bool isLoading=false;


  Future<void> fetchData()async{
    setState(() {
      isLoading=true;
    });
    await Provider.of<EventProvider>(context, listen: false).fetchAllFields();
    await Provider.of<EventProvider>(context, listen: false).fetchAllEvents();
    await Provider.of<DashboardProvider>(context, listen: false).getDashboard();
    await Provider.of<MyFieldsProvider>(context, listen: false)
        .getAllFields().then((value){
      setState(() {
        isLoading=false;
      });
    }).catchError((error){
      setState(() {
        isLoading=false;
      });
    });
  }


  Future<void> getData()async{
    selectedStaffId = await UserSimplePreference.getSelectedStaffId();
    setState(() {});
    _myVendorProvider.getMyVendors();
    await fetchData();
  }

  @override
  void initState() {
    _myVendorProvider = Provider.of<MyVendorProvider>(context, listen: false);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      getData();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    _myVendorProvider = Provider.of<MyVendorProvider>(context, listen: true);

    MyVendorModel? selectedVendorModel = _myVendorProvider.vendors.isNotEmpty
        ? _myVendorProvider.vendors.firstWhere(
            (vendor) => vendor.staff_id == selectedStaffId,
            orElse:()=>_myVendorProvider.vendors.first)
        : null;

    if(isLoading){
      return Center(child: CircularProgressIndicator(color: primaryOrange,),);
    }

    return Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding:
              EdgeInsets.fromLTRB(16, getProportionateScreenHeight(57), 16, 0),
          child: Consumer<DashboardProvider>(builder: (context, value, child) {
                  // if (value.isLoading) {
                  //   return SizedBox(
                  //     height: MediaQuery.of(context).size.height,
                  //     child: const Center(
                  //         child: CircularProgressIndicator(color: primaryOrange)),
                  //   );
                  // }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              'Dashboard',
                              style: GoogleFonts.poppins(
                                  fontSize: 20,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w700),
                            ),
                          ),
                          if (selectedVendorModel != null)
                            DropdownButton<MyVendorModel>(
                              value: selectedVendorModel,
                              dropdownColor: Colors.white,
                              isExpanded: false,
                              items: _myVendorProvider.vendors.map((vendor) {
                                return DropdownMenuItem<MyVendorModel>(
                                  value: vendor,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        vendor.role!,
                                        style: TextStyle(
                                            color: primaryOrange,
                                            fontSize: 16,
                                            height: 0.6,
                                            fontWeight: FontWeight.w800),
                                      ),
                                      Text(
                                        vendor.name!,
                                        style: TextStyle(
                                            fontSize: 14, color: Colors.black),
                                      )
                                    ],
                                  ),
                                );
                              }).toList(),
                              onChanged: (value) async{
                                await UserSimplePreference.setSelectedStaffId(value!.staff_id!);
                                await UserSimplePreference.setSelectedVendorId(value.vendor_id!);
                                setState(() {
                                  selectedVendorModel = value;
                                  selectedStaffId=value.staff_id!;
                                });
                                fetchData();
                              },
                            ),

                          InkWell(
                            onTap: () {
                              pushScreen(
                                  context,
                                  screen: NotificationPage(),
                                  withNavBar: false
                              );
                            },
                            child: Padding(
                              padding: EdgeInsets.all(8),
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Icon(Icons.notifications,color: primaryOrange,size: 28,),

                                  if(value.notificationCount>0)
                                  // Notification badge
                                    Positioned(
                                      right: -2,
                                      top: -2,
                                      child: Container(
                                        padding: EdgeInsets.all(3),
                                        decoration: BoxDecoration(
                                          color: Colors.red,
                                          shape: BoxShape.circle,
                                        ),
                                        constraints: BoxConstraints(minWidth: 18, minHeight: 18),
                                        child: Center(
                                          child: Text(
                                            "${value.notificationCount}", // Replace with your dynamic count
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 11,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),

                          // if (selectedVendorModel != null)
                          //   Row(
                          //     mainAxisSize: MainAxisSize.min,
                          //     crossAxisAlignment: CrossAxisAlignment.start,
                          //     children: [
                          //       Column(
                          //         crossAxisAlignment: CrossAxisAlignment.end,
                          //         children: [
                          //           Text(
                          //             selectedVendorModel!.role!,
                          //             style: TextStyle(
                          //                 color: primaryOrange,
                          //                 fontSize: 16,
                          //                 height: 0.6,
                          //                 fontWeight: FontWeight.w800),
                          //           ),
                          //           Text(
                          //             selectedVendorModel!.name!,
                          //             style: TextStyle(
                          //                 fontSize: 14, color: Colors.black),
                          //           )
                          //         ],
                          //       ),
                          //       Icon(
                          //         Icons.arrow_drop_down,
                          //         color: Colors.black,
                          //       )
                          //     ],
                          //   )
                        ],
                      ),
                      SizedBox(
                        height: getProportionateScreenHeight(10),
                      ),
                      Expanded(
                        child: RefreshIndicator(
                          color: primaryOrange,
                          onRefresh: ()async{
                            await getData();
                          },
                          child: SingleChildScrollView(
                            // controller: ,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: getProportionateScreenHeight(15),
                                ),

                                if (value.todayEarning != null && UserSimplePreference.checkStaffPermission("STATISTICS")) ...[
                                  Text(
                                    "Today's",
                                    style: GoogleFonts.poppins(
                                        fontSize: 16,
                                        color: primaryOrange,
                                        fontWeight: FontWeight.w700),
                                  ),
                                  SizedBox(
                                    height: getProportionateScreenHeight(19),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 5),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        DashboardTextCards(
                                            title:
                                                '₹${value.todayEarning?.totalEarning}',
                                            subtitle: 'Earnings'),
                                        SizedBox(
                                          width: getProportionateScreenWidth(15),
                                        ),
                                        DashboardTextCards(
                                            title:
                                                '${value.todayEarning?.bookingCount}',
                                            subtitle: 'Bookings'),
                                        SizedBox(
                                          width: getProportionateScreenWidth(15),
                                        ),
                                        DashboardTextCards(
                                            title:
                                                '${value.todayEarning?.hourTotal}',
                                            subtitle: 'Total Hours'),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    height: getProportionateScreenHeight(25),
                                  ),
                                ],

                                if (value.weeklyEarning != null  && UserSimplePreference.checkStaffPermission("STATISTICS")) ...[
                                  Text(
                                    "Weekly",
                                    style: GoogleFonts.poppins(
                                        fontSize: 16,
                                        color: primaryOrange,
                                        fontWeight: FontWeight.w700),
                                  ),
                                  SizedBox(
                                    height: getProportionateScreenHeight(19),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 5),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        DashboardTextCards(
                                            title:
                                                '₹${value.weeklyEarning?.totalEarning}',
                                            subtitle: 'Earnings'),
                                        SizedBox(
                                          width: getProportionateScreenWidth(15),
                                        ),
                                        DashboardTextCards(
                                            title:
                                                '${value.weeklyEarning?.bookingCount}',
                                            subtitle: 'Bookings'),
                                        SizedBox(
                                          width: getProportionateScreenWidth(15),
                                        ),
                                        DashboardTextCards(
                                            title:
                                                '${value.weeklyEarning?.hourTotal}',
                                            subtitle: 'Total Hours'),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    height: getProportionateScreenHeight(25),
                                  ),
                                ],

                                Row(
                                  children: [

                                    if(UserSimplePreference.checkStaffPermission("ADD_FIELD"))
                                    Flexible(
                                      flex: 1,
                                      fit: FlexFit.tight,
                                      child: GestureDetector(
                                        onTap: () async{
                                          await Provider.of<AddFieldProvider>(context,listen: false).clearForm();
                                          pushScreen(context,
                                              withNavBar: false,
                                              screen: const AddFieldPage());
                                        },
                                        child: Container(
                                          alignment: Alignment.center,
                                          padding: EdgeInsets.symmetric(
                                              vertical:
                                                  getProportionateScreenHeight(
                                                      10)),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            color: primaryOrange,
                                          ),
                                          child: Text(
                                            'ADD FIELD',
                                            style: GoogleFonts.poppins(
                                                color: Colors.white,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 12),
                                          ),
                                        ),
                                      ),
                                    ),

                                    if(UserSimplePreference.checkStaffPermission("ADD_FIELD") && UserSimplePreference.checkStaffPermission("OFFLINE_BOOKING"))
                                      SizedBox(
                                      width: getProportionateScreenWidth(16),
                                    ),

                                    if(UserSimplePreference.checkStaffPermission("OFFLINE_BOOKING"))
                                      Flexible(
                                      flex: 1,
                                      fit: FlexFit.tight,
                                      child: GestureDetector(
                                        onTap: () {
                                          pushScreen(context,
                                              screen: const OfflineBookingPage(),
                                              withNavBar: false).whenComplete((){
                                            Provider.of<OfflineBookingProvider>(context,
                                                listen: false).clear(context);
                                          });
                                        },
                                        child: Container(
                                          alignment: Alignment.center,
                                          padding: EdgeInsets.symmetric(
                                              vertical:
                                                  getProportionateScreenHeight(
                                                      10)),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            color: primaryOrange,
                                          ),
                                          child: Text(
                                            'OFFLINE BOOKING',
                                            style: GoogleFonts.poppins(
                                                color: Colors.white,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 12),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                if(UserSimplePreference.checkStaffPermission("VIEW_FIELD_BOOKINGS"))
                                  ...[
                                    SizedBox(
                                      height: getProportionateScreenHeight(25),
                                    ),
                                    if (value.ongoingBookings.isEmpty)
                                      const Center(
                                          child: Text("No ongoing bookings",
                                              style: TextStyle(color: Colors.grey))),
                                    if (value.ongoingBookings.isNotEmpty)
                                      OngoingMatchesSlider(
                                          onGoingBookings: value.ongoingBookings),
                                ],

                                SizedBox(
                                  height: getProportionateScreenHeight(16),
                                ),

                                if(UserSimplePreference.checkStaffPermission("VIEW_FIELDS"))
                                ...[
                                  MyFieldsSlider(fields: value.fields),
                                  SizedBox(
                                    height: getProportionateScreenHeight(20),
                                  ),
                                ],

                                if(UserSimplePreference.checkStaffPermission("VIEW_EVENTS"))
                                  ...[
                                    Text(
                                      'Events',
                                      style: GoogleFonts.poppins(
                                          fontSize: 16,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w600),
                                    ),
                                    SizedBox(
                                      height: getProportionateScreenHeight(12),
                                    ),
                                    if (value.upcomingEvents.isEmpty)
                                      const Center(
                                          child: Text("No events created",
                                              style: TextStyle(color: Colors.grey))),
                                    if (value.upcomingEvents.isNotEmpty)
                                      EventsSlider(
                                          upcomingEvents: value.upcomingEvents),
                                    SizedBox(
                                      height: getProportionateScreenHeight(20),
                                    ),

                                    if(UserSimplePreference.checkStaffPermission("ADD_EVENT"))
                                    GestureDetector(
                                      onTap: () {
                                        pushScreen(context,
                                            screen: const CreateEventPage(),
                                            withNavBar: false);
                                      },
                                      child: Container(
                                        alignment: Alignment.center,
                                        padding: EdgeInsets.symmetric(
                                            vertical:
                                            getProportionateScreenHeight(10)),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(8),
                                          color: primaryOrange,
                                        ),
                                        child: Text(
                                          'CREATE EVENT',
                                          style: GoogleFonts.poppins(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 12),
                                        ),
                                      ),
                                    ),
                                ],
                                SizedBox(
                                  height: getProportionateScreenHeight(16),
                                ),
                                // const TodaysBookingList()

                                if(UserSimplePreference.checkStaffPermission("VIEW_FIELD_BOOKINGS"))
                                ...[
                                  Text(
                                    'Upcoming Bookings',
                                    style: GoogleFonts.poppins(
                                        fontSize: 16,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w600),
                                  ),
                                  SizedBox(
                                    height: getProportionateScreenHeight(12),
                                  ),
                                  if (value.todayBookings.isEmpty)
                                    const Center(
                                        child: Text("There is no booking today",
                                            style: TextStyle(color: Colors.grey))),
                                  if (value.todayBookings.isNotEmpty)
                                    SizedBox(
                                      // height: SizeConfig.screenHeight * 0.2,
                                      child: ListView.builder(
                                          padding: EdgeInsets.zero,
                                          physics: NeverScrollableScrollPhysics(),
                                          shrinkWrap: true,
                                          itemCount: value.todayBookings.length,
                                          itemBuilder: (context, index) {
                                            return GestureDetector(
                                              onTap: () {
                                                pushScreen(context,
                                                    screen: BookingDetailPage(
                                                      bookingId: value
                                                          .todayBookings[index].id,
                                                    ),
                                                    withNavBar: false);
                                              },
                                              child: todayBooking(
                                                  value.todayBookings[index]),
                                            );
                                          }),
                                    ),
                                ],
                                SizedBox(
                                  height: getProportionateScreenHeight(160),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }),
        ));
  }

  Widget todayBooking(OngoingBooking data) {
    return GestureDetector(
      onTap: () {
        // Provider.of<BookingProvider>(context, listen: false)
        //     .getBookingDetails("0", data.id.toString());

        pushScreen(context,
            withNavBar: false,
            screen: BookingDetailPage(
              bookingId: data.id,
            ));
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
            color: const Color(0xFFF7F7F7),
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  offset: const Offset(0, 3),
                  blurRadius: 1)
            ]),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: data.fieldImage != null && data.fieldImage!.isNotEmpty
                      ? CachedNetworkImage(
                          imageUrl: data.fieldImage!,
                          fit: BoxFit.cover,
                          height: getProportionateScreenHeight(50),
                          width: getProportionateScreenHeight(50),
                        )
                      : Image.asset(
                          "assets/images/poster.png",
                          fit: BoxFit.cover,
                          height: getProportionateScreenHeight(50),
                          width: getProportionateScreenHeight(50),
                        ),
                ),
                SizedBox(
                  width: getProportionateScreenWidth(11),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.fieldName,
                      style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.black,
                          fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(
                      height: 3,
                    ),
                    Text(
                      data.bookingId,
                      style: GoogleFonts.poppins(
                          fontSize: 10,
                          color: const Color(0xFF606063),
                          fontWeight: FontWeight.w600),
                    )
                  ],
                )
              ],
            ),
            Column(
              children: [
                Text(
                  DateFormat('d-MMM').format(data.bookingDate),
                  style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: primaryOrange,
                      fontWeight: FontWeight.w600),
                ),
                Text(
                  "${DateFormat('h:ma').format(DateFormat('hh:mm:ss').parse(data.startTime))} - ${DateFormat('h:ma').format(DateFormat('hh:mm:ss').parse(data.endTime))}",
                  style: GoogleFonts.poppins(
                      fontSize: 10,
                      color: const Color(0xFF606063),
                      fontWeight: FontWeight.w600),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
