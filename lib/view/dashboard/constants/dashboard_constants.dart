import 'package:flutter/material.dart';

class DashboardConstants {
  // Spacing
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double mediumPadding = 12.0;
  static const double largePadding = 24.0;
  
  // Border Radius
  static const double cardRadius = 12.0;
  static const double buttonRadius = 8.0;
  
  // Animation Durations
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
  static const Duration fastAnimationDuration = Duration(milliseconds: 150);
  static const Duration slowAnimationDuration = Duration(milliseconds: 500);
  
  // Colors
  static const Color primaryColor = Color(0xFFFF6B00);
  static const Color backgroundColor = Colors.white;
  static const Color cardBackground = Color(0xFFF7F7F7);
  static const Color textPrimary = Colors.black;
  static const Color textSecondary = Color(0xFF606063);
  static const Color dividerColor = Color(0xFFEEEEEE);
  static const Color successColor = Color(0xFF4CAF50);
  static const Color errorColor = Color(0xFFE53935);
  static const Color warningColor = Color(0xFFFFA000);
  static const Color infoColor = Color(0xFF2196F3);
  
  // Text Styles
  static const double heading1Size = 24.0;
  static const double heading2Size = 20.0;
  static const double heading3Size = 18.0;
  static const double body1Size = 16.0;
  static const double body2Size = 14.0;
  static const double captionSize = 12.0;
  static const double overlineSize = 10.0;
  
  // Icons
  static const double iconSizeSmall = 20.0;
  static const double iconSizeMedium = 24.0;
  static const double iconSizeLarge = 32.0;
  
  // Shadows
  static List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.05),
      offset: const Offset(0, 2),
      blurRadius: 4,
      spreadRadius: 0,
    ),
  ];
  
  static List<BoxShadow> buttonShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.1),
      offset: const Offset(0, 2),
      blurRadius: 4,
      spreadRadius: 0,
    ),
  ];
  
  // Default empty states
  static const String noBookingsMessage = "No bookings found";
  static const String noEventsMessage = "No events created";
  static const String noFieldsMessage = "No fields available";
  static const String errorLoadingMessage = "Error loading data";
  static const String tryAgainMessage = "Please try again";
  
  // Button Texts
  static const String addFieldText = "ADD FIELD";
  static const String offlineBookingText = "OFFLINE BOOKING";
  static const String createEventText = "CREATE EVENT";
  static const String viewAllText = "VIEW ALL";
  
  // Section Headers
  static const String todayHeader = "Today's";
  static const String weeklyHeader = "Weekly";
  static const String eventsHeader = "Events";
  static const String upcomingBookingsHeader = "Upcoming Bookings";
  static const String ongoingMatchesHeader = "Ongoing Matches";
  
  // Placeholder URLs
  static const String defaultFieldImage = "assets/images/field_placeholder.png";
  static const String defaultAvatar = "assets/images/avatar_placeholder.png";
  
  // Animation curves
  static const Curve defaultCurve = Curves.easeInOut;
  static const Curve fastOutSlowInCurve = Curves.fastOutSlowIn;
  
  // Maximum values
  static const int maxNotificationCount = 99;
  static const int maxTitleLength = 30;
  static const int maxDescriptionLength = 100;
  
  // Date formats
  static const String dateFormat = 'd MMM, yyyy';
  static const String timeFormat = 'h:mma';
  static const String dateTimeFormat = 'd MMM, yyyy h:mma';
  static const String apiDateFormat = 'yyyy-MM-dd';
  static const String apiTimeFormat = 'HH:mm:ss';
  
  // API timeouts
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);
  static const Duration sendTimeout = Duration(seconds: 10);
}
