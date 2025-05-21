import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/utils/size_config.dart';
import 'package:pinput/pinput.dart';
import 'package:google_fonts/google_fonts.dart';

class OtpTextField extends StatefulWidget {
  final Function(String val) onCompleted;

  const OtpTextField({super.key, required this.onCompleted});

  @override
  State<OtpTextField> createState() => _OtpTextFieldState();
}

class _OtpTextFieldState extends State<OtpTextField> {
  @override
  Widget build(BuildContext context) {
    return Pinput(
      onCompleted: (value) {
        widget.onCompleted(value);
      },
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      length: 4,
      separatorBuilder: (v){
        return const SizedBox(width: 30);
      },

      closeKeyboardWhenCompleted: true,
      defaultPinTheme: PinTheme(
        textStyle: GoogleFonts.poppins(
          color: const Color(0xFF3C3744),
          fontSize: 14.78,
          fontWeight: FontWeight.w500,
        ),
        height: getProportionateScreenHeight(40),
        width: getProportionateScreenHeight(40),
        decoration: BoxDecoration(
            border: Border.all(color: Colors.black, width: 1),
            color: Colors.white,
            borderRadius: BorderRadius.circular(100)),
      ),
      focusedPinTheme: PinTheme(
        textStyle: GoogleFonts.poppins(
          color: const Color(0xFF3C3744),
          fontSize: 14.78,
          fontWeight: FontWeight.w500,
        ),
        height: getProportionateScreenHeight(40),
        width: getProportionateScreenHeight(40),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: Colors.black, width: 1),
            color: Colors.white),
      ),
      disabledPinTheme: PinTheme(
        textStyle: GoogleFonts.poppins(
          color: const Color(0xFF3C3744),
          fontSize: 14.78,
          fontWeight: FontWeight.w500,
        ),
        height: getProportionateScreenHeight(40),
        width: getProportionateScreenHeight(40),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: Colors.black, width: 1),
            color: Colors.white),
      ),
    );
  }
}
