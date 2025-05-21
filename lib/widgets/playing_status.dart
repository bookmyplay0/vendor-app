

import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class RefreshingPlayingStatus extends StatefulWidget {
  final String endTime;
  bool isDetailPage;
  Color color;
  double fontSize;
  bool isEventPage;

  RefreshingPlayingStatus({required this.endTime, this.isDetailPage = false,this.color=Colors.white,this.fontSize=12,this.isEventPage=false});

  @override
  _RefreshingPlayingStatus createState() => _RefreshingPlayingStatus();
}

class _RefreshingPlayingStatus extends State<RefreshingPlayingStatus> {
  late Timer _timer;

  @override
  void initState() {
    super.initState();

    print("End time ${widget.endTime}");
    // Set a Timer to refresh the widget every minute
    _timer = Timer.periodic(const Duration(minutes: 1), (timer) {
      setState(() {}); // Refresh the widget by calling setState
    });
  }

  @override
  void dispose() {
    _timer.cancel(); // Cancel the timer to avoid memory leaks
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Parse the endTime and calculate the difference
    final now = DateTime.now();
    final parsedTime = DateFormat('yyyy-MM-dd HH:mm:ss').parse(widget.endTime);

    final endTime = DateTime(parsedTime.year, parsedTime.month, parsedTime.day, parsedTime.hour, parsedTime.minute, parsedTime.second);

    int minutesLeft = parsedTime.difference(now).inMinutes;
    int hoursLeft = parsedTime.difference(now).inHours;
    int daysLeft = parsedTime.difference(now).inDays;

    String data="";

    if(widget.isEventPage){
      if(minutesLeft>0){
        if(daysLeft>0 && daysLeft<2){
          data="Closes in $daysLeft day";
        }else if(daysLeft>0){
          data="Closes in $daysLeft days";
        }else if(hoursLeft>0 && hoursLeft<2){
          data="Closes in $hoursLeft hour";
        }else if(hoursLeft>0){
          data="Closes in $hoursLeft hours";
        }else if(minutesLeft>0 && minutesLeft<2){
          data="Closes in $minutesLeft min";
        }else if(minutesLeft>0){
          data="Closes in $minutesLeft mins";
        }
      }
    }else if(!widget.isDetailPage){
      if(minutesLeft>0){
        if(daysLeft>0 && daysLeft<2){
          data="Playing | $daysLeft day left";
        }else if(daysLeft>0){
          data="Playing | $daysLeft days left";
        }else if(hoursLeft>0 && hoursLeft<2){
          data="Playing | $hoursLeft hour left";
        }else if(hoursLeft>0){
          data="Playing | $hoursLeft hours left";
        }else if(minutesLeft>0 && minutesLeft<2){
          data="Playing | $minutesLeft min left";
        }else if(minutesLeft>0){
          data="Playing | $minutesLeft mins left";
        }
      }else{
        daysLeft=-daysLeft;
        hoursLeft=-hoursLeft;
        minutesLeft=-minutesLeft;

        if(daysLeft>0 && daysLeft<2){
          data="Played | $daysLeft day ago";
        }else if(daysLeft>0){
          data="Played | $daysLeft days ago";
        }else if(hoursLeft>0 && hoursLeft<2){
          data="Played | $hoursLeft hour ago";
        }else if(hoursLeft>0){
          data="Played | $hoursLeft hours ago";
        }else if(minutesLeft>0 && minutesLeft<2){
          data="Played | $minutesLeft min ago";
        }else if(minutesLeft>0){
          data="Played | $minutesLeft mins ago";
        }
      }
    }else{
      if(minutesLeft>0){
        if(daysLeft>0 && daysLeft<2){
          data="Playing\n $daysLeft day left";
        }else if(daysLeft>0){
          data="Playing\n $daysLeft days left";
        }else if(hoursLeft>0 && hoursLeft<2){
          data="Playing\n $hoursLeft hour left";
        }else if(hoursLeft>0){
          data="Playing\n $hoursLeft hours left";
        }else if(minutesLeft>0 && minutesLeft<2){
          data="Playing\n $minutesLeft min left";
        }else if(minutesLeft>0){
          data="Playing\n $minutesLeft mins left";
        }
      }else{
        daysLeft=-daysLeft;
        hoursLeft=-hoursLeft;
        minutesLeft=-minutesLeft;

        if(daysLeft>0 && daysLeft<2){
          data="Played\n $daysLeft day ago";
        }else if(daysLeft>0){
          data="Played\n $daysLeft days ago";
        }else if(hoursLeft>0 && hoursLeft<2){
          data="Played\n $hoursLeft hour ago";
        }else if(hoursLeft>0){
          data="Played\n $hoursLeft hours ago";
        }else if(minutesLeft>0 && minutesLeft<2){
          data="Played\n $minutesLeft min ago";
        }else if(minutesLeft>0){
          data="Played\n $minutesLeft mins ago";
        }
      }
    }

    return data.isNotEmpty?Text(
      data,
      textAlign: TextAlign.center,
      style: GoogleFonts.poppins(
        fontSize: !widget.isDetailPage?8:widget.fontSize,
        fontWeight: FontWeight.w500,
        color: !widget.isDetailPage?Colors.orange:Colors.white, // Replace with primaryOrange if defined
      ),
    ):SizedBox();
  }
}