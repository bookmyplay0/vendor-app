import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:RegisterMyPlayOwner/models/dashboard_model.dart';
import 'package:RegisterMyPlayOwner/utils/size_config.dart';

class BookingCard extends StatelessWidget {
  final OngoingBooking booking;
  final VoidCallback? onTap;
  final bool showDetails;

  const BookingCard({
    Key? key,
    required this.booking,
    this.onTap,
    this.showDetails = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.0),
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(color: Colors.grey.shade200, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.07),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            _buildImage(),
            const SizedBox(width: 12),
            Expanded(child: _buildTextDetails()),
          ],
        ),
      ),
    );
  }

  Widget _buildImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8.0),
      child: booking.fieldImage != null && booking.fieldImage!.isNotEmpty
          ? CachedNetworkImage(
              imageUrl: booking.fieldImage!,
              fit: BoxFit.cover,
              height: getProportionateScreenHeight(65),
              width: getProportionateScreenHeight(65),
              placeholder: (context, url) => Container(
                color: Colors.grey[200],
                child: const Center(child: CircularProgressIndicator(strokeWidth: 2.0)),
              ),
              errorWidget: (context, url, error) => Container(
                color: Colors.grey[200],
                child: const Icon(Icons.sports_soccer, color: Colors.grey),
              ),
            )
          : Image.asset(
              "assets/images/poster.png",
              fit: BoxFit.cover,
              height: getProportionateScreenHeight(65),
              width: getProportionateScreenHeight(65),
            ),
    );
  }

  Widget _buildTextDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          booking.fieldName,
          style: GoogleFonts.poppins(
            fontSize: 14,
            color: Colors.black87,
            fontWeight: FontWeight.w600,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Text(
          "ID: ${booking.bookingId}",
          style: GoogleFonts.poppins(
            fontSize: 11,
            color: Colors.grey.shade600,
            fontWeight: FontWeight.w500,
          ),
        ),
        if (showDetails) ...[
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.calendar_today, size: 12, color: Colors.grey.shade700),
              const SizedBox(width: 6),
              Text(
                DateFormat('d MMM, yyyy').format(booking.bookingDate),
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: const Color(0xFFFF6B00),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.access_time, size: 12, color: Colors.grey.shade700),
              const SizedBox(width: 6),
              Text(
                "${_formatTime(booking.startTime)} - ${_formatTime(booking.endTime)}",
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: Colors.grey.shade700,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  String _formatTime(String timeString) {
    try {
      final time = DateFormat('HH:mm:ss').parse(timeString);
      return DateFormat('h:mma').format(time).toLowerCase();
    } catch (e) {
      return timeString;
    }
  }
}
