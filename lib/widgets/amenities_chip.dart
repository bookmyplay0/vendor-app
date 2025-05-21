import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/constants.dart';

class AmenitiesChip extends StatelessWidget {
  const AmenitiesChip({super.key, required this.icon, required this.label});
  final Icon icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: icon,
      label: Text(
        label,
        style: GoogleFonts.poppins(color: secondaryGrey, fontSize: 12),
      ),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: const BorderSide(color: secondaryGrey, width: 2)),
      backgroundColor: Colors.white,
      // padding: const EdgeInsets.all(8.0),
    );
  }
}
