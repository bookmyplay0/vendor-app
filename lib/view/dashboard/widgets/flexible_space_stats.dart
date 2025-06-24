import 'package:RegisterMyPlayOwner/utils/shared_preferences.dart';
import 'package:RegisterMyPlayOwner/view/dashboard/utils/dashboard_extensions.dart';
import 'package:RegisterMyPlayOwner/widgets/dashboard_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:carousel_slider/carousel_controller.dart';
import 'package:RegisterMyPlayOwner/providers/dashboard_provider.dart';
import 'package:RegisterMyPlayOwner/models/dashboard_model.dart';
import 'package:RegisterMyPlayOwner/utils/constants.dart';
import 'package:RegisterMyPlayOwner/utils/size_config.dart';

class _StatCard extends StatelessWidget {
  final String title;
  final YEarning? earningData;
  final bool isActive;

  const _StatCard({
    Key? key,
    required this.title,
    required this.earningData,
    this.isActive = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (earningData == null) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              color: Colors.white.withOpacity(0.9),
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: _buildStatItem(
                  '₹${earningData!.totalEarning}',
                  'Earnings',
                  Icons.currency_rupee,
                ),
              ),
              Container(
                height: 30,
                width: 1,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                color: Colors.white.withOpacity(0.2),
              ),
              Expanded(
                child: _buildStatItem(
                  '${earningData!.bookingCount}',
                  'Bookings',
                  Icons.calendar_today,
                ),
              ),
              Container(
                height: 30,
                width: 1,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                color: Colors.white.withOpacity(0.2),
              ),
              Expanded(
                child: _buildStatItem(
                  '${earningData!.hourTotal.toStringAsFixed(1)}h',
                  'Hours',
                  Icons.access_time,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label, IconData icon) {
    // Handle different value formats based on label
    bool isHours = label.toLowerCase().contains('hour');

    // Extract number and symbols
    final number = value.replaceAll(RegExp(r'[^0-9.]'), '');
    final prefix = isHours ? '' : value.replaceAll(RegExp(r'[0-9.]'), '');
    final suffix = isHours ? 'h' : '';

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: Icon(icon, size: 16, color: Colors.white.withOpacity(0.9)),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (prefix.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 1, right: 2),
                child: Text(
                  prefix,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.normal,
                    height: 1.1,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            Text(
              number,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
                height: 1.1,
              ),
            ),
            if (suffix.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 3, left: 3),
                child: Text(
                  suffix,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.normal,
                    height: 1.1,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          label.toUpperCase(),
          style: GoogleFonts.poppins(
            color: Colors.white.withOpacity(0.8),
            fontSize: 10,
            letterSpacing: 0.5,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class FlexibleSpaceStats extends StatefulWidget {
  const FlexibleSpaceStats({Key? key}) : super(key: key);

  @override
  State<FlexibleSpaceStats> createState() => _FlexibleSpaceStatsState();
}

class _FlexibleSpaceStatsState extends State<FlexibleSpaceStats> {
  int _currentPage = 0;
  final CarouselSliderController _carouselController =
      CarouselSliderController();

  @override
  Widget build(BuildContext context) {
    final dashboardProvider = Provider.of<DashboardProvider>(context);

    // Check for statistics permission
    if (!UserSimplePreference.checkStaffPermission("STATISTICS")) {
      return Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [primaryOrange.darken(0.1), primaryOrange.darken(0.3)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
      );
    }

    if (dashboardProvider.isLoading) {
      return const AppBarStatsShimmer();
    }

    if (dashboardProvider.todayEarning == null &&
        dashboardProvider.weeklyEarning == null) {
      return Center(
        child: Text(
          'Please wait...',
          style: GoogleFonts.poppins(color: Colors.white70, fontSize: 14),
          textAlign: TextAlign.center,
        ),
      );
    }

    final List<Widget> statCards = [];

    if (dashboardProvider.todayEarning != null) {
      statCards.add(
        _StatCard(
          title: "Today's Stats",
          earningData: dashboardProvider.todayEarning,
          isActive: _currentPage == 0,
        ),
      );
    }

    if (dashboardProvider.weeklyEarning != null) {
      statCards.add(
        _StatCard(
          title: "This Week's Stats",
          earningData: dashboardProvider.weeklyEarning,
          isActive:
              _currentPage == (dashboardProvider.todayEarning == null ? 0 : 1),
        ),
      );
    }

    return SizedBox(
      height: 180,
      child: Column(
        children: [
          // Add some space below the app bar
          SizedBox(
              height: kToolbarHeight + MediaQuery.of(context).padding.top - 10),
          // Carousel with stats
          Expanded(
            child: CarouselSlider(
              carouselController: _carouselController,
              options: CarouselOptions(
                height: double.infinity,
                viewportFraction: 1.0,
                onPageChanged: (index, reason) {
                  setState(() {
                    _currentPage = index;
                  });
                },
              ),
              items: statCards,
            ),
          ),
          // Page indicator dots
          if (statCards.length > 1)
            Container(
              margin: const EdgeInsets.only(bottom: 12, top: 8),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(statCards.length, (index) {
                  return GestureDetector(
                    onTap: () => _carouselController.animateToPage(
                      index,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    ),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: _currentPage == index ? 24 : 8,
                      height: 4,
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      decoration: BoxDecoration(
                        color: _currentPage == index
                            ? Colors.white
                            : Colors.white54,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  );
                }),
              ),
            ),
        ],
      ),
    );
  }
}
