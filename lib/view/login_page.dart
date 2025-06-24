import 'dart:async';

import 'package:RegisterMyPlayOwner/view/dashboard/utils/dashboard_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';

import '../firebase_notification_service.dart';
import '../providers/auth_provider.dart';
import '../utils/constants.dart';
import '../widgets/custom_button.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final FirebaseNotificationService _notificationService =
      FirebaseNotificationService();

  TextEditingController mobileController = TextEditingController();
  TextEditingController otpController = TextEditingController();
  double _expandedHeight = 0;
  bool isOtpSent = false;
  bool isLoading = false;
  final focusNode = FocusNode();
  int _seconds = 30; // Countdown seconds
  Timer? _timer;
  bool _isResendEnabled = false;

  void _startCountdown() {
    setState(() {
      _seconds = 30;
      _isResendEnabled = false;
    });

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_seconds > 0) {
        setState(() {
          _seconds--;
        });
      } else {
        timer.cancel();
        setState(() {
          _isResendEnabled = true;
        });
      }
    });
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _notificationService.initNotifications(context); // Pass context here
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // Cancel the timer when the widget is disposed
    super.dispose();
  }

  // Centralized text style with Roboto font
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

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AuthProvider>(context, listen: true);

    final defaultPinTheme = PinTheme(
      width: 44,
      height: 44,
      textStyle: textStyle(
        fontSize: 20,
        color: Colors.black,
        fontWeight: FontWeight.w600,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: colorGrey),
        borderRadius: BorderRadius.circular(10),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(color: Color.fromRGBO(114, 178, 238, 1)),
      borderRadius: BorderRadius.circular(8),
    );

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white,
              Colors.white.darken(0.1),
            ],
          ),
        ),
        margin:
            EdgeInsets.only(top: MediaQuery.of(context).viewInsets.top + 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 40,
            ),
            Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Welcome",
                      style: textStyle(
                          fontSize: 22,
                          color: primaryOrange,
                          fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Text(
                      "Please auth or sign up to continue using our app",
                      style: textStyle(
                          fontSize: 18,
                          color: Colors.black,
                          fontWeight: FontWeight.w400),
                    )
                  ],
                )),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: LayoutBuilder(builder: (context, constraints) {
                  _expandedHeight = constraints.maxHeight;
                  return Center(
                      child: Visibility(
                          visible: _expandedHeight >= 100,
                          child: Image.asset("assets/images/img_login.png")));
                }),
              ),
            ),
            Container(
              decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                      topRight: Radius.circular(16),
                      topLeft: Radius.circular(16))),
              padding: EdgeInsets.all(16),
              child: isOtpSent
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(
                          height: 20,
                        ),
                        Text(
                          "Enter OTP",
                          style: textStyle(
                              fontSize: 18,
                              color: Colors.black,
                              fontWeight: FontWeight.w900),
                        ),
                        Row(
                          children: [
                            Text(
                              "Enter OTP sent to +91 ${mobileController.text}",
                              style:
                                  textStyle(fontSize: 14, color: Colors.black),
                            ),
                            InkWell(
                              onTap: () {
                                setState(() {
                                  isOtpSent = false;
                                });
                                _timer!.cancel();
                              },
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: const BoxDecoration(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10))),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      "Change",
                                      style: textStyle(
                                          fontSize: 14,
                                          color: primaryOrange,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                        const SizedBox(
                          height: 30,
                        ),
                        Center(
                          child: Pinput(
                            defaultPinTheme: defaultPinTheme,
                            focusedPinTheme: focusedPinTheme,
                            keyboardType: TextInputType.number,
                            textInputAction: TextInputAction.done,
                            focusNode: focusNode,
                            separatorBuilder: (i) {
                              return const SizedBox(
                                width: 26,
                              );
                            },
                            length: 4,
                            controller: otpController,
                            pinputAutovalidateMode:
                                PinputAutovalidateMode.onSubmit,
                            showCursor: true,
                            onCompleted: (pin) {},
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Center(
                          child: _isResendEnabled
                              ? Row(
                                  mainAxisSize: MainAxisSize.min,
                                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "Didn’t received otp?",
                                      style: textStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                          color: Colors.black),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        setState(() {
                                          isLoading = true;
                                        });
                                        provider
                                            .getOtp(
                                                mobileController.text.trim(),
                                                context)
                                            .then((value) {
                                          setState(() {
                                            isLoading = false;
                                          });
                                          if (value) {
                                            _startCountdown();
                                          } else {
                                            showToast(
                                                "Something went wrong, try again later");
                                          }
                                        }).onError((Exception e, stack) {
                                          showToast(
                                              "Something went wrong, try again later");
                                          setState(() {
                                            isLoading = false;
                                          });
                                        });
                                      },
                                      child: Container(
                                        padding: EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(10))),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              "Resend OTP",
                                              style: textStyle(
                                                  fontSize: 14,
                                                  color: primaryOrange,
                                                  fontWeight: FontWeight.w500),
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                )
                              : Text(
                                  "Resend OTP in ${_seconds} seconds",
                                  style: textStyle(
                                      fontSize: 14, color: colorGreyDark),
                                ),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        CustomButton(
                          text: "Verify",
                          textStyle: textStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                          onButtonClicked: () {
                            setState(() {
                              isLoading = true;
                            });
                            provider
                                .verifyOtp(mobileController.text,
                                    otpController.text, context)
                                .then((value) {
                              setState(() {
                                isLoading = false;
                              });
                            }).onError((Exception e, stack) {
                              setState(() {
                                isLoading = false;
                              });
                              //Show error message
                              showToast(
                                  "Something went wrong, try again later");
                            });
                          },
                          isLoading: isLoading,
                        ),
                        SizedBox(
                          height: 30,
                        ),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(
                          height: 20,
                        ),
                        Text(
                          "Login",
                          style: GoogleFonts.roboto(
                              color: Colors.black,
                              fontSize: 18,
                              fontWeight: FontWeight.w900),
                        ),
                        Text(
                          "Enter your Mobile",
                          style: textStyle(fontSize: 14, color: Colors.black),
                        ),
                        SizedBox(
                          height: 30,
                        ),
                        TextFormField(
                          maxLines: 1,
                          keyboardType: TextInputType.phone,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          cursorColor: Colors.black,
                          focusNode: focusNode,
                          controller: mobileController,
                          textInputAction: TextInputAction.done,
                          style: textStyle(color: Colors.black),
                          onChanged: (text) {},
                          decoration: InputDecoration(
                              hintText: "Enter your mobile",
                              hintStyle: textStyle(
                                  color: Colors.black.withValues(alpha: 0.4)),
                              focusedBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)),
                                  borderSide: BorderSide(
                                      width: 1, color: Colors.black)),
                              enabledBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)),
                                  borderSide: BorderSide(
                                      width: 0.8,
                                      color:
                                          Colors.grey.withValues(alpha: 0.5))),
                              prefixIcon: Icon(
                                Icons.phone_android,
                                color: Colors.black,
                              ),
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4)),
                        ),
                        SizedBox(
                          height: 30,
                        ),
                        CustomButton(
                          text: "Send OTP",
                          isLoading: isLoading,
                          onButtonClicked: () {
                            print("Send user otp called");
                            setState(() {
                              isLoading = true;
                            });
                            provider
                                .getOtp(mobileController.text.trim(), context)
                                .then((value) {
                              if (value) {
                                setState(() {
                                  isLoading = false;
                                  isOtpSent = true;
                                });
                                _startCountdown();
                              }
                            }).onError((Exception e, stack) {
                              setState(() {
                                isLoading = false;
                              });
                              showToast("Something went wrong, try again later",
                                  isError: true);
                            });
                          },
                          textStyle: textStyle(),
                        ),
                        SizedBox(
                          height: 30,
                        ),
                      ],
                    ),
            ),
          ],
        ),
      ),
      // bottomSheet: ValueListenableBuilder<bool>(
      //   valueListenable: focusNode.hasFocus ? ValueNotifier(true) : ValueNotifier(false),
      //   builder: (context, isKeyboardOpen, child) {
      //     return isKeyboardOpen
      //         ? Container(
      //       color: Colors.grey[200],
      //       padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      //       child: Row(
      //         mainAxisAlignment: MainAxisAlignment.end,
      //         children: [
      //           ElevatedButton(
      //             onPressed: () {
      //               FocusScope.of(context).unfocus(); // Closes the keyboard
      //             },
      //             child: const Text('Done'),
      //           ),
      //         ],
      //       ),
      //     )
      //         : const SizedBox.shrink();
      //   },
      // ),
    );
  }
}
