import 'package:RegisterMyPlayOwner/widgets/playing_status.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

import '../models/dashboard_model.dart';
import '../providers/event_provider.dart';
import '../utils/constants.dart';
import '../utils/size_config.dart';
import '../view/event_details_page.dart';

class EventsSlider extends StatefulWidget {
  final List<UpcomingEvent> upcomingEvents;
  const EventsSlider({required this.upcomingEvents, super.key});

  @override
  State<EventsSlider> createState() => _EventsSliderState();
}

class _EventsSliderState extends State<EventsSlider> {
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: Stack(
        children: [
          CarouselSlider.builder(
            itemCount: widget.upcomingEvents.length,
            itemBuilder: (context, index, realIndex) {
              final event = widget.upcomingEvents[index];
              return _buildEventCard(context, event);
            },
            options: CarouselOptions(
              height: 220,
              viewportFraction: 1.0,
              enableInfiniteScroll: false,
              onPageChanged: (index, reason) {
                setState(() {
                  _currentPage = index;
                });
              },
            ),
          ),
          Positioned(
            bottom: 12,
            right: 32,
            child: _buildPageIndicator(),
          ),
        ],
      ),
    );
  }

  Widget _buildEventCard(BuildContext context, UpcomingEvent event) {
    final eventProvider = Provider.of<EventProvider>(context, listen: false);
    return GestureDetector(
      onTap: () {
        eventProvider.getEventById(event.id);
        pushScreen(context, screen: const EventDetailsPage(), withNavBar: false);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        child: Card(
          elevation: 4,
          shadowColor: Colors.grey.withOpacity(0.3),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            fit: StackFit.expand,
            children: [
              _buildBackgroundImage(event),
              _buildGradientOverlay(),
              _buildCardContent(event),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBackgroundImage(UpcomingEvent event) {
    return CachedNetworkImage(
      imageUrl: event.image,
      fit: BoxFit.cover,
      placeholder: (context, url) =>
          const Center(child: CircularProgressIndicator()),
      errorWidget: (context, url, error) =>
          Image.asset("assets/images/poster.png", fit: BoxFit.cover),
    );
  }

  Widget _buildGradientOverlay() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.black.withOpacity(0.7), Colors.transparent],
          begin: Alignment.bottomCenter,
          end: Alignment.center,
        ),
      ),
    );
  }

  String _capitalize(String text) {
    if (text.isEmpty) return text;
    return text.split(' ').map((word) {
      if (word.isEmpty) return word;
      return word[0].toUpperCase() + word.substring(1).toLowerCase();
    }).join(' ');
  }

  Widget _buildCardContent(UpcomingEvent event) {
    return Positioned(
      bottom: 12,
      left: 12,
      right: 12,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _capitalize(event.eventTitle),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'On ${_capitalize(DateFormat('d MMM').format(event.startDate))}, starts at ${DateFormat('h:mma').format(DateFormat('hh:mm:ss').parse(event.startTime)).toLowerCase()}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: Colors.white.withOpacity(0.9),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(widget.upcomingEvents.length, (index) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 8,
          width: _currentPage == index ? 24 : 8,
          decoration: BoxDecoration(
            color: _currentPage == index ? primaryOrange : Colors.grey.shade300,
            borderRadius: BorderRadius.circular(12),
          ),
        );
      }),
    );
  }
}
