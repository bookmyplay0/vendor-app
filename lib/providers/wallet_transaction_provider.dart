import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/wallet_balance_model.dart';
import '../utils/constants.dart';
import '../utils/shared_preferences.dart';

class WalletTransactionProvider extends ChangeNotifier {
  Future<void> checkID() async {
    isLoading = true;
    notifyListeners();
    int? vendorId = await UserSimplePreference.getVendorId();
    await getWalletBalance();
    // Reset pagination and clear existing transactions
    lastTransactionId = "0";
    transactionList.clear();
    await getVendorTransaction(vendorId.toString(), "0");
    notifyListeners();
  }

  // Clear transaction list and reset pagination
  void clearTransactionList() {
    transactionList.clear();
    lastTransactionId = "0";
    isEnd = false;
    notifyListeners();
  }

  TransactionDatum? transactionDatum;

  Future<TransactionDatum> checkWithdrawalStatus(String txnId) async {
    isLoading = true;
    notifyListeners();
    try {
      var url = Uri.parse(_urlWithdrawalStatus);
      int? staffId = await UserSimplePreference.getSelectedStaffId();
      int? vendorId = await UserSimplePreference.getVendorId();

      var queryParams = {
        "vendor_id": vendorId.toString(),
        "staff_id": staffId.toString(),
        "txn_id": txnId
      };
      var response = await http.post(url, body: queryParams);
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        if (jsonResponse['code'] == "SC_01") {
          transactionDatum = TransactionDatum.fromJson(jsonResponse['data']);
          isLoading = false;
          notifyListeners();
          return transactionDatum!;
        } else {
          isLoading = false;
          notifyListeners();
          throw Exception(vendorTransactionModel!.message);
        }
      } else {
        isLoading = false;
        notifyListeners();
        throw Exception("Something went wrong");
      }
    } catch (e) {
      isLoading = false;
      notifyListeners();
      throw e;
    }
  }

  //GET WALLET BALANCE
  final _urlWalletBalance = "${baseUrl}get_vendor_wallet_balance";
  WalletBalanceModel? walletBalanceModel;
  String walletBalanceCode = "";
  double walletAmount = 0.0;
  bool bankAccount = false;
  bool isEnd = false;
  Future<void> getWalletBalance() async {
    try {
      var url = Uri.parse(_urlWalletBalance);
      int? staffId = await UserSimplePreference.getSelectedStaffId();
      int? vendorId = await UserSimplePreference.getVendorId();

      var queryParams = {
        "vendor_id": vendorId.toString(),
        "staff_id": staffId.toString()
      };
      var response = await http.post(url, body: queryParams);
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        walletBalanceModel = WalletBalanceModel.fromJson(jsonResponse);
        walletBalanceCode = walletBalanceModel?.code ?? "";
      } else {
        showToast("Something went wrong !");
      }

      if (walletBalanceCode == "FC_01") {
        showToast(walletBalanceModel?.message ?? "  Validation Error  ");
      } else if (walletBalanceCode == "FC_02") {
        showToast(walletBalanceModel?.message ?? "  Vendor doesn't exits  ");
      } else if (walletBalanceCode == "SC_01") {
        walletAmount = walletBalanceModel!.data.walletBalance;
        bankAccount = walletBalanceModel!.data.isBankAvailable;
      }
    } catch (e) {
      showToast("Something went wrong !");
    }

    notifyListeners();
  }

  //VENDOR TRANSACTION LIST
  bool isLoading = false;
  List<TransactionDatum> transactionList = [];
  final _urlVendorTransaction = "${baseUrl}get_vendor_transactions";
  final _urlWithdrawalStatus = "${baseUrl}get_vendor_withdrawal_status";
  VendorTransactionModel? vendorTransactionModel;
  String transactionCode = "";
  String lastTransactionId = "0";
  Future<void> getVendorTransaction(String vendorId, String fromId) async {
    // Only show loading indicator if it's the first page
    if (fromId == "0") {
      isLoading = true;
      isEnd = false;
      transactionList = [];
      notifyListeners();
    }

    try {
      var url = Uri.parse(_urlVendorTransaction);
      int? staffId = await UserSimplePreference.getSelectedStaffId();
      int? vendorId = await UserSimplePreference.getVendorId();

      var queryParams = {
        "vendor_id": vendorId.toString(),
        "staff_id": staffId.toString(),
        "from_id": fromId
      };
      var response = await http.post(url, body: queryParams);
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        vendorTransactionModel = VendorTransactionModel.fromJson(jsonResponse);
        transactionCode = vendorTransactionModel?.code ?? "";
      }

      if (transactionCode == "FC_01") {
        showToast(vendorTransactionModel?.message ?? "  Validation Error  ");
      } else if (transactionCode == "SC_01") {
        if (vendorTransactionModel?.data != []) {
          transactionList = vendorTransactionModel?.data ?? [];
          if (transactionList.isNotEmpty) {
            lastTransactionId =
                transactionList[transactionList.length - 1].userId.toString();
          }
        }
      }
    } catch (e) {
      showToast("Something went wrong !");
    }
    isLoading = false;
    notifyListeners();
  }

  Future<void> addToTxnList(String vendorId) async {
    if (!isEnd) {
      try {
        var url = Uri.parse(_urlVendorTransaction);
        int? staffId = await UserSimplePreference.getSelectedStaffId();
        int? vendorId = await UserSimplePreference.getVendorId();

        var queryParams = {
          "vendor_id": vendorId.toString(),
          "staff_id": staffId.toString(),
          "from_id": lastTransactionId
        };
        var response = await http.post(url, body: queryParams);
        if (response.statusCode == 200) {
          var jsonResponse = jsonDecode(response.body);
          vendorTransactionModel =
              VendorTransactionModel.fromJson(jsonResponse);
          transactionCode = vendorTransactionModel?.code ?? "";
        }
        if (transactionCode == "FC_01") {
          showToast(vendorTransactionModel?.message ?? "  Validation Error  ");
        } else if (transactionCode == "SC_01") {
          transactionList.addAll(vendorTransactionModel?.data ?? []);
          if (vendorTransactionModel!.data.length < 20) {
            isEnd = true;
          }
          if (transactionList.isNotEmpty) {
            lastTransactionId =
                transactionList[transactionList.length - 1].userId.toString();
          }
        }
      } catch (e) {
        showToast("Something went wrong !");
      }
    }
  }

  Future<void> getVendorTransactionSearch(
      String vendorId, String fromId, String searchTitle) async {
    isLoading = true;
    notifyListeners();

    try {
      var url = Uri.parse(_urlVendorTransaction);
      int? staffId = await UserSimplePreference.getSelectedStaffId();

      var queryParams = {
        "vendor_id": vendorId.toString(),
        "staff_id": staffId.toString(),
        "from_id": fromId,
        "search": searchTitle
      };
      var response = await http.post(url, body: queryParams);
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        vendorTransactionModel = VendorTransactionModel.fromJson(jsonResponse);
        transactionCode = vendorTransactionModel?.code ?? "";
      } else {
        // showToast("Something went wrong !");
      }

      if (transactionCode == "FC_01") {
        showToast(vendorTransactionModel?.message ?? "  Validation Error  ");
      } else if (transactionCode == "SC_01") {
        transactionList = vendorTransactionModel?.data ?? [];
      }
    } catch (e) {}
    isLoading = false;
    notifyListeners();
  }

  //WITHDRAW AMOUNT
  final _urlWithdraw = "${baseUrl}send_vendor_withdrawal_request";
  String withdrawCode = "";
  WithdrawModel? withdrawModel;
  String transID = "";
  String txnId = "";
  Future<void> getWithdrawAmount(String vendorId, String staffId, String amount,
      BuildContext context) async {
    try {
      var url = Uri.parse(_urlWithdraw);
      int? staffId = await UserSimplePreference.getSelectedStaffId();

      var queryParams = {
        "vendor_id": vendorId.toString(),
        "staff_id": staffId.toString(),
        "amount": amount
      };
      var response = await http.post(url, body: queryParams);
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        withdrawModel = WithdrawModel.fromJson(jsonResponse);
        withdrawCode = withdrawModel?.code ?? "";
        if (jsonResponse['data']['txn_id'] != null) {
          txnId = jsonResponse['data']['txn_id'].toString();
        }
      } else {
        showToast("Something went wrong !");
      }

      if (withdrawCode == "FC_01") {
        showToast(withdrawModel?.message ?? "  Validation Error  ");
      } else if (withdrawCode == "FC_02") {
        showToast(withdrawModel?.message ?? "  Vendor doesn't exist  ");
      } else if (withdrawCode == "FC_03") {
        showToast(withdrawModel?.message ?? "   Insufficient wallet balance  ");
      } else if (withdrawCode == "FC_04") {
        showToast(withdrawModel?.message ?? "  Bank details not available  ");
      } else if (withdrawCode == "FC_05") {
        showToast(withdrawModel?.message ?? "  Failed to withdraw  ");
      } else if (withdrawCode == "SC_01") {
        transID = withdrawModel?.data.id.toString() ?? "";
        getWalletBalance();
        getVendorTransaction(vendorId.toString(), "0");

        showToast(withdrawModel?.message ?? "  Request sent  ", isError: false);
      }

      Navigator.pop(context);
    } catch (e) {
      showToast("Something went wrong !");
    }

    notifyListeners();
  }

  //WITHDRAW TRANSACTION DETAILS
  bool isLoadingW = false;
  final _urlTransactionsDetails = "${baseUrl}get_vendor_transaction_details";
  String transactionsDetailsCode = "";
  TransactionDetailsModel? transactionDetailsModel;
  TransactionData? transactionData;
  Future<void> getTransactionsDetails(String transId) async {
    log('transId:- $transId');
    isLoadingW = true;
    notifyListeners();

    // try {
    var url = Uri.parse(_urlTransactionsDetails);
    int? staffId = await UserSimplePreference.getSelectedStaffId();
    int? vendorId = await UserSimplePreference.getVendorId();

    var queryParams = {
      "vendor_id": vendorId.toString(),
      "staff_id": staffId.toString(),
      "transaction_id": transId,
    };
    var response = await http.post(url, body: queryParams);
    if (response.statusCode == 200) {
      var jsonResponse = jsonDecode(response.body);
      transactionDetailsModel = TransactionDetailsModel.fromJson(jsonResponse);
      // transactionsDetailsCode = transactionDetailsModel?.code ?? "";
    } else {
      showToast("Something went wrong !");
    }

    log(transactionDetailsModel?.code ?? "");

    if (transactionDetailsModel?.code == "FC_01") {
      showToast(transactionDetailsModel?.message ?? "  Validation Error  ");
    } else if (transactionDetailsModel?.code == "FC_02") {
      showToast(transactionDetailsModel?.message ?? "  Details not found  ");
    } else if (transactionDetailsModel?.code == "SC_01") {
      transactionData = transactionDetailsModel?.data;
      log(transactionData.toString());
    }
    // } catch (e) {
    //   showToast("Something went wrong !");
    // }
    isLoadingW = false;
    notifyListeners();
  }

  //ACCOUNT SAVE
  final _urlAccountSave = "${baseUrl}save_bank_details";
  String saveAccountCode = "";
  SaveAccountModel? saveAccountModel;
  Future<void> getSaveAccount(String vendorId, String aname, String anumber,
      String ifsc, BuildContext context) async {
    try {
      var url = Uri.parse(_urlAccountSave);
      int? staffId = await UserSimplePreference.getSelectedStaffId();

      var queryParams = {
        "vendor_id": vendorId.toString(),
        "staff_id": staffId.toString(),
        "account_name": aname,
        "account_number": anumber,
        'ifsc_code': ifsc
      };
      var response = await http.post(url, body: queryParams);
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        saveAccountModel = SaveAccountModel.fromJson(jsonResponse);
        saveAccountCode = saveAccountModel?.code ?? "";
      } else {
        showToast("Something went wrong !");
      }

      if (saveAccountCode == "FC_01") {
        showToast(saveAccountModel?.message ?? "  Validation Error  ");
      } else if (saveAccountCode == "FC_02") {
        showToast(saveAccountModel?.message ?? "  Vendor doesn't exist  ");
      } else if (saveAccountCode == "SC_01") {
        showToast(saveAccountModel?.message ?? "  Saved successfully  ");
        Navigator.pop(context);
      }
    } catch (e) {
      showToast("Something went wrong !");
    }
    notifyListeners();
  }
}
