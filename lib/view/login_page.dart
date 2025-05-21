import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:futsal_arena_vendor/providers/auth_provider.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';
import 'package:futsal_arena_vendor/utils/size_config.dart';
import 'package:futsal_arena_vendor/view/verify_otp_page.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';

import '../firebase_notification_service.dart';
import '../widgets/custom_button.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final FirebaseNotificationService _notificationService = FirebaseNotificationService();

  TextEditingController mobileController = TextEditingController();
  TextEditingController otpController = TextEditingController();
  double _expandedHeight = 0;
  bool isOtpSent=false;
  bool isLoading=false;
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

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AuthProvider>(context,listen: true);

    final defaultPinTheme = PinTheme(
      width: 44,
      height: 44,
      textStyle: TextStyle(fontSize: 20, color: Colors.black, fontWeight: FontWeight.w600),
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
      backgroundColor: Colors.white,
      body: Container(
        margin: EdgeInsets.only(top: MediaQuery.of(context).viewInsets.top+16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 40,),
            Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                      Text("Welcome",style: TextStyle(
                          fontSize: 22,
                          color: primaryOrange,
                          fontWeight: FontWeight.w900
                      ),),

                      SizedBox(
                        height: 8,
                      ),

                      Text("Please auth or sign up to continue using our app",style: TextStyle(
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                          fontSize: 18
                      ),)
                  ],
                )),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: LayoutBuilder(
                    builder: (context,constraints) {
                      _expandedHeight=constraints.maxHeight;
                      return Center(child: Visibility(
                          visible: _expandedHeight>=100,
                          child: Image.asset("assets/images/img_login.png")));
                    }
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: colorGreyDark.withOpacity(0.6),width: 1),
                  borderRadius: BorderRadius.only(topRight: Radius.circular(16),topLeft: Radius.circular(16))
              ),
              padding: EdgeInsets.all(16),
              child: isOtpSent?Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20,),
                  Text("Enter OTP",style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.w900
                  ),),
                  Row(
                    children: [
                      Text("Enter OTP sent to +91 ${mobileController.text}",style: TextStyle(
                          fontSize: 14,
                          color: Colors.black
                      ),),
                      InkWell(
                        onTap: (){
                          setState(() {
                            isOtpSent=false;
                          });
                          _timer!.cancel();
                        },
                        child: Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(Radius.circular(10))
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text("Change",style: Theme.of(context).textTheme.labelMedium!.copyWith(
                                  color: primaryOrange,
                                  fontSize: 14
                              ),),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 30,),
                  Center(
                    child: Pinput(
                      defaultPinTheme: defaultPinTheme,
                      focusedPinTheme: focusedPinTheme,
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.done,
                      focusNode: focusNode,
                      separatorBuilder: (i){
                        return SizedBox(width: 26,);
                      },
                      length: 4,
                      controller: otpController,
                      pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                      showCursor: true,
                      onCompleted: (pin){

                      },
                    ),
                  ),
                  SizedBox(height: 10,),
                  Center(
                    child: _isResendEnabled?Row(
                      mainAxisSize: MainAxisSize.min,
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Didn’t received otp?",style: Theme.of(context).textTheme.labelMedium!.copyWith(
                            fontWeight: FontWeight.w400,
                            color: Colors.black
                        ),),
                        InkWell(
                          onTap: (){
                            setState(() {
                              isLoading=true;
                            });
                            provider.getOtp(mobileController.text.trim(),context).then((value){
                              setState(() {
                                isLoading=false;
                              });
                              if(value){
                                _startCountdown();
                              }else{
                                showToast("Something went wrong, try again later");
                              }

                            }).onError((Exception e,stack){
                              showToast("Something went wrong, try again later");
                              setState(() {
                                isLoading=false;
                              });
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.all(Radius.circular(10))
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text("Resend OTP",style: Theme.of(context).textTheme.labelMedium!.copyWith(
                                    color: primaryOrange,
                                    fontSize: 14
                                ),),
                              ],
                            ),
                          ),
                        )
                      ],
                    ):Text("Resend OTP in ${_seconds} seconds",style: TextStyle(color: colorGreyDark),),
                  ),
                  SizedBox(height: 20,),
                  CustomButton(text: "Verify", onButtonClicked: (){
                    setState(() {
                      isLoading=true;
                    });
                    provider.verifyOtp(mobileController.text, otpController.text, context).then((value){
                      setState(() {
                        isLoading=false;
                      });
                    }).onError((Exception e,stack){
                      setState(() {
                        isLoading=false;
                      });
                      //Show error message
                      showToast("Something went wrong, try again later");
                    });

                  },isLoading: isLoading,),
                  SizedBox(height: 30,),
                ],
              ):Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20,),
                  Text("Login",style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.w900
                  ),),
                  Text("Enter your Mobile",style: TextStyle(
                      fontSize: 14,
                      color: Colors.black
                  ),),
                  SizedBox(height: 30,),
                  TextFormField(
                    maxLines: 1,
                    keyboardType: TextInputType.phone,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    cursorColor: Colors.black,
                    focusNode: focusNode,
                    controller: mobileController,
                    textInputAction: TextInputAction.done,
                    style: TextStyle(
                        color: Colors.black
                    ),
                    onChanged: (text){

                    },
                    decoration: InputDecoration(
                        hintText: "Enter your mobile",
                        hintStyle: TextStyle(
                            color: Colors.black.withValues(alpha: 0.6)
                        ),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                            borderSide: BorderSide(
                                width: 1,
                                color: Colors.black
                            )
                        ),
                        enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                            borderSide: BorderSide(
                                width: 1,
                                color: Colors.black.withValues(alpha: 0.5)
                            )
                        ),
                        prefixIcon: Icon(Icons.phone_android,color: Colors.black,),
                        contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 4)
                    ),
                  ),
                  SizedBox(height: 30,),
                  CustomButton(text: "Send OTP",isLoading: isLoading, onButtonClicked: (){
                    print("Send user otp called");
                    setState(() {
                      isLoading=true;
                    });
                    provider.getOtp(mobileController.text.trim(),context).then((value){
                      if(value){
                        setState(() {
                          isLoading=false;
                          isOtpSent=true;
                        });
                        _startCountdown();
                      }

                    }).onError((Exception e,stack){
                      setState(() {
                        isLoading=false;
                      });
                      showToast("Something went wrong, try again later",isError: true);
                    });
                  },),
                  SizedBox(height: 30,),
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
