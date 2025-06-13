import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/wallet_balance_model.dart';
import '../providers/wallet_transaction_provider.dart';
import '../utils/constants.dart';
import '../utils/shared_preferences.dart';
import '../utils/size_config.dart';

class EditBankDetailsPage extends StatefulWidget {
  const EditBankDetailsPage({super.key});

  @override
  State<EditBankDetailsPage> createState() => _EditBankDetailsPageState();
}

class _EditBankDetailsPageState extends State<EditBankDetailsPage> {

  TextEditingController aNumber = TextEditingController();
  TextEditingController aName = TextEditingController();
  TextEditingController ifscCode = TextEditingController();
  bool isLoading=false;

  int vendorId = -1;
  checkID() async
  {
    vendorId=await UserSimplePreference.getVendorId();
  }

  @override
  void initState()
  {
    super.initState();
    checkID();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      Provider.of<WalletTransactionProvider>(context, listen: false).checkID().then((value){
        setState(() {
          aNumber.text=(Provider.of<WalletTransactionProvider>(context, listen: false).walletBalanceModel!.data as WalletData).account_number??"";
          aName.text=(Provider.of<WalletTransactionProvider>(context, listen: false).walletBalanceModel!.data as WalletData).account_name??"";
          ifscCode.text=(Provider.of<WalletTransactionProvider>(context, listen: false).walletBalanceModel!.data as WalletData).ifsc_code??"";
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          title: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Bank Details',
              style: GoogleFonts.poppins(
                color: const Color(0xFF1E1E1E),
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Center(
                    child: TextFormField(
                      keyboardType: TextInputType.number,
                      controller: aNumber,
                      style: GoogleFonts.poppins(color: Colors.black),
                      cursorColor: colorGreyDark,
                      decoration: InputDecoration(
                        labelText: 'Account Number',
                        labelStyle: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF6F6F6F),
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600),
                        alignLabelWithHint: true,
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 15.0, horizontal: 15),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: const BorderSide(
                              width: 1, color: Color(0xFF6F6F6F)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                          borderSide: const BorderSide(
                              width: 1, color: primaryOrange),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: getProportionateScreenHeight(16),
                  ),
                  Center(
                    child: TextFormField(
                      controller: aName,
                      style: GoogleFonts.poppins(color: Colors.black),
                      cursorColor: colorGreyDark,
                      decoration: InputDecoration(
                        labelText: 'Account Name',
                        labelStyle: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF6F6F6F),
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600),
                        alignLabelWithHint: true,
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 15.0, horizontal: 15),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: const BorderSide(
                              width: 1, color: Color(0xFF6F6F6F)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                          borderSide: const BorderSide(
                              width: 1, color: primaryOrange),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: getProportionateScreenHeight(16),
                  ),
                  Center(
                    child: TextFormField(
                      controller: ifscCode,
                      style: GoogleFonts.poppins(color: Colors.black),
                      cursorColor: colorGreyDark,
                      decoration: InputDecoration(
                        labelText: 'IFSC Code',
                        labelStyle: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF6F6F6F),
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600),
                        alignLabelWithHint: true,
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 15.0, horizontal: 15),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: const BorderSide(
                              width: 1, color: Color(0xFF6F6F6F)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                          borderSide: const BorderSide(
                              width: 1, color: primaryOrange),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              isLoading?Container(
                  margin: EdgeInsets.symmetric(vertical: 16),
                  child: Center(child: CircularProgressIndicator(color: primaryOrange,),)):Row(
                children: [
                  Flexible(
                    fit: FlexFit.tight,
                    child: OutlinedButton(
                      style: ButtonStyle(
                          side: MaterialStateProperty.all(const BorderSide(
                              color: primaryOrange,
                              width: 2,
                              style: BorderStyle.solid)),
                          shape: MaterialStateProperty.all(RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)))),
                      child: Text(
                        'CANCEL',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          color: const Color(0xFFF15025),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                  SizedBox(
                    width: getProportionateScreenWidth(15),
                  ),
                  Flexible(
                    fit: FlexFit.tight,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: primaryOrange,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          )),
                      child: Text(
                        'SAVE',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          color: const Color.fromARGB(255, 255, 255, 255),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      onPressed: () {
                        FocusScope.of(context).unfocus();
                        setState(() {
                          isLoading=true;
                        });
                        Provider.of<WalletTransactionProvider>(context,listen: false).getSaveAccount(vendorId.toString(), aName.text, aNumber.text, ifscCode.text,context).then((value){
                          setState(() {
                            isLoading=false;
                          });
                        }).catchError((error){
                          setState(() {
                            isLoading=false;
                          });
                        });
                      },
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
