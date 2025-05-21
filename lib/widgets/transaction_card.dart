import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/models/wallet_balance_model.dart';
import 'package:futsal_arena_vendor/view/transaction_details_page.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import '../utils/size_config.dart';

class TransactionCard extends StatelessWidget {
  const TransactionCard({super.key, required this.transactionModel});
  final TransactionDatum transactionModel;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        print(transactionModel.typeId.toString());
        pushScreen(context,
            screen: TransactionDetailsPage(
                transID: transactionModel.id.toString()),
            withNavBar: false);
      },
      child: Container(
        decoration: BoxDecoration(
            color: const Color(0xffF7F7F7),
            borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(transactionModel.vendorTitle,
                      style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF232329),
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500)),
                  SizedBox(height: SizeConfig.screenHeight * 0.01),
                  Text(
                      DateFormat('E, d MMM | hh:mm a').format(
                          DateTime.parse(transactionModel.createdAt.toString())),
                      style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFF6F6F6F),
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500)),
                  SizedBox(height: SizeConfig.screenHeight * 0.01),
                  Text(transactionModel.type,
                      style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.black,
                          fontWeight: FontWeight.w500)),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text("Rs.${transactionModel.vendorAmount}",
                    style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF488CCA),
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600)),
                SizedBox(height: SizeConfig.screenHeight * 0.01),
                if (transactionModel.vendorStatus == "SUCCESS")
                  const Row(
                    children: [
                      Text("Successful ",
                          style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF333333),
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500)),
                      Icon(Icons.check_circle_rounded,
                          color: Color(0xFF10A203), size: 20)
                    ],
                  ),
                if (transactionModel.vendorStatus == "PENDING")
                  const Row(
                    children: [
                      Text("Pending ",
                          style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF333333),
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500)),
                      Image(
                          image: AssetImage("assets/icons/pending.png"),
                          width: 16,
                          height: 16)
                    ],
                  ),
                if (transactionModel.vendorStatus == "FAILED")
                  const Row(
                    children: [
                      Text("Failed ",
                          style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF333333),
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500)),
                      Icon(Icons.cancel_rounded, color: Colors.red, size: 20)
                    ],
                  ),
                if (transactionModel.vendorStatus == "REFUNDED")
                  const Row(
                    children: [
                      Text("Refunded ",
                          style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF333333),
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500)),
                      Icon(Icons.settings_backup_restore, color: Colors.blueAccent, size: 20)
                    ],
                  )
              ],
            )
          ],
        ),
      ),
    );
  }
}
