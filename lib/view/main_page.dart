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
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        selectedItemColor: primaryOrange,
        unselectedItemColor: Colors.grey[400],
        selectedFontSize: 12,
        unselectedFontSize: 12,
        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              _selectedIndex == 0 ? Icons.home_rounded : Icons.home_outlined,
              size: SizeConfig.screenWidth * 0.07,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              _selectedIndex == 1
                  ? Icons.calendar_today
                  : Icons.calendar_today_outlined,
              size: SizeConfig.screenWidth * 0.07,
            ),
            label: 'Bookings',
          ),
          BottomNavigationBarItem(
            icon: _selectedIndex == 2
                ? SizedBox(
                    height: SizeConfig.screenWidth * 0.07,
                    width: SizeConfig.screenWidth * 0.07,
                    child: SvgPicture.asset(
                      'assets/icons/wallet_filled.svg',
                      color: _selectedIndex == 2
                          ? primaryOrange
                          : Colors.grey[400],
                    ),
                  )
                : SvgPicture.asset(
                    'assets/icons/wallet_outlined.svg',
                    height: SizeConfig.screenWidth * 0.07,
                    color: Colors.grey[400],
                  ),
            label: 'Wallet',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              _selectedIndex == 3 ? Icons.person : Icons.person_outline_rounded,
              size: SizeConfig.screenWidth * 0.07,
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
