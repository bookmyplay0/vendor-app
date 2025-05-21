import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/providers/event_provider.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';
import 'package:futsal_arena_vendor/utils/size_config.dart';
import 'package:futsal_arena_vendor/view/create_event_page.dart';
import 'package:futsal_arena_vendor/view/event_details_page.dart';
import 'package:futsal_arena_vendor/widgets/playing_status.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

import '../models/dashboard_model.dart';

class EventsSlider extends StatefulWidget {
  final List<UpcomingEvent> upcomingEvents;
  const EventsSlider({required this.upcomingEvents,super.key});

  @override
  State<EventsSlider> createState() => _EventsSliderState();
}

class _EventsSliderState extends State<EventsSlider> {

  int calculateDaysBetweenDates(DateTime startDate, DateTime endDate) {
    // Calculate the difference between the two dates
    Duration difference = endDate.difference(startDate);

    // Convert the difference to days
    int days = difference.inDays;

    return days;
  }

  int _currentPage = 0;

  AnimatedContainer _buildPageIndicator({int? index}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        color: index == _currentPage ? primaryOrange : Colors.grey.shade300,
      ),
      margin: const EdgeInsets.only(right: 5),
      height: 5,
      curve: Curves.easeIn,
      width: _currentPage == index ? 10 : 5,
    );
  }

  @override
  Widget build(BuildContext context) {

    final eventProviderModel = Provider.of<EventProvider>(context,listen: false);
    return
          SizedBox(
            height: getProportionateScreenHeight(130),
            child: Column(
              children: [
                Expanded(
                  child: CarouselSlider.builder(
                    itemCount: widget.upcomingEvents.length,
                    itemBuilder: (context, index, realIndex) {
                      final event = widget.upcomingEvents.elementAt(index);
                      return GestureDetector(
                        onTap: () {
                          eventProviderModel.getEventById(event.id);
                          pushScreen(context, screen: const EventDetailsPage(), withNavBar: false);
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              CachedNetworkImage(
                                imageUrl: event.image,
                                fit: BoxFit.cover,
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.3),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text(
                                      event.eventTitle,
                                      style: GoogleFonts.poppins(
                                          fontSize: 12,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600),
                                    ),
                                    Text(
                                      event.description,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.poppins(
                                          fontSize: 10,
                                          color: const Color(0xFFD9D9D9),
                                          fontWeight: FontWeight.w600),
                                    ),
                                    const SizedBox(height: 4),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'On ${DateFormat('d-MMM').format(event.startDate)}, Starts at ${DateFormat('hh:mma').format(DateFormat('hh:mm:ss').parse(event.startTime))}',
                                          style: GoogleFonts.poppins(
                                              fontSize: 8,
                                              color: const Color(0xFFD9D9D9),
                                              fontWeight: FontWeight.w600),
                                        ),
                                        if (event.eventDeadline != null)
                                          RefreshingPlayingStatus(
                                            endTime: DateFormat("yyyy-MM-dd HH:mm:ss").format(event.eventDeadline!),
                                            isDetailPage: true,
                                            fontSize: 10,
                                            isEventPage: true,
                                          )
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                    options: CarouselOptions(
                      height: 200, // adjust based on your design
                      viewportFraction: 0.98,
                      enlargeCenterPage: true,
                      onPageChanged: (index, reason) {
                        setState(() {
                          _currentPage = index;
                        });
                      },
                    ),
                  ),
                ),
                SizedBox(
                  height: getProportionateScreenHeight(8),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                      widget.upcomingEvents.length,
                          (index) => _buildPageIndicator(index: index)
                  ),
                ),
              ],
            ),
          );

  }
}
