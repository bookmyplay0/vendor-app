import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';
import 'package:futsal_arena_vendor/utils/size_config.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:slider_button/slider_button.dart';

class WithdrawPageBottomSheet extends StatefulWidget {
  const WithdrawPageBottomSheet({super.key});

  @override
  State<WithdrawPageBottomSheet> createState() =>
      _WithdrawPageBottomSheetState();
}

class _WithdrawPageBottomSheetState extends State<WithdrawPageBottomSheet> {
  bool isSlided = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(40), topRight: Radius.circular(40))),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            decoration: const BoxDecoration(
                border:
                    Border(bottom: BorderSide(color: borderGrey, width: 2))),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Withdraw',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  icon: const Icon(
                    Icons.cancel,
                    size: 26,
                    color: Color.fromRGBO(111, 111, 111, 0.3),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: getProportionateScreenHeight(16),
                    ),
                    Text(
                      'Account No',
                      style: GoogleFonts.poppins(
                        color: const Color(0xFFF15025),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(
                      height: getProportionateScreenHeight(16),
                    ),
                    Text(
                      'IFSC Code',
                      style: GoogleFonts.poppins(
                        color: const Color(0xFFF15025),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(
                      height: getProportionateScreenHeight(16),
                    ),
                    Text(
                      'Bank Name',
                      style: GoogleFonts.poppins(
                        color: const Color(0xFFF15025),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    )
                  ],
                ),
                SizedBox(
                  width: getProportionateScreenWidth(21),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: getProportionateScreenHeight(16),
                    ),
                    Text(
                      ':      00012345678912',
                      style: GoogleFonts.poppins(
                        color: Colors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(
                      height: getProportionateScreenHeight(16),
                    ),
                    Text(
                      ':      SBIN0012345',
                      style: GoogleFonts.poppins(
                        color: Colors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(
                      height: getProportionateScreenHeight(16),
                    ),
                    Text(
                      ':      State Bank Of India',
                      style: GoogleFonts.poppins(
                        color: Colors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 5),
            height: SizeConfig.screenHeight * 0.06,
            width: SizeConfig.screenWidth * 0.92,
            padding: const EdgeInsets.fromLTRB(20.0, 0.0, 20.0, 0.0),
            decoration: BoxDecoration(
              border: Border.all(color: primaryOrange, width: 1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.edit, color: primaryOrange),
                  Text('  Change bank details',
                      style: TextStyle(
                          fontSize: 16,
                          color: primaryOrange,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500)),
                ],
              ),
            ),
          ),
          Container(
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(vertical: 25, horizontal: 16),
            child: TextFormField(
              keyboardType: TextInputType.number,
              autofocus: true,
              style: GoogleFonts.poppins(color: Colors.black),
              cursorColor: primaryOrange,
              decoration: InputDecoration(
                floatingLabelStyle: GoogleFonts.poppins(color: primaryOrange),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                  borderSide: const BorderSide(width: 2, color: secondaryGrey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                  borderSide: const BorderSide(width: 2, color: primaryOrange),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                  borderSide: const BorderSide(width: 2, color: secondaryGrey),
                ),
                labelText: 'Enter Amount',
                contentPadding: const EdgeInsets.all(10),
                labelStyle: GoogleFonts.poppins(color: secondaryGrey),
              ),
            ),
          ),
          !isSlided
              ? Container(
                  decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [
                        const Color(0xFFF15025).withOpacity(0.68),
                        const Color(0xFFF15025)
                      ]),
                      borderRadius: BorderRadius.circular(100)),
                  child: SliderButton(
                    action: () async{
                      // Navigator.of(context).pop();
                      setState(() {
                        isSlided = true;
                      });

                      return true;
                    },
                    highlightedColor: Colors.green,
                    alignLabel: Alignment.center,
                    shimmer: false,
                    label: Text(
                      'Confirm to Withdraw',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    height: getProportionateScreenHeight(50),
                    buttonSize: getProportionateScreenHeight(34),
                    width: SizeConfig.screenWidth * 0.9,
                    backgroundColor: Colors.transparent,
                  ),
                )
              : Container(
                  height: getProportionateScreenHeight(50),
                  width: getProportionateScreenHeight(50),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: primaryOrange),
                  padding: const EdgeInsets.all(10),
                  child: const Icon(
                    Icons.check,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
          SizedBox(
            height: getProportionateScreenHeight(16),
          )
        ],
      ),
    );
  }
}
