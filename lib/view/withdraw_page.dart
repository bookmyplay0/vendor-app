import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../utils/constants.dart';
import '../utils/size_config.dart';
import '../widgets/withdraw_bottom_sheet.dart';
import '../widgets/withdraw_page_bottom_sheet.dart';

class WithdrawPage extends StatefulWidget {
  const WithdrawPage({Key? key}) : super(key: key);

  @override
  State<WithdrawPage> createState() => _WithdrawPageState();
}

class _WithdrawPageState extends State<WithdrawPage> {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark));

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Align(
          alignment: Alignment.centerLeft,
          child: Text(' Add your bank details',
              style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFF232329),
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w700)),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Column(
                children: [
                  Container(
                    width: SizeConfig.screenWidth * 0.9,
                    margin: const EdgeInsets.symmetric(vertical: 12),
                    child: TextField(
                      decoration: InputDecoration(
                        labelText: 'Account Number',
                        labelStyle: const TextStyle(
                            fontSize: 14,
                            color: primaryOrange,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600),
                        alignLabelWithHint: true,
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 15.0, horizontal: 10),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: const BorderSide(
                              width: 1, color: Color(0xFF6F6F6F)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                          borderSide:
                              const BorderSide(width: 1, color: primaryOrange),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    width: SizeConfig.screenWidth * 0.9,
                    margin: const EdgeInsets.symmetric(vertical: 12),
                    child: TextField(
                      decoration: InputDecoration(
                        labelText: 'Bank Name',
                        labelStyle: const TextStyle(
                            fontSize: 14,
                            color: primaryOrange,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600),
                        alignLabelWithHint: true,
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 15.0, horizontal: 10),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: const BorderSide(
                              width: 1, color: Color(0xFF6F6F6F)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                          borderSide:
                              const BorderSide(width: 1, color: primaryOrange),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    width: SizeConfig.screenWidth * 0.9,
                    margin: const EdgeInsets.symmetric(vertical: 12),
                    child: TextField(
                      decoration: InputDecoration(
                        labelText: 'IFSC Code',
                        labelStyle: const TextStyle(
                            fontSize: 14,
                            color: primaryOrange,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600),
                        alignLabelWithHint: true,
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 15.0, horizontal: 10),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: const BorderSide(
                              width: 1, color: Color(0xFF6F6F6F)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                          borderSide:
                              const BorderSide(width: 1, color: primaryOrange),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    width: SizeConfig.screenWidth * 0.45,
                    height: SizeConfig.screenHeight * 0.06,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(width: 2, color: primaryOrange)),
                    child: const Center(
                        child: Text('CANCEL',
                            style: TextStyle(
                                fontSize: 14,
                                color: primaryOrange,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w500))),
                  ),
                  GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                          isScrollControlled: true,
                          context: context,
                          useRootNavigator: true,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.all(Radius.circular(
                                  SizeConfig.screenWidth * 0.05))),
                          builder: (context) {
                            return WithdrawPageBottomSheet();
                          });
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      width: SizeConfig.screenWidth * 0.45,
                      height: SizeConfig.screenHeight * 0.06,
                      decoration: BoxDecoration(
                        color: primaryOrange,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Center(
                          child: Text('SAVE',
                              style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.white,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w500))),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
