import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../utils/size_config.dart';
import 'package:google_fonts/google_fonts.dart';

class DashboardTextCards extends StatelessWidget {
  const DashboardTextCards(
      {super.key, required this.title, required this.subtitle});
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Flexible(
      fit: FlexFit.tight,
      flex: 1,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 13),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.15),
                offset: const Offset(0, 2),
                blurRadius: 15)
          ],
          color: Colors.white,
        ),
        child: Column(
          children: [
            Text(
              title,
              style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w600),
            ),
            SizedBox(
              height: getProportionateScreenHeight(7),
            ),
            Text(
              subtitle,
              style: GoogleFonts.poppins(
                  color: greyText, fontSize: 10, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
