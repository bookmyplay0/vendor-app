import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/time_period_provider.dart';
import '../utils/constants.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/offline_booking_provider.dart';

class NewTimePeriod extends StatefulWidget {
  const NewTimePeriod({
    required this.fieldId,
    required this.date,
    this.isClickable = true,
    super.key,
  });

  final int fieldId;
  final DateTime date;
  final bool? isClickable;

  @override
  State<NewTimePeriod> createState() => _NewTimePeriodState();
}

class _NewTimePeriodState extends State<NewTimePeriod>
    with TickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final provider = Provider.of<TimePeriodProvider>(context, listen: false);
      provider.fetchTimeSlot(widget.date, widget.fieldId);
    });
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TimePeriodProvider>(context, listen: true);

    return provider.isTimeLoading
        ? Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
            child: GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 1.3,
              ),
              itemCount: 6, // Show 6 skeletons
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(14),
                  ),
                  margin: EdgeInsets.symmetric(vertical: 4, horizontal: 2),
                  child: Center(
                    child: Container(
                      width: 60,
                      height: 16,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                );
              },
            ),
          )
        : provider.timeSlots.isEmpty
            ? const Center(child: Text('No slots found for selected date'))
            : Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 16,
                    childAspectRatio: 1.5,
                  ),
                  itemCount: provider.visibleTimeSlots.length,
                  itemBuilder: (context, parentIndex) {
                    final slot = provider.visibleTimeSlots[parentIndex];
                    final isSelected = provider.isSlotSelected(slot);
                    final isBooked = slot.isBooked;
                    return GestureDetector(
                      onTap: !isBooked && widget.isClickable!
                          ? () {
                              provider.toggleSlotSelection(slot);
                              // After toggling, update OfflineBookingProvider with the selected time
                              final timeProvider =
                                  Provider.of<TimePeriodProvider>(context,
                                      listen: false);
                              final bookingProvider =
                                  Provider.of<OfflineBookingProvider>(context,
                                      listen: false);
                              if (timeProvider.startTime.isNotEmpty &&
                                  timeProvider.endTime.isNotEmpty) {
                                // Convert to DateTime using widget.date and the selected time strings
                                DateTime start = DateTime.parse(
                                  '${widget.date.year.toString().padLeft(4, '0')}-'
                                  '${widget.date.month.toString().padLeft(2, '0')}-'
                                  '${widget.date.day.toString().padLeft(2, '0')} '
                                  '${timeProvider.startTime}',
                                );
                                DateTime end = DateTime.parse(
                                  '${widget.date.year.toString().padLeft(4, '0')}-'
                                  '${widget.date.month.toString().padLeft(2, '0')}-'
                                  '${widget.date.day.toString().padLeft(2, '0')} '
                                  '${timeProvider.endTime}',
                                );
                                bookingProvider.setStartAndEndTime(start, end);
                              } else {
                                bookingProvider.setStartAndEndTime(null, null);
                              }
                            }
                          : null,
                      child: AnimatedContainer(
                        duration: Duration(milliseconds: 200),
                        decoration: BoxDecoration(
                          color: isBooked
                              ? Color(0xFFE7E7E7)
                              : isSelected
                                  ? primaryOrange
                                  : Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            if (isSelected)
                              BoxShadow(
                                color: primaryOrange.withOpacity(0.18),
                                blurRadius: 10,
                                offset: Offset(0, 4),
                              ),
                            BoxShadow(
                              color: Colors.black.withOpacity(0.04),
                              blurRadius: 4,
                              offset: Offset(0, 2),
                            ),
                          ],
                          border: Border.all(
                            color: isSelected
                                ? primaryOrange
                                : isBooked
                                    ? borderGrey.withOpacity(0.4)
                                    : borderGrey.withOpacity(0.2),
                            width: isSelected ? 2 : 1,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 6),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  DateFormat("hh mm a").format(
                                      DateFormat("HH:mm:ss")
                                          .parse(slot.timeCategory!.startTime)),
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w600,
                                    color: isSelected
                                        ? Colors.white
                                        : isBooked
                                            ? borderGrey
                                            : Colors.black87,
                                    fontSize: 13,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  'to',
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w400,
                                    color: isSelected
                                        ? Colors.white70
                                        : isBooked
                                            ? borderGrey
                                            : Colors.black54,
                                    fontSize: 11,
                                  ),
                                ),
                                Text(
                                  DateFormat("hh mm a").format(
                                      DateFormat("HH:mm:ss")
                                          .parse(slot.timeCategory!.endTime)),
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w600,
                                    color: isSelected
                                        ? Colors.white
                                        : isBooked
                                            ? borderGrey
                                            : Colors.black87,
                                    fontSize: 13,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              );
  }
}
