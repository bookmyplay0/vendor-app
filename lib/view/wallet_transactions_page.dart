import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../providers/wallet_transaction_provider.dart';
import '../utils/constants.dart';
import '../utils/shared_preferences.dart';
import '../widgets/transaction_card.dart';
import '../widgets/withdraw_bottom_sheet.dart';
import 'edit_bank_details_page.dart';
import 'dart:async';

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
  Timer? _debounce;

  Future<void> checkID() async {
    try {
      final id = await UserSimplePreference.getVendorId();
      if (mounted) {
        setState(() {
          vendorId = id;
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Failed to get vendor ID: '
                  '${e.toString()}')),
        );
      }
    }
  }

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    checkID();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Provider.of<WalletTransactionProvider>(context, listen: false).checkID();
    });
    fromId = Provider.of<WalletTransactionProvider>(context, listen: false)
        .lastTransactionId;
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      Provider.of<WalletTransactionProvider>(context, listen: false)
          .addToTxnList(vendorId.toString());
    }
  }

  final textController = TextEditingController();

  @override
  void dispose() {
    textController.dispose();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  Widget _buildBalanceCard(WalletTransactionProvider provider) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            primaryOrange,
            Color.lerp(primaryOrange, Colors.orange[800]!, 0.7)!,
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: primaryOrange.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.account_balance_wallet_rounded,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'Wallet Balance',
                style: textStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            '₹${provider.walletAmount.toStringAsFixed(2)}',
            style: textStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Available to spend',
            style: textStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          if (UserSimplePreference.checkStaffPermission("WITHDRAW_FUNDS"))
            Align(
              alignment: Alignment.bottomRight,
              child: _buildWithdrawButton(provider),
            ),
        ],
      ),
    );
  }

  Widget _buildWithdrawButton(WalletTransactionProvider provider) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: () {
          provider.checkID();
          if (provider.bankAccount) {
            showModalBottomSheet(
              isScrollControlled: true,
              context: context,
              backgroundColor: Colors.transparent,
              useRootNavigator: true,
              builder: (context) => WithdrawalBottomSheet(
                vendorId: vendorId.toString(),
              ),
            );
          } else {
            pushScreen(
              context,
              screen: const EditBankDetailsPage(),
              withNavBar: false,
            ).whenComplete(() => provider.checkID());
          }
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Text(
            'Withdraw',
            style: textStyle(
              color: primaryOrange,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar(WalletTransactionProvider provider) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: textController,
        onChanged: (value) {
          setState(() => searchText = value);
          if (_debounce?.isActive ?? false) _debounce!.cancel();
          _debounce = Timer(const Duration(milliseconds: 400), () {
            provider.getVendorTransactionSearch(
              vendorId.toString(),
              fromId,
              value,
            );
          });
        },
        decoration: InputDecoration(
          hintText: 'Search transactions...',
          hintStyle: textStyle(
            color: Colors.grey[400],
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
          prefixIcon: Icon(
            Icons.search_rounded,
            color: Colors.grey[400],
            size: 22,
          ),
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          suffixIcon: searchText.isNotEmpty
              ? IconButton(
                  icon: Icon(
                    Icons.close_rounded,
                    color: Colors.grey[400],
                    size: 22,
                  ),
                  onPressed: () {
                    textController.clear();
                    setState(() => searchText = '');
                    provider.getVendorTransactionSearch(
                      vendorId.toString(),
                      fromId,
                      '',
                    );
                  },
                )
              : null,
        ),
        style: textStyle(
          color: const Color(0xFF1F2937),
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: !UserSimplePreference.checkStaffPermission("WALLET_TRANSACTIONS")
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.lock_outline_rounded,
                      size: 48,
                      color: Colors.grey[400],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Access Restricted',
                      style: textStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: Text(
                        'You do not have permission to view wallet transactions',
                        textAlign: TextAlign.center,
                        style: textStyle(
                          fontSize: 14,
                          color: Colors.grey[500],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              )
            : Consumer<WalletTransactionProvider>(
                builder: (context, provider, _) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      Padding(
                        padding: const EdgeInsets.fromLTRB(24, 24, 20, 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Wallet',
                              style: textStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF111827),
                                letterSpacing: -0.5,
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.grey[100],
                                shape: BoxShape.circle,
                              ),
                              child: IconButton(
                                icon: const Icon(
                                  Icons.refresh_rounded,
                                  size: 22,
                                ),
                                color: Colors.grey[700],
                                onPressed: () async {
                                  HapticFeedback.lightImpact();
                                  await provider.checkID();
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      // Balance Card
                      _buildBalanceCard(provider),
                      // Search Bar
                      _buildSearchBar(provider),

                      // Transaction List Header
                      Padding(
                        padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Recent Transactions',
                              style: textStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF111827),
                              ),
                            ),
                            if (provider.transactionList.isNotEmpty)
                              Text(
                                '${provider.transactionList.length} ${provider.transactionList.length == 1 ? 'Transaction' : 'Transactions'}',
                                style: textStyle(
                                  fontSize: 13,
                                  color: Colors.grey[500],
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: provider.isLoading
                            ? Shimmer.fromColors(
                                baseColor: Colors.grey[300]!,
                                highlightColor: Colors.grey[100]!,
                                child: ListView.builder(
                                  itemCount: 5, // Show 5 shimmer items
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 8),
                                  itemBuilder: (context, index) => Container(
                                    margin: const EdgeInsets.only(bottom: 16),
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.05),
                                          blurRadius: 10,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              width: 100,
                                              height: 16,
                                              color: Colors.white,
                                            ),
                                            Container(
                                              width: 80,
                                              height: 16,
                                              color: Colors.white,
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 12),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              width: 120,
                                              height: 14,
                                              color: Colors.white,
                                            ),
                                            Container(
                                              width: 60,
                                              height: 14,
                                              color: Colors.white,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              )
                            : provider.transactionList.isEmpty
                                ? Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.receipt_long_rounded,
                                        size: 80,
                                        color: Colors.grey[300],
                                      ),
                                      const SizedBox(height: 16),
                                      Text(
                                        'No transactions yet',
                                        style: textStyle(
                                          color: Colors.grey[600],
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 40),
                                        child: Text(
                                          'Your transaction history will appear here',
                                          textAlign: TextAlign.center,
                                          style: textStyle(
                                            color: Colors.grey[500],
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                                : RefreshIndicator(
                                    onRefresh: () async {
                                      // Call checkID which will refresh both balance and transactions
                                      await provider.checkID();
                                    },
                                    color: primaryOrange,
                                    child: ListView.builder(
                                      controller: _scrollController,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 8,
                                      ),
                                      itemCount:
                                          provider.transactionList.length,
                                      itemBuilder: (context, index) {
                                        final transaction =
                                            provider.transactionList[index];
                                        return TransactionCard(
                                          transactionModel: transaction,
                                        );
                                      },
                                    ),
                                  ),
                      ),
                    ],
                  );
                },
              ),
      ),
    );
  }
}
