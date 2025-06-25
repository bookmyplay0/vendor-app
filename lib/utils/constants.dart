import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

// Global text style with Roboto font
TextStyle textStyle({
  double? fontSize,
  Color? color,
  FontWeight? fontWeight,
  double? letterSpacing,
  double? height,
}) {
  return GoogleFonts.roboto(
    fontSize: fontSize,
    color: color,
    fontWeight: fontWeight,
    letterSpacing: letterSpacing,
    height: height,
  );
}

const Color primaryOrange = Color(0xFFF15025);

class ThemeClass {
  static ThemeData lightTheme = ThemeData(
      scaffoldBackgroundColor: Colors.white,
      colorScheme: const ColorScheme.light(),
      fontFamily: "Poppins",
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryBlue,
      ));
}

void showToast(String text, {bool isError = true}) => Fluttertoast.showToast(
      msg: text,
      fontSize: 13.0,
      backgroundColor: isError ? Colors.red : Colors.green,
      textColor: Colors.white,
      gravity: ToastGravity.BOTTOM,
    );

const Color primaryBlue = Color(0xFF488CCA);
const Color dullBlue = Color(0xFFD4E9F7);
const Color bgColor = Color(0xFFF7F7F7);
const Color greyText = Color(0xFF6F6F6F);
const Color secondaryGrey = Color(0xFF6F6F6F);
const Color greenText = Color(0xFF10A203);
const Color borderGrey = Color(0xFF9EA3A7);
const Color messageBlue = Color(0xFFC8E5FF);
const Color messageText = Color(0xFF234F68);
const Color colorGrey = Color(0xFFEFEFEF);
const Color colorGreyDark = Color(0xFF6F6F6F);
const Color colorGreyDark2 = Color(0xFF474747);

const baseUrl = "https://bookmyplay.in/futsalv2/public/api/";

class Utils {
  static void callNumber(String phoneNumber) async {
    final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    } else {
      showToast("Could not open the dialer.");
    }
  }

  static void sendMessage(String phoneNumber) async {
    final Uri smsUri = Uri(scheme: 'sms', path: phoneNumber);
    if (await canLaunchUrl(smsUri)) {
      await launchUrl(smsUri);
    } else {
      showToast("Could not open the messaging app.");
    }
  }

  static void openUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      showToast("Could not open the browser app.");
    }
  }

  static String getBookingStatusIcon(String status) {
    if (status == "BOOKED" || status == 'SUCCESS') {
      return "assets/icons/ic_booking_booked.svg";
    } else if (status == "PENDING") {
      return "assets/icons/ic_booking_pending.svg";
    } else if (status == "PARTIAL") {
      return "assets/icons/ic_booking_partial.svg";
    } else if (status == 'EXPIRED') {
      return "assets/icons/ic_booking_expired.svg";
    } else if (status == "INCOMPLETE" ||
        status == "CANCELLED" ||
        status == "VENDOR_CANCELLED" ||
        status == "ADMIN_CANCELLED" ||
        status == 'FAILED') {
      return "assets/icons/ic_booking_failed.svg";
    } else if (status == "REFUNDED") {
      return "assets/icons/ic_booking_refunded.svg";
    } else if (status == "COMPLETED" || status == "ACCEPTED") {
      return "assets/icons/ic_booking_completed.svg";
    } else {
      return "assets/icons/ic_booking_pending.svg";
    }
  }

  static void showMessageDialog(
      BuildContext context, String title, String message) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            title,
            style: TextStyle(color: Colors.black, fontSize: 14),
          ),
          content: Text(
            message,
            style: TextStyle(color: Colors.black, fontSize: 14),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context), // Close dialog
              child: Text(
                "OK",
                style: TextStyle(color: Colors.black, fontSize: 14),
              ),
            ),
          ],
        );
      },
    );
  }

  static Color getBookingStatusColor(String status) {
    if (status == "BOOKED" || status == 'SUCCESS') {
      return Color(0xFF10A203);
    } else if (status == "PENDING") {
      return Color(0xFFFFA600);
    } else if (status == "PARTIAL") {
      return Color(0xFFFFC01D);
    } else if (status == "INCOMPLETE" ||
        status == "CANCELLED" ||
        status == "VENDOR_CANCELLED" ||
        status == "ADMIN_CANCELLED" ||
        status == 'EXPIRED' ||
        status == 'FAILED') {
      return Color(0xFFF15025);
    } else if (status == "REFUNDED") {
      return Color(0xFF488CCA);
    } else if (status == "COMPLETED" || status == 'ACCEPTED') {
      return Color(0xFF10A203);
    } else {
      return Color(0xFFFFA600);
    }
  }
}

class ApiClient {
  static const String HOST = "bookmyplay.in";
  static const String PATH = "/futsalv2/public/api/";

  static const String GET_STAFF_LIST = PATH + "get_vendor_staff_list";
  static const String GET_STAFF_DETAIL = PATH + "get_vendor_staff_details";
  static const String ADD_STAFF_DETAIL = PATH + "add_vendor_staff";
  static const String UPDATE_STAFF_DETAIL = PATH + "update_vendor_staff";
  static const String DELETE_STAFF_DETAIL = PATH + "delete_vendor_staff";
  static const String SAVE_VENDOR_FCM_TOKEN = PATH + "save_vendor_fcm_token";

  static const String GET_MY_VENDORS = PATH + "get_my_vendors";
  static const String GET_NOTIFICATIONS = PATH + "get_vendor_notifications";
  static const String DELETE_VENDOR_ACCOUNT = PATH + "delete_vendor_account";
}
