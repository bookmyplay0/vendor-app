import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';
import 'package:futsal_arena_vendor/utils/size_config.dart';
import 'package:futsal_arena_vendor/widgets/time_tile.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/time_provider.dart';

class TimeSelectionBottomSheet extends StatefulWidget {
  final int fieldID;
  const TimeSelectionBottomSheet({required this.fieldID,super.key});

  @override
  State<TimeSelectionBottomSheet> createState() =>
      _TimeSelectionBottomSheetState();
}

class _TimeSelectionBottomSheetState extends State<TimeSelectionBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return true;
      },
      child:
          Consumer<TimeProvider>(builder: (context, timeProviderModel, child) {
        return Container(
          height: SizeConfig.screenHeight * 0.4,
          decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40), topRight: Radius.circular(40))),
          child: Column(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                decoration: const BoxDecoration(
                    border: Border(
                        bottom: BorderSide(color: borderGrey, width: 2))),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Filter',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      icon: const Icon(
                        Icons.cancel,
                        size: 26,
                        color: Color.fromRGBO(111, 111, 111, 0.3),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: SizeConfig.screenHeight * 0.02,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      Text(
                        'Start Time',
                        style: GoogleFonts.poppins(
                            color: Colors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.w600),
                      ),
                      SizedBox(
                        height: SizeConfig.screenHeight * 0.02,
                      ),
                      SizedBox(
                        width: SizeConfig.screenWidth * 0.2,
                        height: SizeConfig.screenHeight * 0.15,
                        child: ListWheelScrollView.useDelegate(
                            onSelectedItemChanged: (time) {
                              // setSheetState(() {
                              //   filterProviderModel.selectedStartTime = time;
                              // });
                              timeProviderModel.updateSelectedStartTime(time);
                            },
                            itemExtent: SizeConfig.screenHeight * 0.04,
                            perspective: 0.001,
                            diameterRatio: 1.6,
                            physics: const FixedExtentScrollPhysics(),
                            squeeze: 1.0,
                            useMagnifier: true,
                            magnification: 1.3, //* selected state is magnified
                            childDelegate: ListWheelChildBuilderDelegate(
                              childCount:
                                  timeProviderModel.startTimeList.length,
                              builder: (context, index) {
                                return TimeTile(
                                  border: timeProviderModel.selectedStartTime ==
                                          index
                                      ? primaryOrange
                                      : Colors.white,
                                  time: timeProviderModel.startTimeList[index],
                                  textColor:
                                      timeProviderModel.selectedStartTime ==
                                              index
                                          ? Colors.black
                                          : Colors.grey,
                                );
                              },
                            )),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: SizeConfig.screenWidth * 0.1,
                  ),
                  Column(
                    children: [
                      Text(
                        'End Time',
                        style: GoogleFonts.poppins(
                            color: Colors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.w600),
                      ),
                      SizedBox(
                        height: SizeConfig.screenHeight * 0.02,
                      ),
                      SizedBox(
                        width: SizeConfig.screenWidth * 0.2,
                        height: SizeConfig.screenHeight * 0.15,
                        child: ListWheelScrollView.useDelegate(
                            onSelectedItemChanged: (time) {
                              // setSheetState(() {
                              //   filterProviderModel.selectedEndTime = time;
                              // });
                              timeProviderModel.updateSelectedEndTime(time);
                            },
                            itemExtent: SizeConfig.screenHeight * 0.04,
                            perspective: 0.001,
                            diameterRatio: 1.6,
                            physics: const FixedExtentScrollPhysics(),
                            squeeze: 1.0,
                            useMagnifier: true,
                            magnification: 1.3, //* selected state is magnified
                            childDelegate: ListWheelChildBuilderDelegate(
                              childCount: timeProviderModel.endTimeList.length,
                              builder: (context, index) {
                                return TimeTile(
                                  border:
                                      timeProviderModel.selectedEndTime == index
                                          ? primaryOrange
                                          : Colors.white,
                                  time: timeProviderModel.endTimeList[index],
                                  textColor:
                                      timeProviderModel.selectedEndTime == index
                                          ? Colors.black
                                          : greyText,
                                );
                              },
                            )),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(
                height: SizeConfig.screenHeight * 0.02,
              ),
              ElevatedButton(
                onPressed: () {
                  print("Presend the");
                  timeProviderModel.addDefaultTimeSlots(widget.fieldID,context);
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: primaryOrange,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 25)),
                child: Text(
                  'Add',
                  style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 14),
                ),
              )
            ],
          ),
        );
      }),
    );
  }
}
