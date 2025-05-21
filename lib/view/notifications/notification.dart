



import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/providers/event_provider.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';
import 'package:futsal_arena_vendor/view/myvendor/my_vendor_provider.dart';
import 'package:futsal_arena_vendor/view/notifications/notification_model.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

import '../booking_detail_page.dart';
import '../event_details_page.dart';
import 'notification_item.dart';

class NotificationPage extends StatefulWidget{

  @override
  State<StatefulWidget> createState() =>_NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage>{
  late MyVendorProvider _myVendorProvider;

  @override
  void initState() {
    super.initState();
    _myVendorProvider=Provider.of<MyVendorProvider>(context,listen: false);

    WidgetsBinding.instance.addPostFrameCallback((_) async{
      _myVendorProvider.fromId=0;
      _myVendorProvider.getNotifications();
    });
  }

  @override
  Widget build(BuildContext context) {
    _myVendorProvider=Provider.of<MyVendorProvider>(context,listen: true);

    return Scaffold(
      body: SafeArea(child: Column(
        children: [
          Container(
            padding: EdgeInsets.only(left: 0,right: 12,top: 6,bottom: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                IconButton(onPressed: (){
                  Navigator.of(context).pop();
                }, icon: Icon(Icons.arrow_back_outlined)),
                SizedBox(width: 6,),
                Text(
                  "Notifications",
                  style: TextStyle(fontSize: 18),
                )
              ],
            ),
          ),
          Expanded(child: Container(
            margin: EdgeInsets.symmetric(horizontal: 16),
            child: _myVendorProvider.isLoading?Center(child: CircularProgressIndicator(color: primaryOrange,),):_myVendorProvider.notifications.isNotEmpty?ListView.builder(
                itemCount: _myVendorProvider.notifications.length,
                shrinkWrap: true,
                itemBuilder: (context,index){
                  NotificationModel notificationData=_myVendorProvider.notifications.elementAt(index);
                  return InkWell(
                      onTap: notificationData.type_id==-1?null:(){
                        if(notificationData.notification_type=="BOOKING"){
                          //Open booking details page
                          pushScreen(
                              context,
                              screen: BookingDetailPage(bookingId: notificationData.type_id),
                              withNavBar: false
                          );
                        }else if(notificationData.notification_type=="EVENT_BOOKING"){
                          //Open event details page
                          context.read<EventProvider>().getEventById(notificationData.type_id);
                          pushScreen(context, screen: const EventDetailsPage(), withNavBar: false);
                        }
                      },
                      child: NotificationItem(notificationData));
            }):Center(child: Text("No notifications yet",style: TextStyle(fontSize: 14),),),
          ))
        ],
      )),
    );
  }
  
}