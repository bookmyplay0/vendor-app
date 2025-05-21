import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';
import 'package:futsal_arena_vendor/utils/size_config.dart';
import 'package:futsal_arena_vendor/view/signup_page.dart';
import 'package:futsal_arena_vendor/widgets/otp_text_field.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../utils/shared_preferences.dart';

class VerifyOtpPage extends StatefulWidget {
  final String mobileNumber;
  const VerifyOtpPage({required this.mobileNumber,super.key});

  @override
  State<VerifyOtpPage> createState() => _VerifyOtpPageState();
}

class _VerifyOtpPageState extends State<VerifyOtpPage> {

  TextEditingController otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<AuthProvider>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                'Verify Phone\n Number',
                softWrap: true,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  color: const Color(0xFFF15025),
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.10,
                ),
              ),
            ),
            SizedBox(
              height: getProportionateScreenHeight(24),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Enter OTP',
                  style: GoogleFonts.poppins(
                    color: const Color(0xFF3C3744),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  '00:58',
                  style: GoogleFonts.poppins(
                    color: const Color(0xFF3C3744),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                )
              ],
            ),
            SizedBox(
              height: getProportionateScreenHeight(24),
            ),
            Center(
                child: Text(
              'We have sent you access code Via SMS for mobile number verification',
              textAlign: TextAlign.center,
              softWrap: true,
              style: GoogleFonts.poppins(
                color: const Color(0xFF3C3744),
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            )),
            SizedBox(height: getProportionateScreenHeight(42)),
            Center(child: OtpTextField(

                onCompleted: (value) {
                  otpController.text = value;
                }
              )
            ),
            SizedBox(
              height: getProportionateScreenHeight(52),
            ),
            Center(
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryOrange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    minimumSize: Size(
                      getProportionateScreenWidth(250),
                      getProportionateScreenHeight(54),
                    ),
                  ),
                  onPressed: () async{

                    String? token = await FirebaseMessaging.instance.getToken();
                    if(token!=null){
                      print("Saved the token");
                      UserSimplePreference.setFcmToken(token);
                    }

                    provider.verifyOtp(widget.mobileNumber, otpController.text, context);

                    // Navigator.of(context).push(
                    //   MaterialPageRoute(
                    //     builder: (context) {
                    //       return const SignupPage();
                    //     },
                    //   ),
                    // );
                  },
                  child: Text(
                    'Submit',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  )),
            ),
            SizedBox(
              height: getProportionateScreenHeight(20),
            ),
            Center(
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'Don’t Receive the OTP? ',
                      style: GoogleFonts.poppins(
                        color: const Color(0xFF3C3744),
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    TextSpan(
                      text: 'Resend OTP',
                      style: GoogleFonts.poppins(
                        color: const Color(0xFF3066BE),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          // Single tapped.
                        },
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
