import 'package:RegisterMyPlayOwner/widgets/modern_section_header.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:RegisterMyPlayOwner/utils/size_config.dart';

class DashboardShimmer extends StatelessWidget {
  const DashboardShimmer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stats Shimmer
          _buildStatsShimmer(),
          const SizedBox(height: 24),
          // Action Buttons Shimmer
          _buildActionButtonsShimmer(),
          const SizedBox(height: 24),
          // Upcoming Bookings Shimmer
          _buildSectionShimmer("Upcoming Bookings", 3),
          const SizedBox(height: 16),
          // My Fields Shimmer
          _buildSectionShimmer("My Fields", 1, isHorizontal: true),
          const SizedBox(height: 24),
          // Events Shimmer
          _buildSectionShimmer("Upcoming Events", 2),
        ],
      ),
    );
  }

  Widget _buildStatsShimmer() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        children: [
          // Stats Row 1
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStatItemShimmer(),
              _buildStatItemShimmer(),
              _buildStatItemShimmer(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItemShimmer() {
    return Container(
      width: getProportionateScreenWidth(100),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            width: 60,
            height: 20,
            color: Colors.white,
          ),
          const SizedBox(height: 4),
          Container(
            width: 40,
            height: 14,
            color: Colors.white,
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtonsShimmer() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(3, (index) => _buildActionButtonShimmer()),
      ),
    );
  }

  Widget _buildActionButtonShimmer() {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: 50,
          height: 12,
          color: Colors.white,
        ),
      ],
    );
  }

  Widget _buildSectionShimmer(String title, int itemCount,
      {bool isHorizontal = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: ModernSectionHeader(
              title: isHorizontal ? 'My Fields' : 'Events',
              actionText: isHorizontal ? 'View All' : null,
            ),
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 300, // Match carousel height + margin
          child: isHorizontal
              ? ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.only(bottom: 8, top: 8),
                  itemCount: 2,
                  itemBuilder: (context, index) =>
                      _buildHorizontalItemShimmer(),
                )
              : ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: itemCount,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemBuilder: (context, index) => _buildVerticalItemShimmer(),
                ),
        ),
      ],
    );
  }

  Widget _buildVerticalItemShimmer() {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  height: 16,
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 6),
                ),
                Container(
                  width: 100,
                  height: 12,
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 4),
                ),
                Container(
                  width: 80,
                  height: 12,
                  color: Colors.white,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHorizontalItemShimmer() {
    return Container(
      height: 300,
      margin: const EdgeInsets.only(right: 0, left: 16, bottom: 16, top: 8),
      child: Card(
        elevation: 4,
        shadowColor: Colors.grey.withOpacity(0.3),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        clipBehavior: Clip.antiAlias,
        child: Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Background image placeholder with shimmer
              Container(
                color: Colors.grey[200],
              ),
              // Gradient overlay
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.black.withOpacity(0.7), Colors.transparent],
                    begin: Alignment.bottomCenter,
                    end: Alignment.center,
                  ),
                ),
              ),
              // Content
              Positioned(
                bottom: 12,
                left: 12,
                right: 12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Container(
                      width: 160,
                      height: 20,
                      color: Colors.white,
                      margin: const EdgeInsets.only(bottom: 8),
                    ),
                    // Subtitle
                    Container(
                      width: 120,
                      height: 16,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Shimmer for the app bar stats
class AppBarStatsShimmer extends StatelessWidget {
  const AppBarStatsShimmer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      child: Column(
        children: [
          SizedBox(
              height: kToolbarHeight + MediaQuery.of(context).padding.top - 10),
          Expanded(
            child: Shimmer.fromColors(
              baseColor: Colors.white.withOpacity(0.2),
              highlightColor: Colors.white.withOpacity(0.3),
              child: Container(
                margin:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                padding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Container(
                      width: 120,
                      height: 18,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 12),
                    // Stats row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildStatShimmer(Icons.currency_rupee),
                        _buildDivider(),
                        _buildStatShimmer(Icons.calendar_today),
                        _buildDivider(),
                        _buildStatShimmer(Icons.access_time),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatShimmer(IconData icon) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Icon
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Icon(icon, size: 16, color: Colors.transparent),
          ),
          const SizedBox(height: 8),
          // Number
          Container(
            width: 60,
            height: 22,
            margin: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(height: 8),
          // Label
          Container(
            width: 40,
            height: 10,
            margin: const EdgeInsets.only(top: 2),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 30,
      width: 1,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      color: Colors.white.withOpacity(0.2),
    );
  }
}
