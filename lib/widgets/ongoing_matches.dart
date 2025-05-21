import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';
import 'package:futsal_arena_vendor/view/booking_detail_page.dart';
import 'package:futsal_arena_vendor/widgets/playing_status.dart';
import 'package:intl/intl.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import '../models/dashboard_model.dart';
import '../utils/size_config.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carousel_slider/carousel_slider.dart';


class OngoingMatchesSlider extends StatefulWidget {
  final List<OngoingBooking> onGoingBookings;
  const OngoingMatchesSlider({required this.onGoingBookings, super.key});

  @override
  State<OngoingMatchesSlider> createState() => _OngoingMatchesSliderState();
}

class _OngoingMatchesSliderState extends State<OngoingMatchesSlider> {
  final CarouselController _controller = CarouselController();
  int _currentIndex = 0;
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
  void initState() {
    super.initState();

    print("Ongoing booking data");
    var vv = widget.onGoingBookings.first;

    print(vv.id);
    print(vv.name);
    print(vv.bookingId);
    print(vv.bookingDate);
    print(vv.startTime);
    print(vv.endTime);
    print(vv.fieldName);
    print(vv.userProfile);
    print(vv.fieldImage);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
          // carouselController: _controller,
          options: CarouselOptions(
            height: getProportionateScreenHeight(100),
            autoPlay: false,
            enlargeCenterPage: true,
            viewportFraction: 0.95,
            onPageChanged: (index, reason) {
              setState(() => _currentIndex = index);
            },
          ), items: widget.onGoingBookings.map((booking){
          final image = (booking.fieldImage != null && booking.fieldImage!.isNotEmpty)
              ? CachedNetworkImage(
            imageUrl: booking.fieldImage!,
            fit: BoxFit.cover,
          )
              : Image.asset("assets/images/poster.png", fit: BoxFit.cover);

          return GestureDetector(
            onTap: () {
              pushScreen(context,
                  screen: BookingDetailPage(bookingId: booking.id),
                  withNavBar: false);
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 5),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: SizedBox(
                      height: getProportionateScreenHeight(78),
                      width: getProportionateScreenWidth(66),
                      child: image,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          booking.fieldName,
                          style: GoogleFonts.poppins(
                              fontSize: 14, fontWeight: FontWeight.w700),
                        ),
                        Text(
                          booking.teamTitle ?? '',
                          style: GoogleFonts.poppins(
                              fontSize: 8,
                              color: secondaryGrey,
                              fontWeight: FontWeight.w600),
                        ),
                        Row(
                          children: [
                            Text(
                              '${DateFormat('h:ma').format(DateFormat('HH:mm:ss').parse(booking.startTime))} - '
                                  '${DateFormat('h:ma').format(DateFormat('HH:mm:ss').parse(booking.endTime))}',
                              style: GoogleFonts.poppins(
                                  fontSize: 8,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xFF606063)),
                            ),
                            const SizedBox(width: 10),
                            RefreshingPlayingStatus(
                              endTime:
                              "${DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.parse(booking.bookingDate.toIso8601String()+" "+booking.endTime))}",
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: widget.onGoingBookings.asMap().entries.map((entry) {
            return GestureDetector(
              // onTap: () => _controller.animateTo(entry.key.toDouble(), duration: Duration(milliseconds: 500), curve: Curves.easeInOut),
              child: Container(
                width: _currentIndex == entry.key ? 10.0 : 5.0,
                height: 5.0,
                margin: const EdgeInsets.symmetric(horizontal: 4.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: _currentIndex == entry.key
                      ? primaryOrange
                      : Colors.grey.shade300,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
