import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/providers/offline_booking_provider.dart';
import 'package:futsal_arena_vendor/providers/time_period_provider.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../utils/constants.dart';

class NewTimePeriod extends StatefulWidget {
  const NewTimePeriod({
    required this.fieldId,
    required this.date,
    this.isClickable=true,
    super.key,
  });

  final int fieldId;
  final DateTime date;
  final bool? isClickable;

  @override
  State<NewTimePeriod> createState() => _NewTimePeriodState();
}

class _NewTimePeriodState extends State<NewTimePeriod> with TickerProviderStateMixin {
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
        : Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Center(
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            runAlignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: List.generate(provider.visibleTimeSlots.length, (parentIndex) {
              final slot = provider.visibleTimeSlots[parentIndex];
              final isSelected = provider.isSlotSelected(slot);
              final isBooked = slot.isBooked;

              return GestureDetector(
                onTap: !isBooked?() {
                  if(!widget.isClickable!){
                    return;
                  }
                  if (!isBooked) {
                    provider.toggleSlotSelection(slot);
                  }
                }:null,
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.4,
                  height: MediaQuery.of(context).size.height * 0.04,
                  margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.25),
                        offset: const Offset(0, 2),
                        blurRadius: 4,
                      ),
                    ],
                    color: isBooked?Color(0xFFE7E7E7):isSelected ? primaryOrange : Colors.white,
                  ),
                  child: Center(
                    child: Text(
                      '${DateFormat("hh:mm a").format(DateFormat("HH:mm:ss").parse(slot.timeCategory!.startTime))}-${DateFormat("hh:mm a").format(DateFormat("HH:mm:ss").parse(slot.timeCategory!.endTime))}',
                      maxLines: 1,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isSelected ? Colors.white : const Color(0xFF9EA3A7),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}
