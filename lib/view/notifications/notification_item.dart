



import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../utils/constants.dart';
import 'notification_model.dart';

class NotificationItem extends StatelessWidget{
  NotificationModel notificationData;

  NotificationItem(this.notificationData);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(notificationData.title+" "+notificationData.notification_type,style: TextStyle(
              color: primaryOrange,
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),),
            Text(notificationData.description,style: TextStyle(
                fontSize: 14,
                color: primaryOrange,
                fontWeight: FontWeight.w400
            ),)
          ],
        ),
        SizedBox(height: 8,),
        Align(
          alignment: Alignment.centerRight,
          child: Text(DateFormat("hh:mm a dd MMM yyyy").format(DateTime.parse(notificationData.created_at!)),style: TextStyle(
              color: Colors.grey,
              fontWeight: FontWeight.w400,
              fontSize: 12
          ),),
        ),
        SizedBox(height: 8,),
        Divider(),
        SizedBox(height: 8,)
      ],
    );
  }
}