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
        style: GoogleFonts.poppins(
            color: const Color(0xFF606063),
            fontSize: 13,
            fontWeight: FontWeight.w500),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
      ),
      backgroundColor: const Color(0xFFF6F7FB), // subtle light background
      elevation: 0,
      // No border
    );
  }
}
