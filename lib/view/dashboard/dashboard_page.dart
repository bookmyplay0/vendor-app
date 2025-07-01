import 'package:RegisterMyPlayOwner/view/add_field_page.dart';
import 'package:RegisterMyPlayOwner/view/booking_detail_page.dart';
import 'package:RegisterMyPlayOwner/view/create_event_page.dart';
import 'package:RegisterMyPlayOwner/view/dashboard/utils/dashboard_extensions.dart';
import 'package:RegisterMyPlayOwner/view/offline_booking_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

import 'package:RegisterMyPlayOwner/providers/dashboard_provider.dart';
import 'package:RegisterMyPlayOwner/utils/constants.dart';
import 'package:RegisterMyPlayOwner/utils/shared_preferences.dart';
import 'package:RegisterMyPlayOwner/utils/size_config.dart';
import 'package:RegisterMyPlayOwner/view/dashboard/mixins/dashboard_mixin.dart';
import 'package:RegisterMyPlayOwner/view/dashboard/widgets/booking_card.dart';
import 'package:RegisterMyPlayOwner/view/dashboard/widgets/notification_badge.dart';
import 'package:RegisterMyPlayOwner/view/dashboard/widgets/section_header.dart';
import 'package:RegisterMyPlayOwner/widgets/modern_section_header.dart';
import 'package:RegisterMyPlayOwner/view/dashboard/widgets/dashboard_action_card.dart';
import 'package:RegisterMyPlayOwner/view/dashboard/widgets/flexible_space_stats.dart';
import 'package:RegisterMyPlayOwner/view/dashboard/widgets/modern_vendor_dropdown.dart';
import 'package:RegisterMyPlayOwner/view/notifications/notification.dart';
import 'package:RegisterMyPlayOwner/widgets/dashboard_shimmer.dart';
import 'package:RegisterMyPlayOwner/view/myvendor/my_vendor_model.dart';
import 'package:RegisterMyPlayOwner/view/myvendor/my_vendor_provider.dart';
import 'package:RegisterMyPlayOwner/widgets/events_slider.dart';
import 'package:RegisterMyPlayOwner/widgets/my_fields_slider.dart';
import 'package:RegisterMyPlayOwner/widgets/ongoing_matches.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({Key? key}) : super(key: key);

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> with DashboardMixin {
  int _selectedStaffId = -1;
  MyVendorProvider? _myVendorProvider;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _myVendorProvider = Provider.of<MyVendorProvider>(context, listen: false);

    // Initialize data after the widget is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _initialize();
      }
    });
  }

  Future<void> _initialize() async {
    if (!mounted) return;

    setState(() {
      _hasError = false;
    });

    try {
      _selectedStaffId = await UserSimplePreference.getSelectedStaffId();
      await _myVendorProvider?.getMyVendors();

      if (mounted) {
        await fetchDashboardData();
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _hasError = true;
        });
      }
    }
  }

  Future<void> _onVendorChanged(MyVendorModel vendor) async {
    UserSimplePreference.setSelectedStaffId(vendor.staff_id!);
    UserSimplePreference.setSelectedVendorId(vendor.vendor_id!);
    setState(() {
      _selectedStaffId = vendor.staff_id!;
      _hasError = false;
    });
    await fetchDashboardData();
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        if (hasPermission("ADD_FIELDS"))
          DashboardActionCard(
            title: 'Add Field',
            icon: 'assets/icons/field.png',
            onTap: _navigateToAddField,
          ),
        if (hasPermission("ADD_FIELDS")) const SizedBox(width: 8),
        if (hasPermission("ADD_OFFLINE_BOOKINGS"))
          DashboardActionCard(
            title: 'Offline Booking',
            icon: 'assets/icons/appointment.png',
            onTap: _navigateToOfflineBooking,
          ),
        if (hasPermission("ADD_OFFLINE_BOOKINGS")) const SizedBox(width: 8),
        if (hasPermission("ADD_EVENTS"))
          DashboardActionCard(
            title: 'Create Event',
            icon: 'assets/icons/trophy.png',
            onTap: _navigateToCreateEvent,
          ),
      ],
    );
  }

  Widget _buildContent(DashboardProvider dashboardProvider) {
    // Show error state with retry button
    if (_hasError) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'Failed to load dashboard',
              style: textStyle(
                color: Colors.grey[600],
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Please check your connection and try again',
              style: textStyle(
                color: Colors.grey[500],
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => _initialize(),
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryOrange,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
            ),
          ],
        ),
      );
    }

    // Show shimmer if:
    // 1. Dashboard provider is loading, OR
    // 2. We haven't initialized yet and don't have any data, OR
    // 3. We have no earnings data (which is required for stats)
    if (dashboardProvider.isLoading ||
        (!dashboardProvider.hasInitialized &&
            dashboardProvider.ongoingBookings.isEmpty &&
            dashboardProvider.fields.isEmpty &&
            dashboardProvider.upcomingEvents.isEmpty) ||
        (hasPermission("STATISTICS") &&
            dashboardProvider.todayEarning == null &&
            dashboardProvider.weeklyEarning == null)) {
      return const DashboardShimmer();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: _buildActionButtons(),
        ),
        if (hasPermission("VIEW_FIELD_BOOKINGS"))
          ..._buildOngoingMatches(dashboardProvider),
        if (hasPermission("VIEW_FIELDS")) ..._buildMyFields(dashboardProvider),
        if (hasPermission("VIEW_EVENTS"))
          ..._buildEventsSection(dashboardProvider),
        if (hasPermission("VIEW_FIELD_BOOKINGS"))
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: _buildUpcomingBookings(dashboardProvider),
            ),
          ),
        SizedBox(height: MediaQuery.of(context).padding.bottom + 24),
      ],
    );
  }

  List<Widget> _buildOngoingMatches(DashboardProvider dashboardProvider) {
    return [
      const SizedBox(height: 24),
      if (dashboardProvider.ongoingBookings.isNotEmpty)
        OngoingMatchesSlider(
          onGoingBookings: dashboardProvider.ongoingBookings,
        )
      else
        Center(
          child: Text(
            "No ongoing matches",
            style: textStyle(color: Colors.grey),
          ),
        ),
    ];
  }

  List<Widget> _buildMyFields(DashboardProvider dashboardProvider) {
    return [
      const SizedBox(height: 24),
      MyFieldsSlider(fields: dashboardProvider.fields),
    ];
  }

  List<Widget> _buildEventsSection(DashboardProvider dashboardProvider) {
    return [
      const SizedBox(height: 24),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: ModernSectionHeader(
          title: 'Events',
          actionText: hasPermission("ADD_EVENT") ? 'Create Event' : null,
          actionIcon: hasPermission("ADD_EVENT") ? Icons.add : null,
          onAction: hasPermission("ADD_EVENT") ? _navigateToCreateEvent : null,
        ),
      ),
      const SizedBox(height: 12),
      if (dashboardProvider.upcomingEvents.isEmpty)
        Center(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 40.0),
            child: Text(
              "No Events Created",
              style: textStyle(color: Colors.grey),
            ),
          ),
        )
      else
        EventsSlider(upcomingEvents: dashboardProvider.upcomingEvents),
    ];
  }

  List<Widget> _buildUpcomingBookings(DashboardProvider dashboardProvider) {
    return [
      const SizedBox(height: 24),
      const SectionHeader(title: 'Upcoming Bookings'),
      const SizedBox(height: 12),
      if (dashboardProvider.todayBookings.isEmpty)
        Center(
          child: Text(
            "There are no bookings today",
            style: textStyle(color: Colors.grey),
          ),
        )
      else
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: dashboardProvider.todayBookings.length,
          itemBuilder: (context, index) {
            final booking = dashboardProvider.todayBookings[index];
            return BookingCard(
              key: ValueKey(booking.id),
              booking: booking,
              onTap: () => _navigateToBookingDetails(booking.id),
            );
          },
        ),
    ];
  }

  Future<void> _navigateToAddField() async {
    pushScreen(context, screen: AddFieldPage(), withNavBar: false);
  }

  Future<void> _navigateToOfflineBooking() async {
    pushScreen(context, screen: OfflineBookingPage(), withNavBar: false);
  }

  Future<void> _navigateToCreateEvent() async {
    pushScreen(context, screen: CreateEventPage(), withNavBar: false);
  }

  Future<void> _navigateToBookingDetails(int bookingId) async {
    pushScreen(context,
        screen: BookingDetailPage(bookingId: bookingId), withNavBar: false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Consumer<DashboardProvider>(
        builder: (context, dashboardProvider, _) {
          return RefreshIndicator(
            color: primaryOrange,
            onRefresh: onRefresh,
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  backgroundColor: primaryOrange
                      .darken(0.0), // Restore background for collapsed state
                  expandedHeight: hasPermission("STATISTICS")
                      ? SizeConfig.screenHeight * 0.3
                      : kToolbarHeight,
                  floating: false,
                  pinned: true,
                  snap: false,
                  elevation: 0, // Remove shadow for a flatter look
                  title: Text(
                    'Dashboard',
                    style: textStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  centerTitle: false,
                  actions: [
                    if (_myVendorProvider?.vendors.isNotEmpty ?? false)
                      Padding(
                        padding: const EdgeInsets.only(right: 0.0),
                        child: ModernVendorDropdown(
                          selectedStaffId: _selectedStaffId,
                          onChanged: _onVendorChanged,
                        ),
                      ),
                    Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: NotificationBadge(
                        count: dashboardProvider.notificationCount,
                        iconColor: Colors.white,
                        badgeColor: Colors.redAccent,
                        onPressed: () {
                          pushScreen(
                            context,
                            screen: NotificationPage(),
                            withNavBar: false,
                          );
                        },
                      ),
                    ),
                  ],
                  flexibleSpace: FlexibleSpaceBar(
                    background: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            primaryOrange.darken(0.0),
                            primaryOrange.darken(0.15)
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: hasPermission("STATISTICS")
                          ? const FlexibleSpaceStats()
                          : null,
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: _buildContent(dashboardProvider),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
