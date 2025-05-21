import 'package:flutter/material.dart';
import '../utils/size_config.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';

class TimeTile extends StatelessWidget {
  const TimeTile(
      {super.key,
      required this.time,
      required this.border,
      required this.textColor});
  final DateTime time;
  final Color border;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.symmetric(
          horizontal: BorderSide(color: border, width: 2),
        ),
      ),
      child: Center(
        child: Text(
          DateFormat.jm().format(time),
          style: GoogleFonts.poppins(
              color: textColor,
              fontSize: SizeConfig.screenHeight * 0.015,
              fontWeight: FontWeight.w400),
        ),
      ),
    );
  }
}
