// import 'package:flutter/material.dart';
// import 'package:RegisterMyPlayOwner/providers/time_period_provider.dart';
// import 'package:RegisterMyPlayOwner/utils/constants.dart';
// import 'package:RegisterMyPlayOwner/utils/size_config.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';
//
// class TimePeriodNew extends StatefulWidget {
//   const TimePeriodNew(
//       {required this.fieldId,
//       required this.date,
//       required this.canExpand,
//       super.key});
//   final bool canExpand;
//   final int fieldId;
//   final DateTime date;
//   @override
//   State<TimePeriodNew> createState() => _TimePeriodNewState();
// }
//
// class _TimePeriodNewState extends State<TimePeriodNew>
//     with TickerProviderStateMixin {
//   late AnimationController _animationController;
//
//   void _animateGridView() {
//     _animationController.reset();
//     _animationController.forward();
//   }
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     // WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
//     //   final provider = Provider.of<TimePeriodProvider>(context, listen: false);
//     //   if (provider.visibleTimeSlots.isEmpty) {
//     //     provider.fetchTimeSlot(widget.date, widget.fieldId);
//     //   }
//     // });
//     super.initState();
//     _animationController = AnimationController(
//       vsync: this, // the SingleTickerProviderStateMixin
//       duration: const Duration(milliseconds: 500),
//     );
//     _animateGridView();
//   }
//
//   @override
//   void dispose() {
//     // TODO: implement dispose
//     _animationController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final provider = Provider.of<TimePeriodProvider>(context, listen: true);
//     return provider.isTimeLoading
//         ? const Center(
//             child: CircularProgressIndicator(
//               color: primaryOrange,
//             ),
//           )
//         : provider.timeSlots.isEmpty
//             ? const Center(child: Text('Please create Time slots'))
//             : Column(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   // if (provider.visibleTimeIntervals.isNotEmpty)
//                   Center(
//                     child: Wrap(
//                       alignment: WrapAlignment.spaceBetween,
//                       runAlignment: WrapAlignment.center,
//                       crossAxisAlignment: WrapCrossAlignment.center,
//                       children: List.generate(provider.visibleTimeSlots.length,
//                           (parentIndex) {
//                         // if (!provider.visibleTimeSlots[index].isBooked) {
//                         //   return const SizedBox();
//                         // }
//                         if (provider.visibleTimeSlots[parentIndex].isExpanded) {
//                           return Wrap(
//                               runAlignment: WrapAlignment.center,
//                               runSpacing: 10,
//                               children: List.generate(
//                                   provider.visibleTimeSlots[parentIndex]
//                                       .timeSlots!.length, (index) {
//                                 return ScaleTransition(
//                                   scale: _animationController,
//                                   child: GestureDetector(
//                                     onTap: () {
//                                       // setState(() {
//                                       //   if (provider.selectedStartTime ==
//                                       //       -1) //Choose start time
//                                       //   {
//                                       //     provider.setSelectedStartTime(
//                                       //         provider
//                                       //             .visibleTimeSlots[parentIndex].timeCategory!.startTime,
//                                       //     provider.visibleTimeSlots[parentIndex]);
//                                       //   }
//                                       //   if (provider.selectedEndTime ==
//                                       //       -1) //Choose end time
//                                       //   {
//                                       //     provider.setSelectedEndTime(
//                                       //         index,
//                                       //         provider
//                                       //             .visibleTimeSlots[parentIndex]
//                                       //             .timeSlots![index]);
//                                       //   }
//                                       //
//                                       //   if (provider.selectedStartTime != -1 &&
//                                       //       provider.selectedEndTime != -1 &&
//                                       //       provider.selectedStartTime ==
//                                       //           provider
//                                       //               .selectedEndTime) //Start and End time is same
//                                       //   {
//                                       //     provider.setSelectedStartTime(
//                                       //         index,
//                                       //         provider
//                                       //             .visibleTimeSlots[parentIndex]
//                                       //             .timeSlots![index]);
//                                       //
//                                       //     provider.setSelectedEndTime(-1, '');
//                                       //   }
//                                       //   if (provider.selectedStartTime != -1 &&
//                                       //       provider.selectedEndTime != -1 &&
//                                       //       provider.selectedStartTime !=
//                                       //           provider.selectedEndTime &&
//                                       //       index > provider.selectedEndTime) {
//                                       //     provider.setSelectedStartTime(
//                                       //         index,
//                                       //         provider
//                                       //             .visibleTimeSlots[parentIndex]
//                                       //             .timeSlots![index]);
//                                       //   }
//                                       //   if (provider.selectedStartTime != -1 &&
//                                       //       provider.selectedEndTime != -1 &&
//                                       //       provider.selectedStartTime !=
//                                       //           provider.selectedEndTime &&
//                                       //       index <
//                                       //           provider.selectedStartTime) {
//                                       //     provider.setSelectedStartTime(
//                                       //         index,
//                                       //         provider
//                                       //             .visibleTimeSlots[parentIndex]
//                                       //             .timeSlots![index]);
//                                       //
//                                       //     provider.setSelectedEndTime(-1, '');
//                                       //   }
//                                       //   if (provider.selectedStartTime != -1 &&
//                                       //       provider.selectedEndTime != -1 &&
//                                       //       provider.selectedStartTime >
//                                       //           provider.selectedEndTime) {
//                                       //     provider.selectedStartTime = index;
//                                       //
//                                       //     provider.setSelectedEndTime(-1, '');
//                                       //   }
//                                       //   if (provider.selectedStartTime != -1 &&
//                                       //       provider.selectedEndTime != -1 &&
//                                       //       provider.selectedStartTime <
//                                       //           provider.selectedEndTime) {
//                                       //     provider.selectedEndTime = index;
//                                       //     provider.setSelectedEndTime(
//                                       //         index,
//                                       //         provider
//                                       //             .visibleTimeSlots[parentIndex]
//                                       //             .timeSlots![index]);
//                                       //
//                                       //     // }
//                                       //   }
//                                       // });
//                                     },
//                                     child: Container(
//                                       width: SizeConfig.screenWidth * 0.2,
//                                       height: SizeConfig.screenHeight * 0.04,
//                                       decoration: BoxDecoration(
//                                           color: index ==
//                                                       provider
//                                                           .selectedStartTime ||
//                                                   index ==
//                                                       provider
//                                                           .selectedEndTime ||
//                                                   (index >
//                                                           provider
//                                                               .selectedStartTime &&
//                                                       index <
//                                                           provider
//                                                               .selectedEndTime)
//                                               ? const Color(0xFFF15025)
//                                                   .withOpacity(0.4)
//                                               : Colors.transparent,
//                                           borderRadius: index ==
//                                                   provider.selectedStartTime
//                                               ? const BorderRadius.only(
//                                                   topLeft: Radius.circular(10),
//                                                   bottomLeft:
//                                                       Radius.circular(10))
//                                               : index ==
//                                                       provider.selectedEndTime
//                                                   ? const BorderRadius.only(
//                                                       topRight:
//                                                           Radius.circular(10),
//                                                       bottomRight:
//                                                           Radius.circular(10))
//                                                   : BorderRadius.circular(0)),
//                                       padding: index ==
//                                               provider.selectedStartTime
//                                           ? const EdgeInsets.only(right: 4)
//                                           : index == provider.selectedEndTime
//                                               ? const EdgeInsets.only(left: 4)
//                                               : const EdgeInsets.symmetric(
//                                                   horizontal: 4),
//                                       child: Card(
//                                         margin: const EdgeInsets.all(0),
//                                         elevation: 6,
//                                         shape: RoundedRectangleBorder(
//                                             borderRadius:
//                                                 BorderRadius.circular(10)),
//                                         child: Container(
//                                           padding: const EdgeInsets.symmetric(
//                                               horizontal: 5),
//                                           decoration: BoxDecoration(
//                                               borderRadius:
//                                                   BorderRadius.circular(10),
//                                               color: index ==
//                                                           provider
//                                                               .selectedStartTime ||
//                                                       index ==
//                                                           provider
//                                                               .selectedEndTime ||
//                                                       (index >
//                                                               provider
//                                                                   .selectedStartTime &&
//                                                           index <
//                                                               provider
//                                                                   .selectedEndTime)
//                                                   ? primaryOrange
//                                                   : Colors.white),
//                                           child: Center(
//                                             child: Text(
//                                               provider
//                                                   .visibleTimeSlots[parentIndex]
//                                                   .timeSlots![index],
//                                               // provider.visibleTimeIntervals[index],
//                                               maxLines: 1,
//                                               style: GoogleFonts.poppins(
//                                                   fontWeight: FontWeight.bold,
//                                                   color: index ==
//                                                               provider
//                                                                   .selectedStartTime ||
//                                                           index ==
//                                                               provider
//                                                                   .selectedEndTime ||
//                                                           (index >
//                                                                   provider
//                                                                       .selectedStartTime &&
//                                                               index <
//                                                                   provider
//                                                                       .selectedEndTime)
//                                                       ? Colors.white
//                                                       : greyText),
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 );
//                               }));
//                         }
//                         return ElevatedButton(
//                           onPressed: () {
//                             if (widget.canExpand) {
//                               provider.onCategoryTap(parentIndex,
//                                   provider.visibleTimeSlots[parentIndex]);
//                             }
//                             print('check');
//                             setState(() {});
//                           },
//                           style: ElevatedButton.styleFrom(
//                               elevation: 0,
//                               padding: EdgeInsets.zero,
//                               side: BorderSide.none,
//                               backgroundColor: Colors.transparent,
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(12))),
//                           child: Container(
//                             width: SizeConfig.screenWidth * 0.4,
//                             height: SizeConfig.screenHeight * 0.04,
//                             padding: const EdgeInsets.symmetric(
//                                 horizontal: 5, vertical: 0),
//                             margin: const EdgeInsets.symmetric(
//                                 horizontal: 5, vertical: 0),
//                             decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(10),
//                                 boxShadow: [
//                                   BoxShadow(
//                                       color: Colors.black.withOpacity(provider
//                                           .visibleTimeSlots[parentIndex].isBooked?0.05:0.25),
//                                       offset:  Offset(0, provider
//                                           .visibleTimeSlots[parentIndex].isBooked?2:4),
//                                       blurRadius: provider
//                                           .visibleTimeSlots[parentIndex].isBooked?4:8)
//                                 ],
//                                 color: provider
//                                         .visibleTimeSlots[parentIndex].isBooked
//                                     ? Colors.black.withOpacity(0.05)
//                                     : Colors.white),
//                             child: Center(
//                               child: Text(
//                                 '${provider.visibleTimeSlots[parentIndex].timeCategory!.startTime}-${provider.visibleTimeSlots[parentIndex].timeCategory!.endTime}',
//                                 maxLines: 1,
//                                 style: GoogleFonts.poppins(
//                                     fontWeight: FontWeight.bold,
//                                     color: provider
//                                             .visibleTimeSlots[parentIndex]
//                                             .isBooked
//                                         ? greyText
//                                         : const Color(0xFF9EA3A7)),
//                               ),
//                             ),
//                           ),
//                         );
//                       }),
//                     ),
//                   ),
//
//                   //Don't remove the below commented code. Important!!!!!!
//                   // Padding(
//                   //   padding: const EdgeInsets.all(10.0),
//                   //   child: GridView.builder(
//                   //     padding: EdgeInsets.zero,
//                   //     physics: const NeverScrollableScrollPhysics(),
//                   //     shrinkWrap: true,
//                   //     itemCount: timeBreaks.length - 1,
//                   //     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                   //         crossAxisCount: 2,
//                   //         mainAxisSpacing: 4,
//                   //         crossAxisSpacing: 4,
//                   //         mainAxisExtent: SizeConfig.screenHeight * 0.05),
//                   //     itemBuilder: (context, index) {
//                   //       if (closedCategories[index]) {
//                   //         return const SizedBox();
//                   //       }
//                   //       return GestureDetector(
//                   //         onTap: () {
//                   //           setState(() {
//                   //             if (closedCategories.every((element) => element == false)) {
//                   //               visibleTimeIntervals.insertAll(
//                   //                   0,
//                   //                   timeIntervals.sublist(
//                   //                       timeBreaks[index], timeBreaks[index + 1] + 1));
//
//                   //               closedCategories[index] = true;
//                   //             } else if (index != 0 &&
//                   //                 closedCategories[index - 1] == true) {
//                   //               visibleTimeIntervals.insertAll(
//                   //                   visibleTimeIntervals.length,
//                   //                   timeIntervals.sublist(timeBreaks[index] + 1,
//                   //                       timeBreaks[index + 1] + 1));
//                   //               closedCategories[index] = true;
//                   //             } else {
//                   //               visibleTimeIntervals.clear();
//                   //               closedCategories = List.filled(
//                   //                   closedCategories.length, false,
//                   //                   growable: false);
//                   //               visibleTimeIntervals.insertAll(
//                   //                   visibleTimeIntervals.length,
//                   //                   timeIntervals.sublist(
//                   //                       timeBreaks[index], timeBreaks[index + 1] + 1));
//                   //               closedCategories[index] = true;
//                   //               selectedEndTime = -1;
//                   //               selectedStartTime = -1;
//                   //             }
//                   //           });
//                   //         },
//                   //         child: Card(
//                   //           elevation: 6,
//                   //           shape: RoundedRectangleBorder(
//                   //               borderRadius: BorderRadius.circular(10)),
//                   //           child: Container(
//                   //             padding: const EdgeInsets.symmetric(horizontal: 5),
//                   //             decoration: BoxDecoration(
//                   //                 borderRadius: BorderRadius.circular(10),
//                   //                 color: Colors.white),
//                   //             child: Center(
//                   //               child: AutoSizeText(
//                   //                 '${DateFormat.jm().format(timeIntervals[timeBreaks[index]].keys.first)} - ${DateFormat.jm().format(timeIntervals[timeBreaks[index + 1]].keys.first)}',
//                   //                 maxLines: 1,
//                   //                 style: GoogleFonts.poppins(
//                   //                     fontWeight: FontWeight.bold, color: greyText),
//                   //                 minFontSize: 10,
//                   //               ),
//                   //             ),
//                   //           ),
//                   //         ),
//                   //       );
//                   //     },
//                   //   ),
//                   // ),
//                 ],
//               );
//   }
// }
