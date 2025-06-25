import 'package:RegisterMyPlayOwner/view/dashboard/dashboard_page.dart';
import 'package:RegisterMyPlayOwner/view/profile_page.dart';
import 'package:RegisterMyPlayOwner/view/staff/service/staff_provider.dart';
import 'package:RegisterMyPlayOwner/view/vendor_dashboard.dart';
import 'package:RegisterMyPlayOwner/view/wallet_transactions_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/event_provider.dart';
import '../utils/shared_preferences.dart';
import '../utils/size_config.dart';
import '../utils/constants.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'booking_detail_page.dart';
import 'bookings_page.dart';
import 'event_details_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  final List<Widget> _pages = [
    const DashboardPage(),
    const BookingsPage(),
    const WalletTransactionsPage(),
    const ProfilePage(),
  ];

  @override
  void initState() {
    super.initState();
    context
        .read<StaffProvider>()
        .saveVendorFcmToken(UserSimplePreference.getFcmToken());

    String type = UserSimplePreference.getType();
    int typeId = UserSimplePreference.getTypeId();

    if (type.isNotEmpty) {
      UserSimplePreference.setType("");
      UserSimplePreference.setTypeId(-1);
      if (typeId != -1) {
        if (type == "BOOKING") {
          //Open booking details page
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => BookingDetailPage(bookingId: typeId),
            ),
          );
        } else if (type == "EVENT_BOOKING") {
          //Open event details page
          context.read<EventProvider>().getEventById(typeId);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const EventDetailsPage(),
            ),
          );
        }
      }
      type = "";
      typeId = -1;
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _pageController.jumpToPage(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: _pages,
      ),
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _selectedIndex,
          selectedItemColor: primaryOrange,
          unselectedItemColor: Colors.grey[400],
          selectedFontSize: 12,
          unselectedFontSize: 12,
          selectedLabelStyle: textStyle(
              fontSize: 12, color: primaryOrange, fontWeight: FontWeight.w600),
          unselectedLabelStyle: textStyle(
              fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w400),
          onTap: _onItemTapped,
          items: [
            BottomNavigationBarItem(
              icon: Image.asset(
                _selectedIndex == 0
                    ? 'assets/icons/home-fill.png'
                    : 'assets/icons/home.png',
                width: SizeConfig.screenWidth * 0.07,
                height: SizeConfig.screenWidth * 0.07,
                color: _selectedIndex == 0
                    ? primaryOrange
                    : Colors.black.withOpacity(0.5),
              ),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                _selectedIndex == 1
                    ? 'assets/icons/booking-fill.png'
                    : 'assets/icons/booking.png',
                width: SizeConfig.screenWidth * 0.07,
                height: SizeConfig.screenWidth * 0.07,
                color: _selectedIndex == 1
                    ? primaryOrange
                    : Colors.black.withOpacity(0.5),
              ),
              label: 'Bookings',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                _selectedIndex == 2
                    ? 'assets/icons/rwallet-fill.png'
                    : 'assets/icons/rwallet.png',
                width: SizeConfig.screenWidth * 0.07,
                height: SizeConfig.screenWidth * 0.07,
                color: _selectedIndex == 2
                    ? primaryOrange
                    : Colors.black.withOpacity(0.7),
              ),
              label: 'Wallet',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                _selectedIndex == 3
                    ? 'assets/icons/avatar-fill.png'
                    : 'assets/icons/avatar.png',
                width: SizeConfig.screenWidth * 0.07,
                height: SizeConfig.screenWidth * 0.07,
                color: _selectedIndex == 3
                    ? primaryOrange
                    : Colors.black.withOpacity(0.5),
              ),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
