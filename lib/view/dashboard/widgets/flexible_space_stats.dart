import 'package:RegisterMyPlayOwner/utils/shared_preferences.dart';
import 'package:RegisterMyPlayOwner/view/dashboard/utils/dashboard_extensions.dart';
import 'package:RegisterMyPlayOwner/widgets/dashboard_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:RegisterMyPlayOwner/providers/dashboard_provider.dart';
import 'package:RegisterMyPlayOwner/models/dashboard_model.dart';
import 'package:RegisterMyPlayOwner/utils/constants.dart';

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
            style: textStyle(
              color: Colors.white.withValues(alpha: 0.9),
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
                  "rupee-symbol.png",
                ),
              ),
              Container(
                height: 30,
                width: 1,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                color: Colors.white.withValues(alpha: 0.2),
              ),
              Expanded(
                child: _buildStatItem(
                  '${earningData!.bookingCount}',
                  'Bookings',
                  "calendar-circle.png",
                ),
              ),
              Container(
                height: 30,
                width: 1,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                color: Colors.white.withValues(alpha: 0.2),
              ),
              Expanded(
                child: _buildStatItem(
                  '${earningData!.hourTotal.toStringAsFixed(1)}h',
                  'Hours',
                  "clock.png",
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  IconData _getFallbackIcon(String name) {
    // Remove the file extension for comparison
    final baseName = name.replaceAll('.png', '');

    switch (baseName) {
      case 'rupee-symbol':
        return Icons.currency_rupee;
      case 'calendar-silhouette':
        return Icons.calendar_today;
      case 'clock':
        return Icons.access_time;
      default:
        return Icons.error;
    }
  }

  Widget _buildStatItem(String value, String label, String name) {
    // Handle different value formats based on label
    bool isHours = label.toLowerCase().contains('hour');

    // Extract number and symbols
    final number = value.replaceAll(RegExp(r'[^0-9.]'), '');
    final prefix = isHours ? '' : value.replaceAll(RegExp(r'[0-9.]'), '');
    final suffix = isHours ? 'h' : '';

    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Image.asset(
            'assets/icons/$name',
            package: null,
            width: 36,
            height: 36,
            color: Colors.white.withValues(alpha: 0.9),
            errorBuilder: (context, error, stackTrace) => Icon(
              _getFallbackIcon(name),
              size: 20,
              color: Colors.white.withValues(alpha: 0.9),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (prefix.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 1, right: 1),
                child: Text(
                  prefix,
                  style: textStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.normal,
                    height: 1.1,
                  ),
                ),
              ),
            Text(
              number,
              style: textStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
                height: 1.1,
              ),
            ),
            if (suffix.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 2, left: 1),
                child: Text(
                  suffix,
                  style: textStyle(
                    color: Colors.white,
                    fontSize: 12,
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
          style: textStyle(
            color: Colors.white.withValues(alpha: 0.8),
            fontSize: 9,
            letterSpacing: 0.5,
            fontWeight: FontWeight.w500,
            height: 1.1,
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

    // Show shimmer if loading or if we haven't initialized yet
    if (dashboardProvider.isLoading || !dashboardProvider.hasInitialized) {
      return const AppBarStatsShimmer();
    }

    // Show loading text if we have initialized but no earnings data
    if (dashboardProvider.todayEarning == null &&
        dashboardProvider.weeklyEarning == null) {
      return Center(
        child: Text(
          'Please wait...',
          style: textStyle(color: Colors.white70, fontSize: 14),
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
