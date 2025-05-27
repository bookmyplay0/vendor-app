import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../providers/wallet_transaction_provider.dart';
import '../utils/constants.dart';
import '../utils/size_config.dart';

class TransactionDetailsPage extends StatefulWidget {
  final String transID;
  const TransactionDetailsPage({required this.transID, Key? key})
      : super(key: key);

  @override
  State<TransactionDetailsPage> createState() => _TransactionDetailsPageState();
}

class _TransactionDetailsPageState extends State<TransactionDetailsPage> {
  String fromId = "0";
  String searchText = "";

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Provider.of<WalletTransactionProvider>(context, listen: false)
          .getTransactionsDetails(widget.transID);
    });
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark));

    String control = "";

    return Scaffold(
        backgroundColor: Colors.white,
        // appBar: AppBar(
        //   backgroundColor: Colors.white,
        //   leading: IconButton(
        //     icon: const Icon(Icons.arrow_back),
        //     onPressed: () {
        //       Navigator.pop(context);
        //     },
        //   ),
        //   title: Align(
        //     alignment: Alignment.centerLeft,
        //     child: Text('Transaction Details',
        //         style: TextStyle(
        //             fontSize: 18,
        //             color: Color(0xFF232329),
        //             fontFamily: 'Poppins',
        //             fontWeight: FontWeight.w700)),
        //   ),
        // ),
        body: SafeArea(child: Provider.of<WalletTransactionProvider>(context,listen: true).isLoadingW?Expanded(child: Center(child: CircularProgressIndicator(color: primaryOrange),)):SingleChildScrollView(
          child: Consumer<WalletTransactionProvider>(
              builder: (context, valueProvider, child) {
            // if (valueProvider.isLoadingW) {
            //   return Align(
            //     alignment: Alignment.center,
            //       child: CircularProgressIndicator(color: primaryOrange));
            // }

            control = valueProvider.transactionData?.type ?? "";

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 2, 10, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          IconButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              icon: const Icon(Icons.arrow_back_rounded,
                                  color: Color(0xFF232329))),
                          const Text('Transaction Details',
                              style: TextStyle(
                                  fontSize: 18,
                                  color: Color(0xFF232329),
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w700)),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  width: SizeConfig.screenWidth * 0.9,
                  decoration: BoxDecoration(
                      color: const Color(0xffF7F7F7),
                      borderRadius: BorderRadius.circular(12)),
                  margin: const EdgeInsets.only(bottom: 15),
                  padding: const EdgeInsets.all(15),
                  child: Row(
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(valueProvider.transactionData?.vendorTitle ?? "",
                                style: const TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF232329),
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w500)),
                            Text(
                                DateFormat('E, d MMM | hh:mm a').format(
                                    DateTime.parse(valueProvider
                                            .transactionData?.createdAt
                                            .toString() ??
                                        DateTime.now().toString())),
                                style: const TextStyle(
                                    fontSize: 11,
                                    color: Color(0xFF6F6F6F),
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w500)),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                              "Rs ${valueProvider.transactionData?.vendorAmount
                                  .toString()}",
                              style: const TextStyle(
                                  fontSize: 14,
                                  color: primaryOrange,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w600)),
                          SizedBox(height: SizeConfig.screenHeight * 0.01),
                          // if (valueProvider.transactionData?.vendorStatus ==
                          //     "Successful")
                          //   const Row(
                          //     children: [
                          //       Icon(Icons.check_circle_rounded,
                          //           color: Color(0xFF10A203), size: 20),
                          //       Text(" Successful",
                          //           style: TextStyle(
                          //               fontSize: 12,
                          //               color: Color(0xFF333333),
                          //               fontFamily: 'Poppins',
                          //               fontWeight: FontWeight.w500)),
                          //     ],
                          //   ),
                          // if (valueProvider.transactionData?.vendorStatus ==
                          //     "Pending")
                          //   Row(
                          //     children: [
                          //       const Image(
                          //           image:
                          //               AssetImage("assets/icons/pending.png"),
                          //           width: 16,
                          //           height: 16),
                          //       const Text(" Pending",
                          //           style: TextStyle(
                          //               fontSize: 12,
                          //               color: Color(0xFF333333),
                          //               fontFamily: 'Poppins',
                          //               fontWeight: FontWeight.w600)),
                          //     ],
                          //   ),
                          // SizedBox(
                          //     height: SizeConfig.screenHeight * 0.01),
                          if (valueProvider.transactionData?.vendorStatus ==
                              "Successful")
                            const Row(
                              children: [
                                Icon(Icons.check_circle_rounded,
                                    color: Color(0xFF10A203), size: 20),
                                Text(" Successful",
                                    style: TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFF333333),
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.w500)),
                              ],
                            ),
                          if (valueProvider.transactionData?.vendorStatus ==
                              "Pending")
                            const Row(
                              children: [
                                Image(
                                    image:
                                        AssetImage("assets/icons/pending.png"),
                                    width: 16,
                                    height: 16),
                                Text(" Pending",
                                    style: TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFF333333),
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.w500)),
                              ],
                            ),
                          if (valueProvider.transactionData?.vendorStatus ==
                              "Failed")
                            const Row(
                              children: [
                                Icon(Icons.cancel_rounded,
                                    color: Colors.red, size: 20),
                                Text(" Failed",
                                    style: TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFF333333),
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.w500)),
                              ],
                            )
                        ],
                      )
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(bottom: 15),
                  width: SizeConfig.screenWidth * 0.90,
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.credit_card, color: primaryOrange),
                            Text('  Payment Methods',
                                style: TextStyle(
                                    fontSize: 13,
                                    color: Color(0xFF232329),
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w500)),
                          ],
                        ),
                        Text(valueProvider.transactionData?.txnMode ?? "",
                            style: const TextStyle(
                                fontSize: 12,
                                color: Color(0xFF232329),
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(bottom: 15),
                  width: SizeConfig.screenWidth * 0.90,
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Transaction Id",
                            style: TextStyle(
                                fontSize: 12,
                                color: Colors.black,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w700)),
                        SizedBox(height: SizeConfig.screenHeight * 0.005),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(valueProvider.transactionData?.txnId ?? "",
                                style: const TextStyle(
                                    fontSize: 13,
                                    color: Color(0xFF232329),
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w400)),
                            GestureDetector(
                                onTap: () => _copyToClipboard(
                                    valueProvider.transactionData?.txnId ?? ""),
                                child: const Text('COPY',
                                    style: TextStyle(
                                        fontSize: 11,
                                        color: primaryOrange,
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.w600))),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                Container(
                  margin: const EdgeInsets.only(bottom: 15),
                  width: SizeConfig.screenWidth * 0.90,
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Row(
                          children: [
                            Text('  Payment Status',
                                style: TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF232329),
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w500)),
                          ],
                        ),
                        if(valueProvider.transactionData!.vendorStatus=="SUCCESS")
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
                        if (valueProvider.transactionData!.vendorStatus == "PENDING")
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
                        if (valueProvider.transactionData!.vendorStatus == "FAILED")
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
                        if (valueProvider.transactionData!.vendorStatus == "REFUNDED")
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
                    ),
                  ),
                ),
                //STATE 1.........................................................................................................
                // if (control == "BOOKING")
                //   Column(
                //     children: [
                //       const Padding(
                //         padding: EdgeInsets.fromLTRB(20, 10, 0, 0),
                //         child: Align(
                //             alignment: Alignment.centerLeft,
                //             child: Text('Booking Transactions',
                //                 style: TextStyle(
                //                     fontSize: 16,
                //                     color: Color(0xFF232329),
                //                     fontFamily: 'Poppins',
                //                     fontWeight: FontWeight.w600))),
                //       ),
                //       Container(
                //         margin: const EdgeInsets.symmetric(vertical: 10),
                //         width: SizeConfig.screenWidth * 0.90,
                //         decoration: BoxDecoration(
                //             color: bgColor,
                //             borderRadius: BorderRadius.circular(12),
                //             boxShadow: [
                //               BoxShadow(
                //                   offset: const Offset(0, 4),
                //                   blurRadius: 1,
                //                   spreadRadius: 0,
                //                   color: const Color(0xff0000000)
                //                       .withOpacity(0.05))
                //             ]),
                //         child: Padding(
                //           padding: const EdgeInsets.all(15),
                //           child: Row(
                //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //             crossAxisAlignment: CrossAxisAlignment.start,
                //             children: [
                //               Row(
                //                 children: [
                //                   CircleAvatar(
                //                     radius: SizeConfig.screenHeight * 0.035,
                //                     backgroundImage: const NetworkImage(
                //                         'https://images.unsplash.com/photo-1534308143481-c55f00be8bd7?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1330&q=80'),
                //                   ),
                //                   SizedBox(
                //                       width: SizeConfig.screenWidth * 0.05),
                //                   Column(
                //                     crossAxisAlignment:
                //                         CrossAxisAlignment.start,
                //                     children: [
                //                       const Text('Sunil Chetri',
                //                           style: TextStyle(
                //                               letterSpacing: 1,
                //                               fontSize: 16,
                //                               color: Color(0xFF232329),
                //                               fontFamily: 'Poppins',
                //                               fontWeight: FontWeight.w600)),
                //                       SizedBox(
                //                           height:
                //                               SizeConfig.screenHeight * 0.005),
                //                       Row(
                //                         children: [
                //                           Icon(Icons.call,
                //                               color: Color(0xFF383737),
                //                               size: 16),
                //                           Text(valueProvider.transactionData?.mobile ?? "",
                //                               style: TextStyle(
                //                                   fontSize: 12,
                //                                   color: Color(0xFF757576),
                //                                   fontFamily: 'Poppins',
                //                                   fontWeight: FontWeight.w500)),
                //                         ],
                //                       ),
                //                     ],
                //                   ),
                //                 ],
                //               ),
                //             ],
                //           ),
                //         ),
                //       ),
                //       Container(
                //         margin: const EdgeInsets.only(top: 10),
                //         width: SizeConfig.screenWidth * 0.90,
                //         decoration: BoxDecoration(
                //             color: bgColor,
                //             borderRadius: BorderRadius.circular(12),
                //             boxShadow: [
                //               BoxShadow(
                //                   offset: const Offset(0, 4),
                //                   blurRadius: 5,
                //                   spreadRadius: 0,
                //                   color:
                //                       const Color(0xFF323247).withOpacity(0.08))
                //             ]),
                //         child: Padding(
                //           padding: const EdgeInsets.symmetric(
                //               horizontal: 15, vertical: 10),
                //           child: Column(
                //             crossAxisAlignment: CrossAxisAlignment.start,
                //             children: [
                //                Text('Booking ID: ${valueProvider.transactionData!.booking!.bookingId}',
                //                   style: TextStyle(
                //                       fontSize: 12,
                //                       color: Colors.black,
                //                       fontFamily: 'Poppins',
                //                       fontWeight: FontWeight.w500)),
                //               SizedBox(height: SizeConfig.screenHeight * 0.01),
                //               Row(
                //                 mainAxisAlignment:
                //                     MainAxisAlignment.spaceBetween,
                //                 crossAxisAlignment: CrossAxisAlignment.start,
                //                 children: [
                //                   Container(
                //                       height: SizeConfig.screenHeight * 0.12,
                //                       width: SizeConfig.screenWidth * 0.35,
                //                       decoration: BoxDecoration(
                //                           borderRadius:
                //                               BorderRadius.circular(12),
                //                           image: const DecorationImage(
                //                               image: NetworkImage(
                //                                   "https://s3-alpha-sig.figma.com/img/dd3a/2447/84f1c195e79f402152f684c677d85ee0?Expires=1687737600&Signature=l9uQ0WB4uBNTIel29fvBdS07LNmHt87qFT4PE-xt72L67d2WA7Gcrp-dvTSho1F1FNHTrsCD4EH3CDQY1iHwbIaw-bKGQye4FtcbVKf-DCuiG~QfhnKuoK3k0HNjOxNSj~7UWxwzz18TUMcLDQdpLKhsiGnDEfhrg0FQf8mfhWtgDeG1U~pgcUJBciwoMhNGJ~qcTLSvDFLpBt5F8XdvqpBcbVd4DqntzNk-IxPeUWq32Zm12TUoiiIEBNO1tdrqDmsX-PA-2a8YwwvCUcv08gZDR36tbsJDtVPj~Z6SvEg8DSFHP8CY8X2YWVX-UBO5V01gtiENOTM4gtu6WDrtow__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4"),
                //                               fit: BoxFit.cover))),
                //                   SizedBox(
                //                     width: SizeConfig.screenWidth * 0.4,
                //                     child: Column(
                //                       mainAxisAlignment:
                //                           MainAxisAlignment.spaceBetween,
                //                       crossAxisAlignment:
                //                           CrossAxisAlignment.start,
                //                       children: [
                //                         Column(
                //                           crossAxisAlignment:
                //                               CrossAxisAlignment.start,
                //                           children: [
                //                             const Text('Sports Discovery',
                //                                 overflow: TextOverflow.ellipsis,
                //                                 style: TextStyle(
                //                                     fontSize: 16,
                //                                     color: Color(0xFF232329),
                //                                     fontFamily: 'Poppins',
                //                                     fontWeight:
                //                                         FontWeight.w600)),
                //                             SizedBox(
                //                                 height:
                //                                     SizeConfig.screenHeight *
                //                                         0.005),
                //                             const Text(
                //                                 'Vaishali Nagar, Hyderabad',
                //                                 overflow: TextOverflow.ellipsis,
                //                                 style: TextStyle(
                //                                     fontSize: 12,
                //                                     color: Color(0xFF606063),
                //                                     fontFamily: 'Poppins',
                //                                     fontWeight:
                //                                         FontWeight.w400)),
                //                             SizedBox(
                //                                 height:
                //                                     SizeConfig.screenHeight *
                //                                         0.005),
                //                             const Text('Tue, 23 May | 07:34 PM',
                //                                 overflow: TextOverflow.ellipsis,
                //                                 style: TextStyle(
                //                                     fontSize: 10,
                //                                     color: Color(0xFF6F6F6F),
                //                                     fontFamily: 'Poppins',
                //                                     fontWeight:
                //                                         FontWeight.w500)),
                //                             SizedBox(
                //                                 height:
                //                                     SizeConfig.screenHeight *
                //                                         0.005),
                //                             const Text('Rs.499 per hour',
                //                                 overflow: TextOverflow.ellipsis,
                //                                 style: TextStyle(
                //                                     fontSize: 14,
                //                                     color: primaryOrange,
                //                                     fontFamily: 'Poppins',
                //                                     fontWeight:
                //                                         FontWeight.w600)),
                //                           ],
                //                         ),
                //                       ],
                //                     ),
                //                   ),
                //                 ],
                //               ),
                //             ],
                //           ),
                //         ),
                //       ),
                //     ],
                //   ),
                //
                // //STATE 2.........................................................................................................
                // if (control == "Event")
                //   Column(
                //     children: [
                //       const Padding(
                //         padding: EdgeInsets.fromLTRB(20, 10, 0, 0),
                //         child: Align(
                //             alignment: Alignment.centerLeft,
                //             child: Text('Event Transactions',
                //                 style: TextStyle(
                //                     fontSize: 16,
                //                     color: Color(0xFF232329),
                //                     fontFamily: 'Poppins',
                //                     fontWeight: FontWeight.w600))),
                //       ),
                //       Container(
                //         margin: const EdgeInsets.symmetric(vertical: 10),
                //         width: SizeConfig.screenWidth * 0.90,
                //         decoration: BoxDecoration(
                //             color: bgColor,
                //             borderRadius: BorderRadius.circular(12),
                //             boxShadow: [
                //               BoxShadow(
                //                   offset: const Offset(0, 4),
                //                   blurRadius: 1,
                //                   spreadRadius: 0,
                //                   color: const Color(0xff0000000)
                //                       .withOpacity(0.05))
                //             ]),
                //         child: Padding(
                //           padding: const EdgeInsets.all(15),
                //           child: Row(
                //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //             crossAxisAlignment: CrossAxisAlignment.start,
                //             children: [
                //               Row(
                //                 children: [
                //                   CircleAvatar(
                //                     radius: SizeConfig.screenHeight * 0.035,
                //                     backgroundImage: const NetworkImage(
                //                         'https://images.unsplash.com/photo-1534308143481-c55f00be8bd7?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1330&q=80'),
                //                   ),
                //                   SizedBox(
                //                       width: SizeConfig.screenWidth * 0.05),
                //                   Column(
                //                     crossAxisAlignment:
                //                         CrossAxisAlignment.start,
                //                     children: [
                //                       const Text('Shivaraj Chetri',
                //                           style: TextStyle(
                //                               letterSpacing: 1,
                //                               fontSize: 16,
                //                               color: Color(0xFF232329),
                //                               fontFamily: 'Poppins',
                //                               fontWeight: FontWeight.w600)),
                //                       SizedBox(
                //                           height:
                //                               SizeConfig.screenHeight * 0.005),
                //                       const Row(
                //                         children: [
                //                           Icon(Icons.call,
                //                               color: Color(0xFF757576),
                //                               size: 16),
                //                           Text('  +91 385 821 0056',
                //                               style: TextStyle(
                //                                   fontSize: 12,
                //                                   color: Color(0xFF757576),
                //                                   fontFamily: 'Poppins',
                //                                   fontWeight: FontWeight.w500)),
                //                         ],
                //                       ),
                //                     ],
                //                   ),
                //                 ],
                //               ),
                //             ],
                //           ),
                //         ),
                //       ),
                //       Container(
                //         margin: const EdgeInsets.only(top: 10),
                //         width: SizeConfig.screenWidth * 0.90,
                //         decoration: BoxDecoration(
                //             color: bgColor,
                //             borderRadius: BorderRadius.circular(12),
                //             boxShadow: [
                //               BoxShadow(
                //                   offset: const Offset(0, 4),
                //                   blurRadius: 5,
                //                   spreadRadius: 0,
                //                   color:
                //                       const Color(0xFF323247).withOpacity(0.08))
                //             ]),
                //         child: Padding(
                //           padding: const EdgeInsets.symmetric(
                //               horizontal: 15, vertical: 10),
                //           child: Row(
                //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //             crossAxisAlignment: CrossAxisAlignment.start,
                //             children: [
                //               Container(
                //                   height: SizeConfig.screenHeight * 0.12,
                //                   width: SizeConfig.screenWidth * 0.35,
                //                   decoration: BoxDecoration(
                //                       borderRadius: BorderRadius.circular(12),
                //                       image: const DecorationImage(
                //                           image: NetworkImage(
                //                               "https://s3-alpha-sig.figma.com/img/dd3a/2447/84f1c195e79f402152f684c677d85ee0?Expires=1687737600&Signature=l9uQ0WB4uBNTIel29fvBdS07LNmHt87qFT4PE-xt72L67d2WA7Gcrp-dvTSho1F1FNHTrsCD4EH3CDQY1iHwbIaw-bKGQye4FtcbVKf-DCuiG~QfhnKuoK3k0HNjOxNSj~7UWxwzz18TUMcLDQdpLKhsiGnDEfhrg0FQf8mfhWtgDeG1U~pgcUJBciwoMhNGJ~qcTLSvDFLpBt5F8XdvqpBcbVd4DqntzNk-IxPeUWq32Zm12TUoiiIEBNO1tdrqDmsX-PA-2a8YwwvCUcv08gZDR36tbsJDtVPj~Z6SvEg8DSFHP8CY8X2YWVX-UBO5V01gtiENOTM4gtu6WDrtow__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4"),
                //                           fit: BoxFit.cover))),
                //               SizedBox(
                //                 width: SizeConfig.screenWidth * 0.4,
                //                 child: Column(
                //                   mainAxisAlignment:
                //                       MainAxisAlignment.spaceBetween,
                //                   crossAxisAlignment: CrossAxisAlignment.start,
                //                   children: [
                //                     Column(
                //                       crossAxisAlignment:
                //                           CrossAxisAlignment.start,
                //                       children: [
                //                         const Text('Futsal Fever Cup',
                //                             overflow: TextOverflow.ellipsis,
                //                             style: TextStyle(
                //                                 fontSize: 16,
                //                                 color: Color(0xFF232329),
                //                                 fontFamily: 'Poppins',
                //                                 fontWeight: FontWeight.w600)),
                //                         SizedBox(
                //                             height: SizeConfig.screenHeight *
                //                                 0.001),
                //                         const Text('Champions6 Box Cricket',
                //                             overflow: TextOverflow.ellipsis,
                //                             style: TextStyle(
                //                                 fontSize: 12,
                //                                 color: Color(0xFF374957),
                //                                 fontFamily: 'Poppins',
                //                                 fontWeight: FontWeight.w600)),
                //                         SizedBox(
                //                             height: SizeConfig.screenHeight *
                //                                 0.001),
                //                         const Text('Hyderabad, Telangana',
                //                             overflow: TextOverflow.ellipsis,
                //                             style: TextStyle(
                //                                 fontSize: 10,
                //                                 color: Color(0xFF606063),
                //                                 fontFamily: 'Poppins',
                //                                 fontWeight: FontWeight.w400)),
                //                         SizedBox(
                //                             height:
                //                                 SizeConfig.screenHeight * 0.03),
                //                         const Text(
                //                             'On 20-Jun, Starts at 11:00 AM',
                //                             overflow: TextOverflow.ellipsis,
                //                             style: TextStyle(
                //                                 fontSize: 10,
                //                                 color: Color(0xFF6F6F6F),
                //                                 fontFamily: 'Poppins',
                //                                 fontWeight: FontWeight.w600)),
                //                       ],
                //                     ),
                //                   ],
                //                 ),
                //               ),
                //             ],
                //           ),
                //         ),
                //       ),
                //     ],
                //   ),
                //
                // //STATE 3.........................................................................................................
                // if (control == "WITHDRAWAL")
                //   Column(
                //     children: [
                //       const Padding(
                //         padding: EdgeInsets.fromLTRB(20, 10, 0, 0),
                //         child: Align(
                //             alignment: Alignment.centerLeft,
                //             child: Text('Withdrawal Transactions',
                //                 style: TextStyle(
                //                     fontSize: 16,
                //                     color: Color(0xFF232329),
                //                     fontFamily: 'Poppins',
                //                     fontWeight: FontWeight.w600))),
                //       ),
                //       Container(
                //         margin: const EdgeInsets.symmetric(vertical: 10),
                //         width: SizeConfig.screenWidth * 0.90,
                //         decoration: BoxDecoration(
                //             color: bgColor,
                //             borderRadius: BorderRadius.circular(12),
                //             boxShadow: [
                //               BoxShadow(
                //                   offset: const Offset(0, 4),
                //                   blurRadius: 1,
                //                   spreadRadius: 0,
                //                   color: const Color(0xff0000000)
                //                       .withOpacity(0.05))
                //             ]),
                //         child: Padding(
                //           padding: const EdgeInsets.all(15),
                //           child: Row(
                //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //             crossAxisAlignment: CrossAxisAlignment.start,
                //             children: [
                //               Row(
                //                 children: [
                //                   CircleAvatar(
                //                     radius: SizeConfig.screenHeight * 0.035,
                //                     backgroundImage: const NetworkImage(
                //                         'https://images.unsplash.com/photo-1534308143481-c55f00be8bd7?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1330&q=80'),
                //                   ),
                //                   SizedBox(
                //                       width: SizeConfig.screenWidth * 0.05),
                //                   Column(
                //                     crossAxisAlignment:
                //                         CrossAxisAlignment.start,
                //                     children: [
                //                       Text(
                //                           "${valueProvider.transactionData?.withdrawal!.accountName}",
                //                           style: const TextStyle(
                //                               fontSize: 16,
                //                               color: Color(0xFF232329),
                //                               fontFamily: 'Poppins',
                //                               fontWeight: FontWeight.w600)),
                //                       SizedBox(
                //                           height:
                //                               SizeConfig.screenHeight * 0.005),
                //                       Row(
                //                         children: [
                //                           const Icon(Icons.call,
                //                               color: Color(0xFF757576),
                //                               size: 16),
                //                           Text(
                //                               " ${valueProvider.transactionData?.mobile}",
                //                               style: const TextStyle(
                //                                   fontSize: 12,
                //                                   color: Color(0xFF757576),
                //                                   fontFamily: 'Poppins',
                //                                   fontWeight: FontWeight.w500)),
                //                         ],
                //                       ),
                //                     ],
                //                   ),
                //                 ],
                //               ),
                //             ],
                //           ),
                //         ),
                //       ),
                //       const Padding(
                //         padding: EdgeInsets.fromLTRB(20, 10, 0, 0),
                //         child: Align(
                //             alignment: Alignment.centerLeft,
                //             child: Text('Payment Details',
                //                 style: TextStyle(
                //                     fontSize: 14,
                //                     color: Color(0xFF232329),
                //                     fontFamily: 'Poppins',
                //                     fontWeight: FontWeight.w600))),
                //       ),
                //       Container(
                //         margin: const EdgeInsets.only(top: 10),
                //         width: SizeConfig.screenWidth * 0.90,
                //         decoration: BoxDecoration(
                //             color: bgColor,
                //             borderRadius: BorderRadius.circular(12),
                //             boxShadow: [
                //               BoxShadow(
                //                   offset: const Offset(0, 4),
                //                   blurRadius: 5,
                //                   spreadRadius: 0,
                //                   color:
                //                       const Color(0xFF323247).withOpacity(0.08))
                //             ]),
                //         child: Padding(
                //             padding: const EdgeInsets.symmetric(
                //                 horizontal: 15, vertical: 10),
                //             child: Column(
                //               crossAxisAlignment: CrossAxisAlignment.start,
                //               children: [
                //                 Text('Bank Details',
                //                     style: TextStyle(
                //                         fontSize: 14,
                //                         color: const Color(0xFF1F1F1F)
                //                             .withOpacity(0.87),
                //                         fontFamily: 'Poppins',
                //                         fontWeight: FontWeight.w600)),
                //                 SizedBox(
                //                     height: SizeConfig.screenHeight * 0.008),
                //                 Row(
                //                   children: [
                //                     SizedBox(
                //                       width: SizeConfig.screenWidth * 0.35,
                //                       child: Text('Account Number',
                //                           style: TextStyle(
                //                               fontSize: 12,
                //                               color: const Color(0xFF1F1F1F)
                //                                   .withOpacity(0.87),
                //                               fontFamily: 'Poppins',
                //                               fontWeight: FontWeight.w500)),
                //                     ),
                //                     Text(
                //                         ':    ${valueProvider.transactionData?.withdrawal!.accountNumber}',
                //                         style: TextStyle(
                //                             fontSize: 12,
                //                             color: const Color(0xFF1F1F1F)
                //                                 .withOpacity(0.87),
                //                             fontFamily: 'Poppins',
                //                             fontWeight: FontWeight.w500)),
                //                   ],
                //                 ),
                //                 Row(
                //                   children: [
                //                     SizedBox(
                //                       width: SizeConfig.screenWidth * 0.35,
                //                       child: Text('Account Name',
                //                           style: TextStyle(
                //                               fontSize: 12,
                //                               color: const Color(0xFF1F1F1F)
                //                                   .withOpacity(0.87),
                //                               fontFamily: 'Poppins',
                //                               fontWeight: FontWeight.w500)),
                //                     ),
                //                     Text(
                //                         ':     ${valueProvider.transactionData?.withdrawal!.accountName}',
                //                         style: TextStyle(
                //                             fontSize: 12,
                //                             color: const Color(0xFF1F1F1F)
                //                                 .withOpacity(0.87),
                //                             fontFamily: 'Poppins',
                //                             fontWeight: FontWeight.w500)),
                //                   ],
                //                 ),
                //                 Row(
                //                   children: [
                //                     SizedBox(
                //                       width: SizeConfig.screenWidth * 0.35,
                //                       child: Text('IFSC Code',
                //                           style: TextStyle(
                //                               fontSize: 12,
                //                               color: const Color(0xFF1F1F1F)
                //                                   .withOpacity(0.87),
                //                               fontFamily: 'Poppins',
                //                               fontWeight: FontWeight.w500)),
                //                     ),
                //                     Text(
                //                         ':     ${valueProvider.transactionData?.withdrawal!.ifscCode}',
                //                         style: TextStyle(
                //                             fontSize: 12,
                //                             color: const Color(0xFF1F1F1F)
                //                                 .withOpacity(0.87),
                //                             fontFamily: 'Poppins',
                //                             fontWeight: FontWeight.w500)),
                //                   ],
                //                 )
                //               ],
                //             )),
                //       ),
                //       SizedBox(height: SizeConfig.screenHeight * 0.02),
                //     ],
                //   ),
              ],
            );
          }),
        )));
  }

  void _copyToClipboard(String text) {
    Clipboard.setData(ClipboardData(text: text));
  }
}
