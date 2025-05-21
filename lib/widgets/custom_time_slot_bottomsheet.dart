import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/providers/time_provider.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';
import 'package:futsal_arena_vendor/widgets/time_tile.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../utils/size_config.dart';
import 'package:intl/intl.dart';

class CustomTimeSlotBottomsheet extends StatefulWidget {
  final bool flag;
  final DateTime dateData;
  final int fieldID;
  const CustomTimeSlotBottomsheet({required this.fieldID,required this.dateData,required this.flag,super.key});

  @override
  State<CustomTimeSlotBottomsheet> createState() =>
      _CustomTimeSlotBottomsheetState();
}

class _CustomTimeSlotBottomsheetState extends State<CustomTimeSlotBottomsheet> {
  DateTime today = DateTime.now();
  bool testFlag = false;
  @override
  void initState(){
    testFlag = widget.flag;
    super.initState();

    if(!testFlag)
      {
        WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
          Provider.of<TimeProvider>(context,listen: false).getCustomTimeSlots(widget.fieldID,DateFormat("yyyy-MM-dd").format(today));
        });
      }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(40), topRight: Radius.circular(40))),
      child:
          Consumer<TimeProvider>(builder: (context, timeProviderModel, child) {

            if(testFlag)
              {
                timeProviderModel.getCustomTimeSlots(widget.fieldID,DateFormat("yyyy-MM-dd").format(widget.dateData));
              }

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  decoration: const BoxDecoration(
                      border:
                          Border(bottom: BorderSide(color: borderGrey, width: 2))),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Custom Time Slot',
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
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 25.0, vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Selected Date',
                        style: GoogleFonts.poppins(
                          color: const Color(0xFF1E1E1E),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if(testFlag)
                        Text(
                          DateFormat('d MMM').format(widget.dateData),
                          style: GoogleFonts.poppins(
                            color: const Color(0xFFF15025),
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      if(!testFlag)
                      GestureDetector(
                        onTap: () async {

                          DateTime? pickedDate = (await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(2023),
                              lastDate: DateTime(2025),
                              builder: (context, child) {
                                return Theme(
                                  data: Theme.of(context).copyWith(
                                    colorScheme: const ColorScheme.light(
                                        primary:
                                            primaryOrange, // header background color
                                        onPrimary:
                                            Colors.black, // header text color
                                        onSurface: greyText, // body text color
                                        background: Colors.white),
                                    textButtonTheme: TextButtonThemeData(
                                      style: TextButton.styleFrom(
                                        foregroundColor:
                                            Colors.red, // button text color
                                      ),
                                    ),
                                  ),
                                  child: child!,
                                );
                              }));
                          setState(() {
                            testFlag = false;
                            if(pickedDate!=null)
                              {
                                today = pickedDate;
                              }

                          });

                            timeProviderModel.getCustomTimeSlots(widget.fieldID,DateFormat("yyyy-MM-dd").format(today));


                        },
                        child:  Text(
                          DateFormat('d MMM').format(today),
                          style: GoogleFonts.poppins(
                            color: const Color(0xFFF15025),
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      )
                    ],
                  ),
                ),

                GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: timeProviderModel.customTimeCategories.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 4,
                      crossAxisSpacing: getProportionateScreenWidth(16),
                      mainAxisExtent: SizeConfig.screenHeight * 0.06),
                  itemBuilder: (context, index) {
                    return Stack(
                      children: [
                        GestureDetector(
                          onTap: () {

                          },
                          child: Card(
                            elevation: 6,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 5),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: index == 3
                                      ? borderGrey.withOpacity(0.5)
                                      : Colors.white),
                              child: Center(
                                child: Text(
                                  '${DateFormat('hh:mm a').format(DateFormat("HH:mm:ss").parse(timeProviderModel.customTimeCategories[index].startTime))}-'
                                      '${DateFormat('hh:mm a').format(DateFormat("HH:mm:ss").parse(timeProviderModel.customTimeCategories[index].endTime))}',
                                  maxLines: 1,
                                  style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.bold,
                                      color: index == 3 ? greyText : borderGrey,
                                      fontSize: 14),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          right: 0,
                          top: 0,
                          child: GestureDetector(
                            onTap: () {

                              if(testFlag)
                                {
                                  timeProviderModel.deleteCustomTimeSlots(widget.fieldID,timeProviderModel.customTimeCategories[index].id.toString(), DateFormat("yyyy-MM-dd").format(widget.dateData),context);
                                }
                              else{
                                timeProviderModel.deleteCustomTimeSlots(widget.fieldID,timeProviderModel.customTimeCategories[index].id.toString(), DateFormat("yyyy-MM-dd").format(today),context);
                              }

                            },
                            child: Container(
                              margin: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                  color: primaryOrange,
                                  border: Border.all(
                                      color: index == 3
                                          ? Colors.white
                                          : const Color(0xFFCFD1D3),
                                      width: 2),
                                  borderRadius:
                                      const BorderRadius.all(Radius.circular(10))),
                              // child: SvgPicture.asset(
                              //   'assets/icons/cross.svg',
                              //   height: 10,
                              // ),
                              child: const Icon(
                                Icons.close,
                                size: 10,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        )
                      ],
                    );
                  },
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
                                childCount: timeProviderModel.startTimeList.length,
                                builder: (context, index) {
                                  return TimeTile(
                                    border:
                                        timeProviderModel.selectedStartTime == index
                                            ? primaryOrange
                                            : Colors.white,
                                    time: timeProviderModel.startTimeList[index],
                                    textColor:
                                        timeProviderModel.selectedStartTime == index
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
                    if(testFlag)
                    {
                      print("if");
                      timeProviderModel.addCustomTimeSlots(widget.fieldID,DateFormat("yyyy-MM-dd").format(widget.dateData),context).then((value){
                        if(timeProviderModel.customAddCode=='SC_01'){
                          Navigator.of(context).pop();
                        }
                      });
                    }
                    else{
                      print("else");
                      timeProviderModel.addCustomTimeSlots(widget.fieldID,DateFormat("yyyy-MM-dd").format(today),context).then((value){
                        if(timeProviderModel.customAddCode=='SC_01'){
                          Navigator.of(context).pop();
                        }
                      });
                    }


                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryOrange,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    minimumSize: Size(getProportionateScreenWidth(216),
                        getProportionateScreenHeight(33)),
                  ),
                  child: Text(
                    'Add',
                    style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 14),
                  ),
                )
              ],
            );
      }),
    );
  }
}
