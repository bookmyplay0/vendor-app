import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/field_model.dart';
import '../models/time_model.dart';
import '../providers/time_provider.dart';
import '../utils/constants.dart';
import '../utils/size_config.dart';
import '../widgets/custom_time_slot_bottomsheet.dart';
import '../widgets/time_bottom_sheet.dart';

class ManageTimeslotPage extends StatefulWidget {
  final FieldData currentField;
  const ManageTimeslotPage({required this.currentField, super.key});

  @override
  State<ManageTimeslotPage> createState() => _ManageTimeslotPageState();
}

class _ManageTimeslotPageState extends State<ManageTimeslotPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Provider.of<TimeProvider>(context, listen: false)
          .getDefaultTimeSlots(widget.currentField.fieldId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Time Management',
            style: GoogleFonts.poppins(
              color: const Color(0xFF232329),
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          children: [
            SizedBox(
              height: getProportionateScreenHeight(10),
            ),
            Container(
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
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: CachedNetworkImage(
                      imageUrl: widget.currentField.contents![0].filename,
                      fit: BoxFit.cover,
                      height: getProportionateScreenHeight(50),
                      width: getProportionateScreenWidth(80),
                    ),
                  ),
                  SizedBox(
                    width: getProportionateScreenWidth(11),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.currentField.fieldName,
                          style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: Colors.black,
                              fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(
                          height: 3,
                        ),
                        Text(
                          widget.currentField.address,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                              fontSize: 10,
                              color: const Color(0xFF606063),
                              fontWeight: FontWeight.w600),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Default Time Slots',
                  style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Colors.black,
                      fontWeight: FontWeight.w600),
                ),
                TextButton(
                    onPressed: () {
                      showModalBottomSheet(
                          isScrollControlled: true,
                          context: context,
                          useRootNavigator: true,
                          shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(8),
                                  topLeft: Radius.circular(8))),
                          builder: (context) {
                            return TimeSelectionBottomSheet(
                                fieldID: widget.currentField.fieldId);
                          });
                    },
                    style: TextButton.styleFrom(padding: EdgeInsets.zero),
                    child: Text(
                      'Add Time Slot',
                      style: GoogleFonts.poppins(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: primaryOrange,
                          decoration: TextDecoration.underline,
                          decorationColor: primaryOrange),
                    ))
              ],
            ),
            Consumer<TimeProvider>(
                builder: (context, timeProviderModel, child) {
              // if(timeProviderModel.isLoading)
              //   {
              //     return CircularProgressIndicator(color: primaryOrange);
              //   }
              return timeProviderModel.defaultTimeCategories.length > 0
                  ? GridView.builder(
                      padding: EdgeInsets.zero,
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: timeProviderModel.defaultTimeCategories.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 4,
                          crossAxisSpacing: getProportionateScreenWidth(16),
                          mainAxisExtent: SizeConfig.screenHeight * 0.06),
                      itemBuilder: (context, index) {
                        return Stack(
                          children: [
                            GestureDetector(
                              onTap: () {},
                              child: Card(
                                elevation: 6,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10)),
                                child: Container(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 5),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: Colors.white),
                                  child: Center(
                                    child: Text(
                                      '${DateFormat('hh:mm a').format(DateFormat("HH:mm:ss").parse(timeProviderModel.defaultTimeCategories[index].startTime))}-'
                                      '${DateFormat('hh:mm a').format(DateFormat("HH:mm:ss").parse(timeProviderModel.defaultTimeCategories[index].endTime))}',
                                      maxLines: 1,
                                      style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.bold,
                                          color: borderGrey,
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
                                  timeProviderModel.deleteDefaultTimeSlots(
                                      widget.currentField.fieldId,
                                      timeProviderModel
                                          .defaultTimeCategories[index].id
                                          .toString(),
                                      context);
                                },
                                child: Container(
                                  margin: const EdgeInsets.all(2),
                                  decoration: BoxDecoration(
                                      color: primaryOrange,
                                      border: Border.all(
                                          color: Colors.white, width: 2),
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(10))),
                                  // child: SvgPicture.asset(
                                  //   'assets/icons/cross.svg',
                                  //   height: 10,
                                  // ),
                                  child: const Icon(
                                    Icons.close,
                                    size: 12,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            )
                          ],
                        );
                      },
                    )
                  : Center(
                      child: Text("No timeslots found"),
                    );
            }),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Custom Time Slots',
                  style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Colors.black,
                      fontWeight: FontWeight.w600),
                ),
                TextButton(
                    onPressed: () {
                      showModalBottomSheet(
                          isScrollControlled: true,
                          context: context,
                          useRootNavigator: true,
                          shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(8),
                                  topLeft: Radius.circular(8))),
                          builder: (context) {
                            return CustomTimeSlotBottomsheet(
                                fieldID: widget.currentField.fieldId,
                                dateData: DateTime.now(),
                                flag: false);
                          });
                    },
                    style: TextButton.styleFrom(padding: EdgeInsets.zero),
                    child: Text(
                      'Add Time Slot',
                      style: GoogleFonts.poppins(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: primaryOrange,
                          decoration: TextDecoration.underline,
                          decorationColor: primaryOrange),
                    ))
              ],
            ),
            Expanded(
              child: Consumer<TimeProvider>(builder: (context, value, child) {
                return value.customDates.length > 0
                    ? ListView.builder(
                        itemCount: value.customDates.length,
                        shrinkWrap: true,
                        padding: EdgeInsets.zero,
                        itemBuilder: (BuildContext context, int outerIndex) {
                          return customTimeCard(
                              value.customDates[outerIndex].date,
                              value.customDates[outerIndex].timeslots);
                        })
                    : Center(
                        child: Text("No timeslots found"),
                      );
              }),
            )
          ],
        ),
      ),
    );
  }

  Widget customTimeCard(DateTime date, List<Timeslot> timeslots) {
    String formattedTimes = '';
    for (int i = 0; i < timeslots.length; i++) {
      String startTime = timeslots[i].startTime.substring(0, 5);
      String endTime = timeslots[i].endTime.substring(0, 5);
      String timeslotText = '$startTime-$endTime';

      if (i == timeslots.length - 1) {
        formattedTimes += timeslotText;
      } else {
        formattedTimes += '$timeslotText, ';
      }
    }

    return GestureDetector(
      onTap: () {
        // showModalBottomSheet(
        //     isScrollControlled: true,
        //     context: context,
        //     useRootNavigator: true,
        //     shape: const RoundedRectangleBorder(
        //         borderRadius: BorderRadius.only(
        //             topRight: Radius.circular(8),
        //             topLeft: Radius.circular(8))),
        //     builder: (context) {
        //       return CustomTimeSlotBottomsheet(fieldID: widget.currentField.fieldId, dateData: date, flag: true);
        //     });
      },
      child: Container(
        //height: SizeConfig.screenHeight*0.08,
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 7),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                  offset: const Offset(0, 4),
                  blurRadius: 12,
                  spreadRadius: 0,
                  color: Colors.black87.withOpacity(0.1))
            ]),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  DateFormat('dd-MM-yyyy').format(date),
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: primaryOrange,
                  ),
                ),
                const SizedBox(height: 5),
                SizedBox(
                  width: SizeConfig.screenWidth * 0.7,
                  child: Text(
                    formattedTimes,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF6f6f6f),
                    ),
                  ),
                ),
              ],
            ),
            IconButton(
                onPressed: () {
                  Provider.of<TimeProvider>(context, listen: false)
                      .deleteCustomDateSlots(timeslots[0].fieldId,
                          DateFormat("yyyy-MM-dd").format(date), context);
                },
                icon: const Icon(Icons.cancel_outlined,
                    color: primaryOrange, size: 25))
          ],
        ),
      ),
    );
  }
}
