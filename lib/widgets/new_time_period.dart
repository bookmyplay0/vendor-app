import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/time_period_provider.dart';
import '../utils/constants.dart';
import 'package:google_fonts/google_fonts.dart';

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
        ? const Center(
            child: CircularProgressIndicator(
              color: primaryOrange,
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
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    childAspectRatio: 1.3,
                  ),
                  itemCount: provider.visibleTimeSlots.length,
                  itemBuilder: (context, parentIndex) {
                    final slot = provider.visibleTimeSlots[parentIndex];
                    final isSelected = provider.isSlotSelected(slot);
                    final isBooked = slot.isBooked;
                    return GestureDetector(
                      onTap: !isBooked && widget.isClickable!
                          ? () => provider.toggleSlotSelection(slot)
                          : null,
                      child: AnimatedContainer(
                        duration: Duration(milliseconds: 200),
                        decoration: BoxDecoration(
                          color: isBooked
                              ? Color(0xFFE7E7E7)
                              : isSelected
                                  ? primaryOrange
                                  : Colors.white,
                          borderRadius: BorderRadius.circular(14),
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
