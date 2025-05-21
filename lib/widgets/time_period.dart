import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../utils/constants.dart';
import '../utils/size_config.dart';
import '../providers/time_provider.dart';

class TimePeriod extends StatefulWidget {
  const TimePeriod({super.key});

  @override
  State<TimePeriod> createState() => _TimePeriodState();
}

class _TimePeriodState extends State<TimePeriod> with TickerProviderStateMixin {

  int selectedStartTime = -1;
  int selectedEndTime = -1;
  // List<int> timeBreaks = [0, 3, 12, 16, 28, 48];
  List<int> timeBreaks = [0, 4, 6, 10, 14];
  // List<int> unavailableIndexes = [6, 7, 8, 9, 10, 30, 31, 32];
  List<bool> closedCategories = [false, false, false, false];
  // List<Map<int, int>> visibleTimeCategories = [];

  List<Map<DateTime, bool>> timeIntervals = [];
  List<Map<DateTime, bool>> visibleTimeIntervals = [];
  late AnimationController _animationController;

  List<Map<DateTime, bool>> generateDateTimeList(DateTime startTime, DateTime endTime) {
    List<Map<DateTime, bool>> dateTimeList = [];

    // Set the initial start time
    DateTime currentTime = startTime;

    // Add the start time to the list
    dateTimeList.add({currentTime: false});

    // Loop until the current time exceeds the end time
    while (currentTime.isBefore(endTime)) {
      // Add 30 minutes to the current time
      currentTime = currentTime.add( Duration(minutes: 30));

      // Add the updated current time to the list
      dateTimeList.add({currentTime: false});
    }

    return dateTimeList;
  }



  @override
  void initState() {
    timeIntervals = generateDateTimeList(
        DateTime(2023, 6, 12, 08, 0, 0), DateTime(2023, 6, 12, 15, 0, 0));


    //Loop to add just some unavailable slots i.e setting the bool to true
    for (int i = 7; i < 10; i++) {
      timeIntervals[i].update(timeIntervals[i].keys.first, (value) => true);
    }

    super.initState();
    _animationController = AnimationController(
      vsync: this, // the SingleTickerProviderStateMixin
      duration: const Duration(milliseconds: 500),
    );
    _animateGridView();
  }

  bool hasTrueBetweenIndexes(List<Map<DateTime, bool>> dateTime, int startIndex, int endIndex) {
    for (int i = startIndex; i <= endIndex; i++) {
      for (bool value in dateTime[i].values) {
        if (value) {
          return true;
        }
      }
    }
    return false;
  }


  void _animateGridView() {
    _animationController.reset();
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {

    super.didChangeDependencies();
  }

  // bool hasExactlyOneTrue(List<bool> boolArray) {
  //   int trueCount = 0;
  //
  //   for (bool value in boolArray) {
  //     if (value == true) {
  //       trueCount++;
  //
  //       // Optimization: If we find more than one true value, return false immediately.
  //       if (trueCount > 1) {
  //         return false;
  //       }
  //     }
  //   }
  //
  //   // Return true only if exactly one true value is found.
  //   return trueCount == 1;
  // }

  @override
  Widget build(BuildContext context) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (visibleTimeIntervals.isNotEmpty)
          AnimatedContainer(
            duration: const Duration(seconds: 1),
            // Provide an optional curve to make the animation feel smoother.
            curve: Curves.fastOutSlowIn,
            padding: const EdgeInsets.all(10.0),
            child: GridView.builder(
              padding: const EdgeInsets.only(bottom: 10),
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: visibleTimeIntervals.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 8,
                  mainAxisExtent: SizeConfig.screenHeight * 0.04),
              itemBuilder: (context, index) {
                return ScaleTransition(
                  scale: _animationController,
                  child: GestureDetector(
                    onTap: () {
                      if ((visibleTimeIntervals[index][visibleTimeIntervals[index].keys.first])!) //if time slot is not available
                      {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                            content: Text(
                                'This slot is booked. Please choose another slot')));
                      }
                      setState(() {
                        if (!visibleTimeIntervals[index][visibleTimeIntervals[index].keys.first]!)  //if time slot is available
                        {
                          if (selectedStartTime == -1)  //Choose start time
                          {
                            selectedStartTime = index;
                            Provider.of<TimeProvider>(context, listen: false).setStartTime(visibleTimeIntervals[index].keys.first);
                          }
                          if (selectedEndTime == -1)  //Choose end time
                          {
                            if (hasTrueBetweenIndexes(visibleTimeIntervals, selectedStartTime, index)) //Time selected before and after booked so not available
                            {
                              ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('This slot is booked. Please choose another slot')));
                            }
                            else //Can be end time
                            {
                              selectedEndTime = index;
                              Provider.of<TimeProvider>(context, listen: false).setEndTime(visibleTimeIntervals[index].keys.first);
                            }
                          }
                          if (selectedStartTime != -1 && selectedEndTime != -1 && selectedStartTime == selectedEndTime) //Start and End time is same
                          {
                            selectedStartTime = index;
                            Provider.of<TimeProvider>(context, listen: false).setStartTime(visibleTimeIntervals[index].keys.first);

                            selectedEndTime = -1;
                            Provider.of<TimeProvider>(context, listen: false).setEndTime(null);
                          }
                          if (selectedStartTime != -1 && selectedEndTime != -1 && selectedStartTime != selectedEndTime && index > selectedEndTime)  //After choosing an end time, if we select a time slot after end time, update the start time then
                          {
                            selectedStartTime = index;
                            Provider.of<TimeProvider>(context, listen: false).setStartTime(visibleTimeIntervals[index].keys.first);
                          }
                          if (selectedStartTime != -1 && selectedEndTime != -1 && selectedStartTime != selectedEndTime && index < selectedStartTime) //After choosing an end time, if we select a time slot before start time, update the start time then
                          {
                              selectedStartTime = index;
                              Provider.of<TimeProvider>(context, listen: false).setStartTime(visibleTimeIntervals[index].keys.first);
                              selectedEndTime = -1;
                              Provider.of<TimeProvider>(context, listen: false).setEndTime(null);
                          }
                          if (selectedStartTime != -1 && selectedEndTime != -1 && selectedStartTime > selectedEndTime) {
                            selectedStartTime = index;
                            Provider.of<TimeProvider>(context, listen: false).setStartTime(visibleTimeIntervals[index].keys.first);
                            selectedEndTime = -1;
                            Provider.of<TimeProvider>(context, listen: false).setEndTime(null);
                          }
                          if (selectedStartTime != -1 && selectedEndTime != -1 && selectedStartTime < selectedEndTime) {
                            selectedEndTime = index;
                            Provider.of<TimeProvider>(context, listen: false).setEndTime(visibleTimeIntervals[index].keys.first);
                          }
                        }
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                          color: index == selectedStartTime || index == selectedEndTime || (index > selectedStartTime && index < selectedEndTime)
                              ? const Color(0xFFF15025).withOpacity(0.4)
                              : Colors.transparent,
                          borderRadius: index == selectedStartTime
                              ? const BorderRadius.only(
                                  topLeft: Radius.circular(10),
                                  bottomLeft: Radius.circular(10))
                              : index == selectedEndTime
                                  ? const BorderRadius.only(
                                      topRight: Radius.circular(10),
                                      bottomRight: Radius.circular(10))
                                  : BorderRadius.circular(0)),
                      padding: index == selectedStartTime
                          ? const EdgeInsets.only(right: 4)
                          : index == selectedEndTime
                              ? const EdgeInsets.only(left: 4)
                              : const EdgeInsets.symmetric(horizontal: 4),
                      child: Card(
                        margin: const EdgeInsets.all(0),
                        elevation: 6,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: index == selectedStartTime ||
                                          index == selectedEndTime ||
                                          (index > selectedStartTime &&
                                              index < selectedEndTime)
                                      ? primaryOrange
                                      : Colors.white),
                          child: Center(
                            child: Text(
                              DateFormat.jm().format(
                                  visibleTimeIntervals[index].keys.first),
                              maxLines: 1,
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.bold,
                                  color: index == selectedStartTime ||
                                          index == selectedEndTime ||
                                          (index > selectedStartTime &&
                                              index < selectedEndTime)
                                      ? Colors.white
                                      : greyText),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        Container(
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            runAlignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: List.generate(timeBreaks.length - 1, (index) {
              if (closedCategories[index]) {
                return const SizedBox();
              }
              return ElevatedButton(
                onPressed: () {

                  (timeIntervals[timeBreaks[index]+1].values.first == true && timeIntervals[timeBreaks[index+1]-1].values.first == true) ? null:
                  setState(() {
                    if (closedCategories.every((element) => element == false)) //First time slot
                      {
                        visibleTimeIntervals.insertAll(0, timeIntervals.sublist(timeBreaks[index], timeBreaks[index + 1] + 1));
                        closedCategories[index] = true;
                      }
                    else if (index != 0 && closedCategories[index - 1] == true) //Next sequential time slot
                      {
                        visibleTimeIntervals.insertAll(visibleTimeIntervals.length, timeIntervals.sublist(timeBreaks[index] + 1, timeBreaks[index + 1] + 1));
                        closedCategories[index] = true;

                      }
                    else
                      {
                        visibleTimeIntervals.clear();
                        closedCategories = List.filled(closedCategories.length, false, growable: false);
                        visibleTimeIntervals.insertAll(visibleTimeIntervals.length, timeIntervals.sublist(timeBreaks[index], timeBreaks[index + 1] + 1));
                        closedCategories[index] = true;
                        selectedEndTime = -1;
                        selectedStartTime = -1;
                      }
                    _animateGridView();
                  });
                },
                style: ElevatedButton.styleFrom(
                    elevation: 0,
                    padding: EdgeInsets.zero,
                    side: BorderSide.none,
                    backgroundColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12))),
                child: Container(
                  width: SizeConfig.screenWidth * 0.4,
                  height: SizeConfig.screenHeight * 0.04,
                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 0),
                  margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 0),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.black.withOpacity(0.25),
                            offset: const Offset(0, 4),
                            blurRadius: 8)
                      ],
                      color: (timeIntervals[timeBreaks[index]+1].values.first == true && timeIntervals[timeBreaks[index+1]-1].values.first == true) ?  Colors.grey : Colors.white
                  ),
                  child: Center(
                    child: Text(
                      '${DateFormat.jm().format(timeIntervals[timeBreaks[index]].keys.first)} - ${DateFormat.jm().format(timeIntervals[timeBreaks[index + 1]].keys.first)}',
                      maxLines: 1,
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.bold, color: greyText),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),


        //Don't remove the below commented code. Important!!!!!!
        // Padding(
        //   padding: const EdgeInsets.all(10.0),
        //   child: GridView.builder(
        //     padding: EdgeInsets.zero,
        //     physics: const NeverScrollableScrollPhysics(),
        //     shrinkWrap: true,
        //     itemCount: timeBreaks.length - 1,
        //     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        //         crossAxisCount: 2,
        //         mainAxisSpacing: 4,
        //         crossAxisSpacing: 4,
        //         mainAxisExtent: SizeConfig.screenHeight * 0.05),
        //     itemBuilder: (context, index) {
        //       if (closedCategories[index]) {
        //         return const SizedBox();
        //       }
        //       return GestureDetector(
        //         onTap: () {
        //           setState(() {
        //             if (closedCategories.every((element) => element == false)) {
        //               visibleTimeIntervals.insertAll(
        //                   0,
        //                   timeIntervals.sublist(
        //                       timeBreaks[index], timeBreaks[index + 1] + 1));

        //               closedCategories[index] = true;
        //             } else if (index != 0 &&
        //                 closedCategories[index - 1] == true) {
        //               visibleTimeIntervals.insertAll(
        //                   visibleTimeIntervals.length,
        //                   timeIntervals.sublist(timeBreaks[index] + 1,
        //                       timeBreaks[index + 1] + 1));
        //               closedCategories[index] = true;
        //             } else {
        //               visibleTimeIntervals.clear();
        //               closedCategories = List.filled(
        //                   closedCategories.length, false,
        //                   growable: false);
        //               visibleTimeIntervals.insertAll(
        //                   visibleTimeIntervals.length,
        //                   timeIntervals.sublist(
        //                       timeBreaks[index], timeBreaks[index + 1] + 1));
        //               closedCategories[index] = true;
        //               selectedEndTime = -1;
        //               selectedStartTime = -1;
        //             }
        //           });
        //         },
        //         child: Card(
        //           elevation: 6,
        //           shape: RoundedRectangleBorder(
        //               borderRadius: BorderRadius.circular(10)),
        //           child: Container(
        //             padding: const EdgeInsets.symmetric(horizontal: 5),
        //             decoration: BoxDecoration(
        //                 borderRadius: BorderRadius.circular(10),
        //                 color: Colors.white),
        //             child: Center(
        //               child: AutoSizeText(
        //                 '${DateFormat.jm().format(timeIntervals[timeBreaks[index]].keys.first)} - ${DateFormat.jm().format(timeIntervals[timeBreaks[index + 1]].keys.first)}',
        //                 maxLines: 1,
        //                 style: GoogleFonts.poppins(
        //                     fontWeight: FontWeight.bold, color: greyText),
        //                 minFontSize: 10,
        //               ),
        //             ),
        //           ),
        //         ),
        //       );
        //     },
        //   ),
        // ),
      ],
    );
  }
}
