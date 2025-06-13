import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/event_model.dart';
import '../providers/event_provider.dart';
import '../providers/my_fields_provider.dart';
import '../services/event_service.dart';
import '../utils/constants.dart';
import '../utils/shared_preferences.dart';
import '../utils/size_config.dart';
import '../widgets/playing_status.dart';
import 'edit_event_page.dart';
import 'main_page.dart';

class EventDetailsPage extends StatefulWidget {
  const EventDetailsPage({super.key});

  @override
  State<EventDetailsPage> createState() => _EventDetailsPageState();
}

class _EventDetailsPageState extends State<EventDetailsPage> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Provider.of<EventProvider>(context, listen: false)
          .fetchEventDetails();
      Provider.of<EventProvider>(context, listen: false)
          .fetchEventParticipants();
    });
    super.initState();
  }

  void deleteFieldDialog(int eventId) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        bool isDeleting = false;

        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              insetPadding: const EdgeInsets.symmetric(horizontal: 20),
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(20)),
              ),
              title: Text(
                'Delete Event',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFFF15025),
                ),
              ),
              content: Text(
                'Are you sure you want to delete this event?',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF615D68),
                ),
              ),
              actionsPadding: const EdgeInsets.only(bottom: 30),
              actions: [
                if (!isDeleting)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 20),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                            side: const BorderSide(
                                color: Color(0xFFF15025), width: 2),
                          ),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text(
                            'Cancel',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: const Color(0xFFF15025),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: SizeConfig.screenWidth * 0.05),
                      Flexible(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 20),
                            elevation: 0,
                            backgroundColor: const Color(0xFFF15025),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () async {
                            setState(() => isDeleting = true);

                            try {
                              await EventService.deleteEvent(eventId);
                              await Provider.of<EventProvider>(context, listen: false).fetchAllEvents();
                              Navigator.of(context).popUntil((route) => route.isFirst);
                            } catch (e) {
                              setState(() => isDeleting = false);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Delete failed: $e')),
                              );
                            }
                          },
                          child: Text(
                            'Delete',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                else
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Center(child: CircularProgressIndicator(color: primaryOrange,)),
                  ),
              ],
            );
          },
        );
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<EventProvider>(context, listen: true);

    return WillPopScope(
      onWillPop: () async {
        provider.setCurrentEventNull();

        if (provider.isCreatingEvent) {
          provider.setIsCreatingEvent();

          pushScreen(context,
              screen: const MainPage(),withNavBar: true);
        } else {
          Navigator.pop(context);
        }

        return true;
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          titleSpacing: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              provider.setCurrentEventNull();

              if (provider.isCreatingEvent) {
                provider.setIsCreatingEvent();
                Navigator.of(context).pop();
              } else {
                Navigator.pop(context);
              }
            },
          ),
          actions: [
            if(UserSimplePreference.checkStaffPermission("UPDATE_EVENT") || UserSimplePreference.checkStaffPermission("DELETE_EVENT"))
              PopupMenuButton(
              color: Colors.white,
              icon: const Icon(Icons.more_vert),
              onSelected: (value) {
                if (value == 1) {
                  // Provider.of<MyFieldsProvider>(context, listen: false)
                  //     .convertFromContentToFile();
                  // provider.convertFromContentToFile();
                  Navigator.of(context)
                      .push(MaterialPageRoute(builder: (context) {
                    return const EditEventPage();
                  })).whenComplete((){
                    Provider.of<EventProvider>(context, listen: false)
                        .fetchEventDetails();
                  });
                } else {
                  deleteFieldDialog(provider.currentEvent!.id);
                }
              },
              itemBuilder: (context) {
                return [
                  if(UserSimplePreference.checkStaffPermission("UPDATE_EVENT"))
                    PopupMenuItem(
                      value: 1,
                      child: Text(
                        'Edit Event',
                        style: GoogleFonts.poppins(
                            fontSize: 14, color: Colors.black),
                      )),
                  if(UserSimplePreference.checkStaffPermission("DELETE_EVENT"))
                    PopupMenuItem(
                      value: 2,
                      child: Text(
                        'Delete Event',
                        style: GoogleFonts.poppins(
                            fontSize: 14, color: Colors.black),
                      ))
                ];
              },
            )
          ],
          title: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              '${context.read<EventProvider>().currentEvent!=null?context.read<EventProvider>().currentEvent!.eventTitle:"Event Details"}',
              style: GoogleFonts.poppins(
                color: const Color(0xFF1E1E1E),
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
        body: Consumer<EventProvider>(
            builder: (context, eventProviderModel, child) {
          return eventProviderModel.currentEvent == null ||
                  eventProviderModel.currentField == null
              ? const Center(
                  child: CircularProgressIndicator(
                    color: primaryOrange,
                  ),
                )
              : SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.only(
                        left: 16.0,right: 16.0, bottom: 10,top: 0),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(
                                  height: 100,
                                  width: 100,
                                  child: ClipRRect(
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(10)),
                                    child: CachedNetworkImage(
                                      imageUrl: eventProviderModel.currentEvent!.imageUrl,
                                      height: getProportionateScreenHeight(80),
                                      width: getProportionateScreenWidth(139),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              width: SizeConfig.screenWidth * 0.05,
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    eventProviderModel.currentField!.name,
                                    style: GoogleFonts.poppins(
                                      color: const Color(0xFF1E1E1E),
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    eventProviderModel.currentField!.address,
                                    style: const TextStyle(
                                      color: Color(0xFF6E6E6E),
                                      fontSize: 10,
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(
                                    height: getProportionateScreenHeight(10),
                                  ),
                                  Text(
                                    'Entry fee : Rs ${eventProviderModel.currentEvent!.eventFee} only',
                                    style: const TextStyle(
                                      color: Color(0xFFF15025),
                                      fontSize: 12,
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w600,
                                    ),
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: getProportionateScreenHeight(16),
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Event timings',
                            style: GoogleFonts.poppins(
                              color: const Color(0xFF1E1E1E),
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: getProportionateScreenHeight(16),
                        ),
                        Row(
                          children: [
                            const Icon(
                              Icons.watch_later_outlined,
                              color: primaryOrange,
                            ),
                            SizedBox(
                              width: getProportionateScreenWidth(8),
                            ),
                            Text(
                              'Starts',
                              style: GoogleFonts.poppins(
                                color: const Color(0xFFF15025),
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(
                              width: getProportionateScreenWidth(16),
                            ),
                            Text(
                              // '26-June 2023 ',

                              DateFormat('dd-MM-yyyy').format(
                                  eventProviderModel.currentEvent!.startData),
                              style: GoogleFonts.poppins(
                                color: const Color(0xFF1E1E1E),
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(
                              width: getProportionateScreenWidth(16),
                            ),
                            Text(
                              // '06:00PM',
                              eventProviderModel.currentEvent!.startTime
                                  .format(context),

                              style: GoogleFonts.poppins(
                                color: const Color(0xFF1E1E1E),
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: getProportionateScreenHeight(8),
                        ),
                        Row(
                          children: [
                            const Icon(
                              Icons.watch_later_outlined,
                              color: primaryOrange,
                            ),
                            SizedBox(
                              width: getProportionateScreenWidth(8),
                            ),
                            Text(
                              'Ends  ',
                              style: GoogleFonts.poppins(
                                color: const Color(0xFFF15025),
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(
                              width: getProportionateScreenWidth(16),
                            ),
                            Text(
                              // '26-June 2023 ',
                              DateFormat('dd-MM-yyyy').format(
                                  eventProviderModel.currentEvent!.endDate),

                              style: GoogleFonts.poppins(
                                color: const Color(0xFF1E1E1E),
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(
                              width: getProportionateScreenWidth(16),
                            ),
                            Text(
                              // '06:00PM',
                              eventProviderModel.currentEvent!.endTime
                                  .format(context),
                              style: GoogleFonts.poppins(
                                color: const Color(0xFF1E1E1E),
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: getProportionateScreenHeight(16),
                        ),
                        Row(
                          children: [
                            eventProviderModel.currentEvent!.deadline!=null?Container(
                              decoration: BoxDecoration(
                                color: primaryOrange,
                                borderRadius: BorderRadius.all(Radius.circular(12)),
                              ),
                              padding: EdgeInsets.symmetric(horizontal: 12,vertical: 6),
                              child: RefreshingPlayingStatus(endTime: DateFormat("yyyy-MM-dd HH:mm:ss").format(eventProviderModel.currentEvent!.deadline!),isDetailPage: true,fontSize:10,isEventPage: true,),
                            ):SizedBox(),
                          ],
                        ),
                        SizedBox(
                          height: getProportionateScreenHeight(16),
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Description',
                            style: GoogleFonts.poppins(
                              color: const Color(0xFF1E1E1E),
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: getProportionateScreenHeight(10),
                        ),
                        ListView.builder(
                            itemCount: 1,
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            padding: EdgeInsets.zero,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '•',
                                      style: GoogleFonts.poppins(
                                        color: const Color(0xFF6F6F6F),
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    SizedBox(
                                      width: getProportionateScreenWidth(10),
                                    ),
                                    Flexible(
                                      child: Text(
                                        eventProviderModel
                                            .currentEvent!.description,
                                        softWrap: true,
                                        style: GoogleFonts.poppins(
                                          color: const Color(0xFF6F6F6F),
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              );
                            }),
                        SizedBox(
                          height: getProportionateScreenHeight(16),
                        ),
                        Row(
                          children: [
                            Flexible(
                              child: Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                        color: primaryOrange, width: 1.5)),
                                padding: const EdgeInsets.all(10),
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Total Participants',
                                          style: GoogleFonts.poppins(
                                            color: const Color(0xFFF15025),
                                            fontSize: 10,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        Text(
                                          eventProviderModel.currentEvent!.total_participants.toString(),
                                          style: GoogleFonts.poppins(
                                            color: const Color(0xFFF15025),
                                            fontSize: 10,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        )
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Max Participants',
                                          style: GoogleFonts.poppins(
                                            color: const Color(0xFFF15025),
                                            fontSize: 10,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        Text(
                                          eventProviderModel
                                              .currentEvent!.maxParticipation
                                              .toString(),
                                          style: GoogleFonts.poppins(
                                            color: const Color(0xFFF15025),
                                            fontSize: 10,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        )
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(
                              width: getProportionateScreenWidth(16),
                            ),
                            Flexible(
                              child: Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: primaryOrange),
                                padding: const EdgeInsets.all(10),
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        SvgPicture.asset(
                                          'assets/icons/money_bag.svg',
                                          height:
                                              getProportionateScreenHeight(15),
                                        ),
                                        SizedBox(
                                          width: getProportionateScreenWidth(8),
                                        ),
                                        Text(
                                          'Collection ',
                                          style: GoogleFonts.poppins(
                                            color: Colors.white,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text("Rs "+
                                      eventProviderModel
                                          .currentEvent!.total_collection
                                          .toString(),
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: getProportionateScreenHeight(16),
                        ),
                        Text("Minimum ${eventProviderModel.currentEvent!.min_points} points are required to join this event.",style: TextStyle(color: Colors.red),textAlign: TextAlign.center,),
                        SizedBox(
                          height: getProportionateScreenHeight(16),
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Participants (${eventProviderModel.currentEvent!.total_participants})',
                            style: GoogleFonts.poppins(
                              color: const Color(0xFF1E1E1E),
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: getProportionateScreenHeight(16),
                        ),
                        ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: eventProviderModel.participants.length,
                            itemBuilder: (context, index) {
                              return ParticipantCard(
                                eventParticipator:
                                    eventProviderModel.participants[index],
                              );
                            }),
                      ],
                    ),
                  ),
                );
        }),
      ),
    );
  }
}

class ParticipantCard extends StatelessWidget {
  const ParticipantCard({
    required this.eventParticipator,
    super.key,
  });
  final EventParticipantModel eventParticipator;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: getProportionateScreenHeight(68),
              height: getProportionateScreenHeight(68),
              decoration: BoxDecoration(
                color: const Color(0xff488CCA),
                borderRadius: BorderRadius.circular(12),
                image: DecorationImage(
                  image: eventParticipator.teamProfile!.isNotEmpty
                      ? CachedNetworkImageProvider(eventParticipator.teamProfile!)
                      : const AssetImage('assets/images/img_team_placeholder.png') as ImageProvider,
                  fit: BoxFit.cover,
                ),
                boxShadow: [
                  BoxShadow(
                    offset: const Offset(0, 0.5),
                    blurRadius: 1,
                    spreadRadius: 0,
                    color: const Color(0xFF000000).withOpacity(0.25),
                  ),
                ],
              ),
            ),
            SizedBox(width: SizeConfig.screenWidth * 0.05),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(eventParticipator.ownerName!,
                    style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: const Color(0xFF1E1E1E),
                        fontWeight: FontWeight.w600)),
                Text(eventParticipator.teamName??"",
                    style: GoogleFonts.poppins(
                        fontSize: 10,
                        color: const Color(0xFF606063),
                        fontWeight: FontWeight.w600)),
                SizedBox(
                  height: getProportionateScreenHeight(4),
                ),
                Text(
                  'Mobile : ${eventParticipator.ownerMobile}',
                  style: GoogleFonts.poppins(
                    color: const Color(0xFF6E6E6E),
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                )
              ],
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: (){
                if(eventParticipator.ownerMobile!=null && eventParticipator.ownerMobile!.isNotEmpty){
                  callNumber(eventParticipator.ownerMobile!);
                }
              },
              child: SizedBox(
                height: 40,
                width: 40,
                child: Icon(
                  Icons.call,
                  color: primaryOrange,
                ),
              ),
            ),
            SizedBox(
              height: getProportionateScreenHeight(8),
            ),
            // Container(
            //   padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            //   decoration: BoxDecoration(
            //     borderRadius: BorderRadius.circular(8),
            //     color: const Color(0xFFF15025),
            //   ),
            //   child: Text("Attended",
            //       style: GoogleFonts.poppins(
            //           fontSize: 8,
            //           color: Colors.white,
            //           // fontFamily: 'Poppins',
            //           fontWeight: FontWeight.w600)),
            // ),
          ],
        )
      ],
    );
  }


  void callNumber(String phoneNumber) async {
    final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    }
  }
}
