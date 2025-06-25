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
      Provider.of<EventProvider>(context, listen: false).fetchEventDetails();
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
                              await Provider.of<EventProvider>(context,
                                      listen: false)
                                  .fetchAllEvents();
                              Navigator.of(context)
                                  .popUntil((route) => route.isFirst);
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
                    child: Center(
                        child: CircularProgressIndicator(
                      color: primaryOrange,
                    )),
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

          pushScreen(context, screen: const MainPage(), withNavBar: true);
        } else {
          Navigator.pop(context);
        }

        return true;
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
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
            if (UserSimplePreference.checkStaffPermission("UPDATE_EVENT") ||
                UserSimplePreference.checkStaffPermission("DELETE_EVENT"))
              PopupMenuButton(
                color: Colors.white,
                icon: const Icon(Icons.more_vert),
                onSelected: (value) {
                  if (value == 1) {
                    Navigator.of(context)
                        .push(MaterialPageRoute(builder: (context) {
                      return const EditEventPage();
                    })).whenComplete(() {
                      Provider.of<EventProvider>(context, listen: false)
                          .fetchEventDetails();
                    });
                  } else {
                    deleteFieldDialog(provider.currentEvent!.id);
                  }
                },
                itemBuilder: (context) {
                  return [
                    if (UserSimplePreference.checkStaffPermission(
                        "UPDATE_EVENT"))
                      PopupMenuItem(
                          value: 1,
                          child: Text(
                            'Edit Event',
                            style: textStyle(fontSize: 14, color: Colors.black),
                          )),
                    if (UserSimplePreference.checkStaffPermission(
                        "DELETE_EVENT"))
                      PopupMenuItem(
                          value: 2,
                          child: Text(
                            'Delete Event',
                            style: textStyle(fontSize: 14, color: Colors.black),
                          ))
                  ];
                },
              )
          ],
          title: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              provider.currentEvent != null
                  ? provider.currentEvent!.eventTitle
                  : "Event Details",
              style: textStyle(
                color: const Color(0xFF1E1E1E),
                fontSize: 18,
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
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16.0, vertical: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Event Image & Field Card
                        Card(
                          elevation: 1,
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18)),
                          shadowColor: Colors.black.withOpacity(0.06),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(14),
                                  child: CachedNetworkImage(
                                    imageUrl: eventProviderModel
                                        .currentEvent!.imageUrl,
                                    height: 90,
                                    width: 90,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(width: 18),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        eventProviderModel.currentField!.name,
                                        style: textStyle(
                                          color: Color(0xFF1E1E1E),
                                          fontSize: 17,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Row(
                                        children: [
                                          const Icon(Icons.location_on,
                                              color: borderGrey, size: 16),
                                          const SizedBox(width: 4),
                                          Expanded(
                                            child: Text(
                                              eventProviderModel
                                                  .currentField!.address,
                                              style: textStyle(
                                                color: borderGrey,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                              ),
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 10),
                                      Row(
                                        children: [
                                          Image.asset(
                                            'assets/icons/rupee-symbol.png',
                                            width: 16,
                                            height: 16,
                                            color: primaryOrange,
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            'Entry fee: Rs ${eventProviderModel.currentEvent!.eventFee}',
                                            style: textStyle(
                                              color: primaryOrange,
                                              fontSize: 13,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 22),
                        // Section Header: Event Timings
                        Row(
                          children: [
                            Container(
                                width: 5, height: 22, color: primaryOrange),
                            SizedBox(width: 8),
                            Text('Event Timings',
                                style: textStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black)),
                          ],
                        ),
                        SizedBox(height: 14),
                        // Timings
                        Row(
                          children: [
                            Icon(Icons.watch_later_outlined,
                                color: primaryOrange, size: 20),
                            SizedBox(width: 8),
                            Text('Starts:',
                                style: textStyle(
                                    color: primaryOrange,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600)),
                            SizedBox(width: 10),
                            Text(
                                DateFormat('dd-MM-yyyy').format(
                                    eventProviderModel.currentEvent!.startData),
                                style: textStyle(
                                    color: Colors.black87,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600)),
                            SizedBox(width: 10),
                            Text(
                                eventProviderModel.currentEvent!.startTime
                                    .format(context),
                                style: textStyle(
                                    color: Colors.black87,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600)),
                          ],
                        ),
                        SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(Icons.watch_later_outlined,
                                color: primaryOrange, size: 20),
                            SizedBox(width: 8),
                            Text('Ends:',
                                style: textStyle(
                                    color: primaryOrange,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600)),
                            SizedBox(width: 10),
                            Text(
                                DateFormat('dd-MM-yyyy').format(
                                    eventProviderModel.currentEvent!.endDate),
                                style: textStyle(
                                    color: Colors.black87,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600)),
                            SizedBox(width: 10),
                            Text(
                                eventProviderModel.currentEvent!.endTime
                                    .format(context),
                                style: textStyle(
                                    color: Colors.black87,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600)),
                          ],
                        ),
                        if (eventProviderModel.currentEvent!.deadline !=
                            null) ...[
                          SizedBox(height: 10),
                          Container(
                            decoration: BoxDecoration(
                              color: primaryOrange.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.event,
                                    color: primaryOrange, size: 16),
                                SizedBox(width: 6),
                                Text('Registration closes:',
                                    style: textStyle(
                                        color: primaryOrange,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600)),
                                SizedBox(width: 6),
                                Text(
                                    DateFormat('dd-MM-yyyy').format(
                                        eventProviderModel
                                            .currentEvent!.deadline!),
                                    style: textStyle(
                                        color: Colors.black87,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ),
                        ],
                        SizedBox(height: 22),
                        // Section Header: Description
                        Row(
                          children: [
                            Container(
                                width: 5, height: 22, color: primaryOrange),
                            SizedBox(width: 8),
                            Text('Description',
                                style: textStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black)),
                          ],
                        ),
                        SizedBox(height: 10),
                        Card(
                          elevation: 0,
                          color: Color(0xFFF7F7F9),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14)),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 14),
                            child: Text(
                              eventProviderModel.currentEvent!.description,
                              style: textStyle(
                                  color: Color(0xFF6F6F6F),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500),
                            ),
                          ),
                        ),
                        SizedBox(height: 22),
                        // Stats Cards
                        Row(
                          children: [
                            Expanded(
                              child: SizedBox(
                                height: 110,
                                child: Card(
                                  elevation: 0,
                                  color: Colors.white,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12)),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 8, horizontal: 8),
                                    child: Center(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Flexible(
                                            child: FittedBox(
                                              fit: BoxFit.scaleDown,
                                              child: Text('Total Participants',
                                                  style: textStyle(
                                                      color: primaryOrange,
                                                      fontSize: 11,
                                                      fontWeight:
                                                          FontWeight.w600)),
                                            ),
                                          ),
                                          SizedBox(height: 4),
                                          Flexible(
                                            child: FittedBox(
                                              fit: BoxFit.scaleDown,
                                              child: Text(
                                                  eventProviderModel
                                                      .currentEvent!
                                                      .total_participants
                                                      .toString(),
                                                  style: textStyle(
                                                      color: primaryOrange,
                                                      fontSize: 15,
                                                      fontWeight:
                                                          FontWeight.w700)),
                                            ),
                                          ),
                                          SizedBox(height: 2),
                                          Flexible(
                                            child: FittedBox(
                                              fit: BoxFit.scaleDown,
                                              child: Text(
                                                  'Max: ${eventProviderModel.currentEvent!.maxParticipation}',
                                                  style: textStyle(
                                                      color: borderGrey,
                                                      fontSize: 10,
                                                      fontWeight:
                                                          FontWeight.w500)),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 14),
                            Expanded(
                              child: SizedBox(
                                height: 100,
                                child: Card(
                                  elevation: 0,
                                  color: primaryOrange,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12)),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 18, horizontal: 10),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            SvgPicture.asset(
                                                'assets/icons/money_bag.svg',
                                                height: 18),
                                            SizedBox(width: 6),
                                            Text('Collection',
                                                style: textStyle(
                                                    color: Colors.white,
                                                    fontSize: 13,
                                                    fontWeight:
                                                        FontWeight.w600)),
                                          ],
                                        ),
                                        SizedBox(height: 8),
                                        Text(
                                            'Rs ${eventProviderModel.currentEvent!.total_collection}',
                                            style: textStyle(
                                                color: Colors.white,
                                                fontSize: 16,
                                                fontWeight: FontWeight.w700)),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 18),
                        // Minimum Points Chip
                        if (eventProviderModel.currentEvent!.min_points > 0)
                          Center(
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: Colors.red.withOpacity(0.08),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                'Minimum ${eventProviderModel.currentEvent!.min_points} points are required to join this event.',
                                style: textStyle(
                                    color: Colors.red,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
                        SizedBox(height: 24),
                        // Section Header: Participants
                        Row(
                          children: [
                            Container(
                                width: 5, height: 22, color: primaryOrange),
                            SizedBox(width: 8),
                            Text(
                                'Participants (${eventProviderModel.currentEvent!.total_participants})',
                                style: textStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black)),
                          ],
                        ),
                        SizedBox(height: 14),
                        // Participants List
                        ListView.separated(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: eventProviderModel.participants.length,
                          separatorBuilder: (_, __) => SizedBox(height: 14),
                          itemBuilder: (context, index) {
                            final p = eventProviderModel.participants[index];
                            return Card(
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                              color: Color(0xFFF7F7F9),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 10, horizontal: 12),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 54,
                                      height: 54,
                                      decoration: BoxDecoration(
                                        color: Color(0xff488CCA),
                                        borderRadius: BorderRadius.circular(12),
                                        image: DecorationImage(
                                          image: p.teamProfile!.isNotEmpty
                                              ? CachedNetworkImageProvider(
                                                  p.teamProfile!)
                                              : const AssetImage(
                                                      'assets/images/img_team_placeholder.png')
                                                  as ImageProvider,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 14),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(p.ownerName ?? '',
                                              style: textStyle(
                                                  fontSize: 15,
                                                  color: Color(0xFF1E1E1E),
                                                  fontWeight: FontWeight.w700)),
                                          SizedBox(height: 2),
                                          Text(p.teamName ?? '',
                                              style: textStyle(
                                                  fontSize: 12,
                                                  color: borderGrey,
                                                  fontWeight: FontWeight.w500)),
                                          SizedBox(height: 4),
                                          Text('Mobile: ${p.ownerMobile}',
                                              style: textStyle(
                                                  color: borderGrey,
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.w500)),
                                        ],
                                      ),
                                    ),
                                    SizedBox(width: 10),
                                    GestureDetector(
                                      onTap: () {
                                        if (p.ownerMobile != null &&
                                            p.ownerMobile!.isNotEmpty) {
                                          final Uri phoneUri = Uri(
                                              scheme: 'tel',
                                              path: p.ownerMobile);
                                          launchUrl(phoneUri);
                                        }
                                      },
                                      child: Container(
                                        padding: EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color:
                                              primaryOrange.withOpacity(0.08),
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: Icon(Icons.call,
                                            color: primaryOrange, size: 22),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                        SizedBox(height: 30),
                      ],
                    ),
                  ),
                );
        }),
      ),
    );
  }
}
