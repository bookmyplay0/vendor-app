import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/models/wallet_balance_model.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';
import 'package:futsal_arena_vendor/utils/size_config.dart';
import 'package:futsal_arena_vendor/view/transaction_details_page.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';
import 'package:slider_button/slider_button.dart';

import '../providers/wallet_transaction_provider.dart';
import '../view/edit_bank_details_page.dart';

class WithdrawalBottomSheet extends StatefulWidget {
  final String vendorId;
  const WithdrawalBottomSheet({required this.vendorId, super.key});

  @override
  State<WithdrawalBottomSheet> createState() => _WithdrawalBottomSheetState();
}

class _WithdrawalBottomSheetState extends State<WithdrawalBottomSheet> {
  bool isSlided = false;
  TextEditingController amountController = TextEditingController();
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
                      'Account Name',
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
                      ': ${(Provider.of<WalletTransactionProvider>(context, listen: false).walletBalanceModel!.data as WalletData).account_number??""}',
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
                      ': ${(Provider.of<WalletTransactionProvider>(context, listen: false).walletBalanceModel!.data as WalletData).account_name??""}',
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
                      ': ${(Provider.of<WalletTransactionProvider>(context, listen: false).walletBalanceModel!.data as WalletData).ifsc_code??""}',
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
          InkWell(
            onTap: (){
              Navigator.of(context).pop();
              pushScreen(context,
                  screen: const EditBankDetailsPage(),
                  withNavBar: false).whenComplete((){
                (Provider.of<WalletTransactionProvider>(context, listen: false).checkID());
              });
            },
            child: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(10))
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12,vertical: 0),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Text("Change",style: Theme.of(context).textTheme.labelMedium!.copyWith(
                      color: primaryBlue,
                      fontSize: 16
                  ),),
                ),
              ),
            ),
          ),
          Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.all(16),
            child: TextFormField(
              keyboardType: TextInputType.number,
              controller: amountController,
              style: GoogleFonts.poppins(color: Colors.black),
              decoration: InputDecoration(
                labelText: 'Enter Amount',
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
                      setState(() {
                        isSlided = true;
                      });

                      final provider = Provider.of<WalletTransactionProvider>(
                          context,
                          listen: false);

                      provider.getWithdrawAmount(widget.vendorId,
                          widget.vendorId, amountController.text, context).then((value){
                            provider.checkWithdrawalStatus(provider.txnId).then((value){
                            }).onError((Exception e,stack){
                              showToast(e.toString(),isError: true);
                            });
                      }).onError((error,stack){
                        showToast("Something went wrong",isError: true);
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
