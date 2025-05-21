import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/providers/booking_provider.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';
import 'package:futsal_arena_vendor/utils/size_config.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class TodaysBookingList extends StatelessWidget {
  const TodaysBookingList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Today\'s Bookings',
          style: GoogleFonts.poppins(
              fontSize: 16, color: Colors.black, fontWeight: FontWeight.w600),
        ),
        SizedBox(
          height: getProportionateScreenHeight(12),
        ),
        Consumer<BookingProvider>(
            builder: (context, bookingProviderModel, child) {
          return Expanded(
            child: ListView.builder(
                shrinkWrap: false,
                itemCount: bookingProviderModel.bookings.length,
                itemBuilder: (context, index) {
                  return Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                        color: const Color(0xFFF7F7F7),
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              offset: const Offset(0, 3),
                              blurRadius: 1)
                        ]),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: CachedNetworkImage(
                                imageUrl: bookingProviderModel
                                    .bookings[index].field.imageUrl,
                                fit: BoxFit.cover,
                                height: getProportionateScreenHeight(50),
                                width: getProportionateScreenHeight(50),
                              ),
                            ),
                            SizedBox(
                              width: getProportionateScreenWidth(11),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  bookingProviderModel
                                      .bookings[index].field.fieldName,
                                  style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w600),
                                ),
                                const SizedBox(
                                  height: 3,
                                ),
                                Text(
                                  bookingProviderModel
                                      .bookings[index].bookingUserName,
                                  style: GoogleFonts.poppins(
                                      fontSize: 10,
                                      color: const Color(0xFF606063),
                                      fontWeight: FontWeight.w600),
                                )
                              ],
                            )
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              '07-June',
                              style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  color: primaryOrange,
                                  fontWeight: FontWeight.w600),
                            ),
                            Text(
                              '06PM-08PM',
                              style: GoogleFonts.poppins(
                                  fontSize: 10,
                                  color: const Color(0xFF606063),
                                  fontWeight: FontWeight.w600),
                            )
                          ],
                        )
                      ],
                    ),
                  );
                }),
          );
        })
      ],
    );
  }
}
