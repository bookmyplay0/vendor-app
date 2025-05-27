import 'dart:developer';

import 'package:flutter/material.dart';
import '../models/time_period_model.dart';
import '../services/time_period_service.dart';

class TimePeriodProvider extends ChangeNotifier {
  List<TimeModel> timeSlots = [];
  List<TimeModel> visibleTimeSlots = [];


  bool isTimeLoading = false;
  Future<void> fetchTimeSlot(DateTime date, int fieldId) async {
    if (isTimeLoading) return;
    isTimeLoading = true;
    notifyListeners();
    currentCategoryIndex = -1;
    length = 0;
    expandIndex = 0;
    currentExpandedLength = 0;
    print("timer");
    timeSlots.clear();
    timeSlots.addAll((await TimePeriodService()
        .fetchTimeslotsFromAPI(fieldId, date)));

    print("timeslot count ${timeSlots.length}");

    visibleTimeSlots.clear();
    for (var time in timeSlots) {
      visibleTimeSlots.add(
        TimeModel(
          timeCategory: time.timeCategory,
          timeSlots: time.timeSlots,
          isBooked: time.isBooked,
          isExpanded: false,
        ),
      );
    }

    print("Visible timeslot count ${visibleTimeSlots.length}");

    isTimeLoading = false;
    notifyListeners();
  }

  int length = 0;
  int expandIndex = 0;


  List<TimeModel> _selectedSlots = [];
  String _startTime = '';
  String _endTime = '';

  List<TimeModel> get selectedSlots => _selectedSlots;
  String get startTime => _startTime;
  String get endTime => _endTime;
  void set startTime(String value){
    _startTime=value;
    notifyListeners();
  }

  void set endTime(String value){
    _endTime=value;
    notifyListeners();
  }


  void toggleSlotSelection(TimeModel tappedSlot) {
    if (tappedSlot.isBooked) return;

    // CASE 1: First selection
    if (_selectedSlots.isEmpty) {
      _selectedSlots = [tappedSlot];
    }

    // CASE 2: Already selected → trim from the closer side
    else if (_selectedSlots.contains(tappedSlot)) {
      final index = _selectedSlots.indexOf(tappedSlot);

      // If it's the first element in selection
      if (index == 0) {
        _selectedSlots = _selectedSlots.sublist(1);
      }
      // If it's the last element in selection
      else if (index == _selectedSlots.length - 1) {
        _selectedSlots = _selectedSlots.sublist(0, _selectedSlots.length - 1);
      }
      // If middle → trim to nearest side (start or end)
      else {
        final distFromStart = index;
        final distFromEnd = _selectedSlots.length - index - 1;
        _selectedSlots = distFromStart <= distFromEnd
            ? _selectedSlots.sublist(index + 1)
            : _selectedSlots.sublist(0, index);
      }
    }

    // CASE 3: New slot, not selected
    else {
      final first = _selectedSlots.first;
      final last = _selectedSlots.last;

      final tappedStart = tappedSlot.timeCategory?.startTime;
      final tappedEnd = tappedSlot.timeCategory?.endTime;

      final firstStart = first.timeCategory?.startTime;
      final firstEnd = first.timeCategory?.endTime;
      final lastStart = last.timeCategory?.startTime;
      final lastEnd = last.timeCategory?.endTime;

      // Check if it fits before the first
      if (tappedEnd == firstStart) {
        _selectedSlots.insert(0, tappedSlot);
      }
      // Check if it fits after the last
      else if (tappedStart == lastEnd) {
        _selectedSlots.add(tappedSlot);
      }
      // Doesn't fit → reset to new
      else {
        _selectedSlots = [tappedSlot];
      }
    }

    // Update start & end time
    _startTime = _selectedSlots.isNotEmpty
        ? _selectedSlots.first.timeCategory?.startTime ?? ''
        : '';
    _endTime = _selectedSlots.isNotEmpty
        ? _selectedSlots.last.timeCategory?.endTime ?? ''
        : '';

    notifyListeners();
  }



  bool isSlotSelected(TimeModel slot) => _selectedSlots.contains(slot);


  int selectedIndex = -1;
  void setAllBoolsFalse() {
    for (int i = 0; i < timeSlots.length; i++) {
      timeSlots[i].isExpanded = false;
      notifyListeners();
    }
  }

  int currentExpandedLength = 0;
  int currentCategoryIndex = -1;

  void onCategoryTap(int index, TimeModel timeModel) {
    length = 0;
    notifyListeners();
    log("index: $index, "
        "visibleTimeSlots length: ${visibleTimeSlots.length}, "
        "visibleTimeSlots: ${visibleTimeSlots.map((e) => e.isBooked.toString()).join(', ')}, TimeSlots length: ${timeSlots.length}, "
        "timeSlots: ${timeSlots.map((e) => e.isBooked.toString()).join(', ')}");
    if (!visibleTimeSlots[index].isBooked) {
      if (index != 0 &&
          visibleTimeSlots[index - 1].isExpanded && visibleTimeSlots[index - 1].timeSlots!.last ==
              visibleTimeSlots[index].timeSlots!.first) {
        for (int i = 1; i < visibleTimeSlots[index].timeSlots!.length; i++) {
          visibleTimeSlots[index - 1]
              .timeSlots!
              .add(visibleTimeSlots[index].timeSlots![i]);
        }

        visibleTimeSlots.removeAt(index);
        notifyListeners();
      } else {
        //Reset the whole list and expand the selected index
        visibleTimeSlots.clear();
        for (var time in timeSlots) {
          if (time.timeCategory!.startTime ==
              timeModel.timeCategory!.startTime) {
            visibleTimeSlots.add(
              TimeModel(
                  timeCategory: time.timeCategory,
                  timeSlots: time.timeSlots,
                  isBooked: time.isBooked,
                  isExpanded: true),
            );
          } else {
            visibleTimeSlots.add(TimeModel(
                timeCategory: time.timeCategory,
                timeSlots: time.timeSlots,
                isBooked: time.isBooked,
                isExpanded: false));
          }
        }
        notifyListeners();
      }
    }
    print(length);
  }

  void clear() {
    visibleTimeSlots.clear();
    timeSlots.clear();
    _startTime="";
    _endTime="";
    selectedIndex = -1;
    notifyListeners();
  }
}
