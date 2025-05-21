import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/utils/shared_preferences.dart';
import 'package:futsal_arena_vendor/view/bookings_page.dart';
import 'package:futsal_arena_vendor/view/profile_page.dart';
import 'package:futsal_arena_vendor/view/staff/service/staff_provider.dart';
import 'package:futsal_arena_vendor/view/vendor_dashboard.dart';
import 'package:futsal_arena_vendor/view/wallet_transactions_page.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';
import '../providers/event_provider.dart';
import '../utils/size_config.dart';
import '../utils/constants.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'booking_detail_page.dart';
import 'event_details_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {

  @override
  void initState() {
    super.initState();
    context.read<StaffProvider>().saveVendorFcmToken(UserSimplePreference.getFcmToken());

    String type=UserSimplePreference.getType();
    int typeId= UserSimplePreference.getTypeId();

    if(type.isNotEmpty){
      UserSimplePreference.setType("");
      UserSimplePreference.setTypeId(-1);
      if(typeId!=-1){
        if(type=="BOOKING"){
          //Open booking details page
          pushScreen(
              context,
              screen: BookingDetailPage(bookingId: typeId),
              withNavBar: true
          );
        }else if(type=="EVENT_BOOKING"){
          //Open event details page
          context.read<EventProvider>().getEventById(typeId);
          pushScreen(context, screen: const EventDetailsPage(), withNavBar: false);
        }
      }
      type="";
      typeId=-1;
    }
  }


  @override
  Widget build(BuildContext context) {
    PersistentTabController controller;

    controller = PersistentTabController(initialIndex: 0);

    return PersistentTabView(
      navBarHeight: SizeConfig.screenHeight * 0.08,
      controller: controller,
      tabs: _tabConfig(),
      backgroundColor: Colors.white, // Default is Colors.white.
      handleAndroidBackButtonPress: true, // Default is true.
      resizeToAvoidBottomInset:
          true, // This needs to be true if you want to move up the screen when keyboard appears. Default is true.
      stateManagement: false, // Default is true.
      navBarBuilder: (navBarConfig) => Style8BottomNavBar(
        navBarConfig: navBarConfig,
      ),// Choose the nav bar style with this property.
    );
  }
}


List<PersistentTabConfig>_tabConfig (){
  return [
    PersistentTabConfig(screen: VendorDashboard(), item: ItemConfig(
        icon: Icon(Icons.home_rounded),title: "Home",
      activeForegroundColor: primaryOrange,
      inactiveForegroundColor: primaryOrange,
      activeColorSecondary: primaryOrange.withOpacity(0.2),
      inactiveIcon: Icon(Icons.home_outlined),
      iconSize: SizeConfig.screenWidth * 0.07
    ),),
    PersistentTabConfig(screen: BookingsPage(), item: ItemConfig(
        icon: Icon(Icons.calendar_today),title: "Bookings",
        activeForegroundColor: primaryOrange,
        inactiveIcon: Icon(Icons.calendar_today_outlined),
        inactiveForegroundColor: primaryOrange,
        activeColorSecondary: primaryOrange.withOpacity(0.2),
        iconSize: SizeConfig.screenWidth * 0.07
    ),),
    PersistentTabConfig(screen: WalletTransactionsPage(), item: ItemConfig(
        icon: SizedBox(
            height: SizeConfig.screenWidth * 0.07,
            width: SizeConfig.screenWidth * 0.07,
            child: SvgPicture.asset('assets/icons/wallet_filled.svg',color: primaryOrange,)),title: "Wallet",
        activeForegroundColor: primaryOrange,
        inactiveIcon: SvgPicture.asset('assets/icons/wallet_outlined.svg'),
        inactiveForegroundColor: primaryOrange,
        activeColorSecondary: primaryOrange.withOpacity(0.2),
        iconSize: SizeConfig.screenWidth * 0.07
    ),),
    PersistentTabConfig(screen: ProfilePage(), item: ItemConfig(
        icon: Icon(Icons.person),title: "Profile",
        activeForegroundColor: primaryOrange,
        inactiveIcon: Icon(Icons.person_outline_rounded),
        inactiveForegroundColor: primaryOrange,
        activeColorSecondary: primaryOrange.withOpacity(0.2),
        iconSize: SizeConfig.screenWidth * 0.07
    ),),
  ];
}