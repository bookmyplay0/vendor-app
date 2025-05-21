import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/size_config.dart';

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  bool isPasswordObscure = true;
  bool isCnfPasswordObscure = true;
  @override
  Widget build(BuildContext context) {
    final Widget spacerWidget = SizedBox(
      height: SizeConfig.screenHeight * 0.02,
    );
    return GestureDetector(
      onTap: (){
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: Text(
                  'Change',
                  style: GoogleFonts.poppins(
                      fontSize: 32,
                      color: const Color(0xFFF15025),
                      fontWeight: FontWeight.w600),
                ),
              ),
              Center(
                child: Text(
                  'Password',
                  style: GoogleFonts.poppins(
                      fontSize: 32,
                      color: const Color(0xFFF15025),
                      fontWeight: FontWeight.w600),
                ),
              ),
              spacerWidget,
              Center(
                child: Text(
                  'Make sure you remember your password',
                  style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: const Color(0xFF615D68),
                      fontWeight: FontWeight.w400),
                ),
              ),
              spacerWidget,
              Card(
                elevation: 6,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10)),
                  child: Center(
                    child: TextField(
                      style: GoogleFonts.poppins(),
                      cursorColor: Colors.black,
                      textAlignVertical: TextAlignVertical.center,
                      decoration: InputDecoration(
                        isCollapsed: true,
                        floatingLabelAlignment: FloatingLabelAlignment.center,
                        contentPadding: const EdgeInsets.only(left: 10),
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        border: InputBorder.none,
                        floatingLabelBehavior: FloatingLabelBehavior.never,
                        label: Text(
                          'Current Password',
                          style: GoogleFonts.poppins(
                              color: Colors.black,
                              fontSize: 14,
                              fontWeight: FontWeight.w400),
                        ),
                        prefixIcon: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: SvgPicture.asset(
                            'assets/icons/lock_icon.svg',
                            color: const Color(0xFFF15025),
                          ),
                        ),
                        prefixIconColor: const Color(0xFFF15025),
                      ),
                    ),
                  ),
                ),
              ),
              spacerWidget,
              Card(
                elevation: 6,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10)),
                  child: Center(
                    child: TextField(
                      obscureText: isPasswordObscure,
                      style: GoogleFonts.poppins(),
                      cursorColor: Colors.black,
                      textAlignVertical: TextAlignVertical.center,
                      decoration: InputDecoration(
                        isCollapsed: true,
                        floatingLabelAlignment: FloatingLabelAlignment.center,
                        contentPadding: const EdgeInsets.only(left: 10),
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        border: InputBorder.none,
                        floatingLabelBehavior: FloatingLabelBehavior.never,
                        suffixIconColor: const Color(0x9796A199),
                        suffixIcon: IconButton(
                          icon: isPasswordObscure
                              ? const Icon(
                                  Icons.visibility,
                                )
                              : const Icon(Icons.visibility_off),
                          onPressed: () {
                            setState(() {
                              isPasswordObscure = !isPasswordObscure;
                            });
                          },
                        ),
                        label: Text(
                          'New Password',
                          style: GoogleFonts.poppins(
                              color: Colors.black,
                              fontSize: 14,
                              fontWeight: FontWeight.w400),
                        ),
                        prefixIcon: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: SvgPicture.asset(
                            'assets/icons/lock_icon.svg',
                            color: const Color(0xFFF15025),
                          ),
                        ),
                        prefixIconColor: const Color(0xFFF15025),
                      ),
                    ),
                  ),
                ),
              ),
              spacerWidget,
              Card(
                elevation: 6,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10)),
                  child: Center(
                    child: TextField(
                      obscureText: isCnfPasswordObscure,
                      style: GoogleFonts.poppins(),
                      cursorColor: Colors.black,
                      textAlignVertical: TextAlignVertical.center,
                      decoration: InputDecoration(
                        isCollapsed: true,
                        floatingLabelAlignment: FloatingLabelAlignment.center,
                        contentPadding: const EdgeInsets.only(left: 10),
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        border: InputBorder.none,
                        floatingLabelBehavior: FloatingLabelBehavior.never,
                        suffixIconColor: const Color(0x9796A199),
                        suffixIcon: IconButton(
                          icon: isCnfPasswordObscure
                              ? const Icon(
                                  Icons.visibility,
                                )
                              : const Icon(Icons.visibility_off),
                          onPressed: () {
                            setState(() {
                              isCnfPasswordObscure = !isCnfPasswordObscure;
                            });
                          },
                        ),
                        label: Text(
                          'Confirm Password',
                          style: GoogleFonts.poppins(
                              color: Colors.black,
                              fontSize: 14,
                              fontWeight: FontWeight.w400),
                        ),
                        prefixIcon: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: SvgPicture.asset(
                            'assets/icons/lock_icon.svg',
                            color: const Color(0xFFF15025),
                          ),
                        ),
                        prefixIconColor: const Color(0xFFF15025),
                      ),
                    ),
                  ),
                ),
              ),
              spacerWidget,
              spacerWidget,
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: const Color(0xFFF15025)),
                  child: Center(
                      child: Text(
                    'Confirm Password',
                    style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.white),
                  )),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
