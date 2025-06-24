import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final Color? color;
  final double fontSize;
  final FontWeight fontWeight;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onViewAll;
  final bool showViewAll;

  const SectionHeader({
    Key? key,
    required this.title,
    this.color,
    this.fontSize = 16,
    this.fontWeight = FontWeight.w600,
    this.padding,
    this.onViewAll,
    this.showViewAll = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? const EdgeInsets.only(top: 24.0, bottom: 12.0), // Add more top padding
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 18, // Slightly larger font size
              fontWeight: FontWeight.w700, // Bolder
              color: color ?? Colors.black87,
            ),
          ),
          if (showViewAll && onViewAll != null)
            InkWell(
              onTap: onViewAll,
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                child: Row(
                  children: [
                    Text(
                      'View All',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        color: const Color(0xFFFF6B00), // Use primaryOrange
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.arrow_forward_ios,
                      size: 12,
                      color: Color(0xFFFF6B00), // Use primaryOrange
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
