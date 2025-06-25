import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

import '../models/event_model.dart';
import '../providers/event_provider.dart';
import '../utils/constants.dart';
import '../utils/size_config.dart';
import 'event_details_page.dart';

class MyEventsPage extends StatefulWidget {
  const MyEventsPage({Key? key}) : super(key: key);

  @override
  State<MyEventsPage> createState() => _MyEventsPageState();
}

class _MyEventsPageState extends State<MyEventsPage> {
  final textController = TextEditingController();
  bool allBookings = false;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      setState(() {
        isLoading = true;
      });
      Provider.of<EventProvider>(context, listen: false)
          .fetchAllEvents()
          .then((value) {
        setState(() {
          isLoading = false;
        });
      }).onError((error, stack) {
        setState(() {
          isLoading = false;
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<EventProvider>(context, listen: true);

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
        // actions: [
        //   GestureDetector(
        //     onTap: () async{
        //       setState(() {
        //         allBookings = !allBookings;
        //       });
        //       print(provider.fields![0].id);
        //       print(provider.allEvents![0].fieldId);
        //     },
        //     child: Container(
        //       margin: const EdgeInsets.only(right: 10),
        //       padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        //       decoration: BoxDecoration(
        //           borderRadius: BorderRadius.circular(8),
        //           color: !allBookings ? const Color(0xFFF15025) : Colors.white,
        //           border: !allBookings
        //               ? Border.all(color: Colors.white, width: 1)
        //               : Border.all(color: const Color(0xFFF15025), width: 1)),
        //       child: Text(!allBookings?"Upcoming Events":"All Events",
        //           style: GoogleFonts.poppins(
        //               fontSize: 8,
        //               color:
        //                   !allBookings ? Colors.white : const Color(0xFF1E1E1E),
        //               // fontFamily: 'Poppins',
        //               fontWeight: FontWeight.w600)),
        //     ),
        //   )
        // ],
        title: Text(
          'My Events',
          style: GoogleFonts.poppins(
            color: const Color(0xFF232329),
            fontSize: 20,
            fontWeight: FontWeight.w600,
            height: 18,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          child: Column(
            children: [
              Container(
                height: 50,
                width: SizeConfig.screenWidth * 0.95,
                padding: const EdgeInsets.fromLTRB(20.0, 0.0, 20.0, 0.0),
                decoration: BoxDecoration(
                  color: const Color(0xffF7F7F7),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Expanded(
                      child: TextField(
                        controller: textController,
                        onChanged: (value) {},
                        // Provider.of<WalletTransactionProvider>(
                        // context,
                        // listen: false)
                        // .searchRestaurants(value),
                        decoration: InputDecoration(
                          hintText: "Search events",
                          hintStyle: TextStyle(
                            fontFamily: 'Poppins',
                            color: Colors.grey.withOpacity(0.7),
                            fontSize: 14.0,
                          ),
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    const Icon(
                      Icons.search,
                      color: Color(0xFFC0C0CF),
                      size: 25,
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: getProportionateScreenHeight(16),
              ),
              Expanded(child: Consumer<EventProvider>(
                  builder: (context, eventProviderModel, child) {
                return RefreshIndicator(
                  color: primaryOrange,
                  onRefresh: () async {
                    await provider.fetchAllEvents();
                  },
                  child: isLoading
                      ? Center(
                          child: CircularProgressIndicator(
                            color: primaryOrange,
                          ),
                        )
                      : ListView.builder(
                          itemCount: eventProviderModel.allEvents!.length,
                          itemBuilder: (BuildContext context, int index) {
                            return GestureDetector(
                              onTap: () {
                                eventProviderModel.getEventById(
                                    eventProviderModel.allEvents![index].id);
                                pushScreen(context,
                                    screen: const EventDetailsPage(),
                                    withNavBar: false);
                              },
                              child: bookingCard(
                                  eventProviderModel.allEvents![index],
                                  eventProviderModel.fields!.firstWhere(
                                      (element) =>
                                          element.id ==
                                          eventProviderModel
                                              .allEvents![index].fieldId),
                                  context),
                            );
                          }),
                );
              }))
            ],
          ),
        ),
      ),
    );
  }
}

Widget bookingCard(
    EventModel event, EventFieldData field, BuildContext context) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
    margin: const EdgeInsets.only(bottom: 20),
    decoration: const BoxDecoration(
        color: Color(0xFFF7F7F7),
        borderRadius: BorderRadius.all(Radius.circular(12))),
    child: Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: 100,
                  width: 100,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                    child: CachedNetworkImage(
                      imageUrl: event.imageUrl,
                      height: getProportionateScreenHeight(84),
                      width: getProportionateScreenWidth(110),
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
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    event.eventTitle,
                    style: GoogleFonts.poppins(
                      color: const Color(0xFF232329),
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    field.name,
                    style: GoogleFonts.poppins(
                      color: const Color(0xFF374957),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    field.address,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                      color: const Color(0xFF606063),
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(
                    height: getProportionateScreenHeight(12),
                  ),
                  Text(
                    'On ${DateFormat('d-MMM').format(event.startData)} , Starts at ${(event.startTime).format(context)}',
                    style: GoogleFonts.poppins(
                      color: const Color(0xFF6E6E6E),
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            )
          ],
        )
      ],
    ),
  );
}
