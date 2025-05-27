import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../providers/wallet_transaction_provider.dart';
import '../utils/constants.dart';
import '../utils/shared_preferences.dart';
import '../utils/size_config.dart';
import '../widgets/transaction_card.dart';
import '../widgets/withdraw_bottom_sheet.dart';
import 'edit_bank_details_page.dart';

class WalletTransactionsPage extends StatefulWidget {
  const WalletTransactionsPage({Key? key}) : super(key: key);

  @override
  State<WalletTransactionsPage> createState() => _WalletTransactionsPageState();
}

class _WalletTransactionsPageState extends State<WalletTransactionsPage> {
  int vendorId = -1;
  String fromId = "0";
  String searchText = "";
  bool isEnd = false;

  checkID() async {
     vendorId=await UserSimplePreference.getVendorId();
  }

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    checkID();
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Provider.of<WalletTransactionProvider>(context, listen: false).checkID();
    });

    fromId = Provider.of<WalletTransactionProvider>(context, listen: false)
        .lastTransactionId;

    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        Provider.of<WalletTransactionProvider>(context, listen: false)
            .addToTxnList(vendorId.toString());
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  final textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark));
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: UserSimplePreference.checkStaffPermission("WALLET_TRANSACTIONS")?Column(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 20),
              padding: const EdgeInsets.fromLTRB(20, 15, 20, 15),
              width: SizeConfig.screenWidth * 0.92,
              decoration: BoxDecoration(
                  color: const Color(0xffF7F7F7),
                  borderRadius: BorderRadius.circular(10)),
              child: Consumer<WalletTransactionProvider>(
                  builder: (context, valueProvider, child) {
                // if(valueProvider.isLoadingW)
                //   {
                //     return Center(child: CircularProgressIndicator(color: primaryOrange));
                //   }
                return Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Total wallet Balance',
                            style: TextStyle(
                                fontSize: 16,
                                color: Color(0xFF232329),
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w500)),
                        Text(valueProvider.walletAmount.toString(),
                            style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFF232329),
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w500))
                      ],
                    ),

                    if(UserSimplePreference.checkStaffPermission("WITHDRAW_FUNDS"))
                    ...[
                      SizedBox(height: SizeConfig.screenHeight * 0.03),
                      Center(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: const Color(0xffF15025),
                          minimumSize: Size(SizeConfig.screenWidth * 0.55,
                              SizeConfig.screenHeight * 0.06),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14.0),
                          ),
                        ),
                        onPressed: () {
                          valueProvider.checkID();

                          if (valueProvider.bankAccount) {
                            showModalBottomSheet(
                                isScrollControlled: true,
                                context: context,
                                backgroundColor: Colors.transparent,
                                useRootNavigator: true,
                                shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.only(
                                        topRight: Radius.circular(8),
                                        topLeft: Radius.circular(8))),
                                builder: (context) {
                                  return WithdrawalBottomSheet(
                                      vendorId: vendorId.toString());
                                });
                          } else {
                            pushScreen(context,
                                screen: const EditBankDetailsPage(),
                                withNavBar: false).whenComplete((){
                                valueProvider.checkID();
                            });
                          }
                        },
                        child: const Text("Withdraw",
                            style: TextStyle(
                                fontSize: 14.0,
                                color: Color(0xFfFFFFFF),
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600)),
                      ),
                    ),
                    ]
                  ],
                );
              }),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 20, 15, 0),
              child: Container(
                height: 50,
                width: SizeConfig.screenWidth * 0.95,
                padding: const EdgeInsets.fromLTRB(20.0, 0.0, 20.0, 0.0),
                decoration: BoxDecoration(
                  color: const Color(0xffF7F7F7),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Expanded(
                      child: TextField(
                        controller: textController,
                        onChanged: (value) {
                          setState(() {
                            searchText = value;
                          });
                          searchText = value;
                        },
                        decoration: InputDecoration(
                          hintText: "Search by transaction title",
                          hintStyle: TextStyle(
                            fontFamily: 'Poppins',
                            color: Colors.grey.withOpacity(0.7),
                            fontSize: 14.0,
                          ),
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    GestureDetector(
                      onTap: () {
                        Provider.of<WalletTransactionProvider>(context,
                                listen: false)
                            .getVendorTransactionSearch(
                                vendorId.toString(), fromId, searchText);
                      },
                      child: const Icon(
                        Icons.search,
                        color: Color(0xFFC0C0CF),
                        size: 25,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(15, 20, 15, 0),
                child: Consumer<WalletTransactionProvider>(
                    builder: (context, value, child) {
                  if (value.isLoading) {
                    return const Center(
                        child: CircularProgressIndicator(color: primaryOrange));
                  }

                  if (value.transactionList.isEmpty) {
                    return const Center(
                        child: Text("No transactions",
                            style: TextStyle(color: Colors.grey)));
                  }
                  return RefreshIndicator(
                    color: primaryOrange,
                    onRefresh: ()async{
                      await Provider.of<WalletTransactionProvider>(context, listen: false).checkID();
                    },
                    child: ListView.builder(
                        controller: _scrollController,
                        itemCount: value.transactionList.length,
                        itemBuilder: (BuildContext context, int index) {
                          return TransactionCard(
                              transactionModel: value.transactionList[index]);
                        }),
                  );
                }),
              ),
            )
          ],
        ):Expanded(child: Center(child: Text("No access to transactions",style: TextStyle(fontSize: 16),),)),
      ),
    );
  }
}
