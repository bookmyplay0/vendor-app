import 'dart:convert';

import 'package:futsal_arena_vendor/models/booking_detail_model.dart';
import 'package:futsal_arena_vendor/models/booking_model.dart';
import 'package:futsal_arena_vendor/models/event_model.dart';

WalletBalanceModel walletBalanceModelFromJson(String str) =>
    WalletBalanceModel.fromJson(json.decode(str));
String walletBalanceModelToJson(WalletBalanceModel data) =>
    json.encode(data.toJson());

class WalletBalanceModel {
  String code;
  String status;
  String message;
  dynamic data;

  WalletBalanceModel({
    required this.code,
    required this.status,
    required this.message,
    required this.data,
  });

  factory WalletBalanceModel.fromJson(Map<String, dynamic> json) =>
      WalletBalanceModel(
        code: json["code"],
        status: json["status"],
        message: json["message"],
        data: json["data"] != null ? WalletData.fromJson(json["data"]) : null,
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "status": status,
        "message": message,
        "data": data.toJson(),
      };
}

class WalletData {
  double walletBalance;
  bool isBankAvailable;
  String? account_name;
  String? account_number;
  String? ifsc_code;

  WalletData({
    required this.walletBalance,
    required this.isBankAvailable,
    this.account_name,
    this.account_number,
    this.ifsc_code
  });

  factory WalletData.fromJson(Map<String, dynamic> json) => WalletData(
        walletBalance: double.parse(json["wallet_balance"].toString()),
        isBankAvailable: bool.parse(json["is_bank_available"].toString()),
        account_name: json['account_name']??"",
        account_number: json['account_number']??"",
        ifsc_code: json['ifsc_code']??""
      );

  Map<String, dynamic> toJson() => {
        "wallet_balance": walletBalance,
        "is_bank_available": isBankAvailable,
        "account_name":account_name,
        "account_number":account_number,
        "ifsc_code":ifsc_code
      };
}

//VENDOR TRANSACTION LIST
VendorTransactionModel vendorTransactionModelFromJson(String str) =>
    VendorTransactionModel.fromJson(json.decode(str));
String vendorTransactionModelToJson(VendorTransactionModel data) =>
    json.encode(data.toJson());

class VendorTransactionModel {
  String code;
  String status;
  String message;
  List<TransactionDatum> data;

  VendorTransactionModel({
    required this.code,
    required this.status,
    required this.message,
    required this.data,
  });

  factory VendorTransactionModel.fromJson(Map<String, dynamic> json) =>
      VendorTransactionModel(
        code: json["code"],
        status: json["status"],
        message: json["message"],
        data: List<TransactionDatum>.from(
            json["data"].map((x) => TransactionDatum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "status": status,
        "message": message,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class TransactionDatum {
  int id;
  int userId;
  int typeId;
  int vendorId;
  String txnId;
  String type;
  String vendorTitle;
  String txnMode;
  double vendorAmount;
  double closingBalance;
  String vendorStatus;
  DateTime createdAt;

  TransactionDatum({
    required this.id,
    required this.userId,
    required this.typeId,
    required this.vendorId,
    required this.txnId,
    required this.type,
    required this.vendorTitle,
    required this.txnMode,
    required this.vendorAmount,
    required this.closingBalance,
    required this.vendorStatus,
    required this.createdAt,
  });

  factory TransactionDatum.fromJson(Map<String, dynamic> json) =>
      TransactionDatum(
        id: int.parse(json["id"].toString()),
        userId: int.parse(json["user_id"].toString()),
        typeId: int.parse(json["type_id"].toString()),
        vendorId: int.parse(json["vendor_id"].toString()),
        txnId: json["txn_id"],
        type: json["type"],
        vendorTitle: json["vendor_title"],
        txnMode: json["txn_mode"],
        vendorAmount: double.parse(json["vendor_amount"].toString()),
        closingBalance: double.parse(json["closing_balance"].toString()),
        vendorStatus: json["vendor_status"],
        createdAt: DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "type_id": typeId,
        "vendor_id": vendorId,
        "txn_id": txnId,
        "type": type,
        "vendor_title": vendorTitle,
        "txn_mode": txnMode,
        "vendor_amount": vendorAmount,
        "closing_balance": closingBalance,
        "vendor_status": vendorStatus,
        "created_at": createdAt.toIso8601String(),
      };
}

//WITHDRAW REQUEST
WithdrawModel withdrawModelFromJson(String str) =>
    WithdrawModel.fromJson(json.decode(str));
String withdrawModelToJson(WithdrawModel data) => json.encode(data.toJson());

class WithdrawModel {
  String code;
  String status;
  String message;
  dynamic data;

  WithdrawModel({
    required this.code,
    required this.status,
    required this.message,
    required this.data,
  });

  factory WithdrawModel.fromJson(Map<String, dynamic> json) => WithdrawModel(
        code: json["code"],
        status: json["status"],
        message: json["message"],
        data: json["data"] != null ? Data.fromJson(json["data"]) : null,
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "status": status,
        "message": message,
        "data": data.toJson(),
      };
}

class Data {
  int userId;
  int typeId;
  int vendorId;
  String txnId;
  String type;
  String title;
  String vendorTitle;
  String txnMode;
  double amount;
  double vendorAmount;
  double closingBalance;
  String status;
  String vendorStatus;
  int onlyVendor;
  DateTime updatedAt;
  DateTime createdAt;
  int id;

  Data({
    required this.userId,
    required this.typeId,
    required this.vendorId,
    required this.txnId,
    required this.type,
    required this.title,
    required this.vendorTitle,
    required this.txnMode,
    required this.amount,
    required this.vendorAmount,
    required this.closingBalance,
    required this.status,
    required this.vendorStatus,
    required this.onlyVendor,
    required this.updatedAt,
    required this.createdAt,
    required this.id,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        userId: int.parse(json["user_id"].toString()),
        typeId: int.parse(json["type_id"].toString()),
        vendorId: int.parse(json["vendor_id"].toString()),
        txnId: json["txn_id"],
        type: json["type"],
        title: json["title"],
        vendorTitle: json["vendor_title"],
        txnMode: json["txn_mode"],
        amount: double.parse(json["amount"].toString()),
        vendorAmount: double.parse(json["vendor_amount"].toString()),
        closingBalance: double.parse(json["closing_balance"].toString()),
        status: json["status"],
        vendorStatus: json["vendor_status"],
        onlyVendor: int.parse(json["only_vendor"].toString()),
        updatedAt: DateTime.parse(json["updated_at"]),
        createdAt: DateTime.parse(json["created_at"]),
        id: int.parse(json["id"].toString()),
      );

  Map<String, dynamic> toJson() => {
        "user_id": userId,
        "type_id": typeId,
        "vendor_id": vendorId,
        "txn_id": txnId,
        "type": type,
        "title": title,
        "vendor_title": vendorTitle,
        "txn_mode": txnMode,
        "amount": amount,
        "vendor_amount": vendorAmount,
        "closing_balance": closingBalance,
        "status": status,
        "vendor_status": vendorStatus,
        "only_vendor": onlyVendor,
        "updated_at": updatedAt.toIso8601String(),
        "created_at": createdAt.toIso8601String(),
        "id": id,
      };
}

//TRANSACTION DETAILS MODEL
TransactionDetailsModel transactionDetailsModelFromJson(String str) =>
    TransactionDetailsModel.fromJson(json.decode(str));
String transactionDetailsModelToJson(TransactionDetailsModel data) =>
    json.encode(data.toJson());

class TransactionDetailsModel {
  String code;
  String status;
  String message;
  dynamic data;

  TransactionDetailsModel({
    required this.code,
    required this.status,
    required this.message,
    required this.data,
  });

  factory TransactionDetailsModel.fromJson(Map<String, dynamic> json) =>
      TransactionDetailsModel(
        code: json["code"],
        status: json["status"],
        message: json["message"],
        data: json["data"] != null
            ? TransactionData.fromJson(json["data"])
            : null,
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "status": status,
        "message": message,
        "data": data.toJson(),
      };
}

class TransactionData {
  int id;
  int userId;
  int typeId;
  int vendorId;
  String txnId;
  String type;
  String title;
  String vendorTitle;
  String txnMode;
  double amount;
  double vendorAmount;
  double closingBalance;
  String status;
  String vendorStatus;
  int onlyVendor;
  DateTime createdAt;
  DateTime updatedAt;
  String mobile;
  String profile;
  BookingDetailsModel? booking;
  EventModel? event;
  Withdrawal? withdrawal;

  TransactionData({
    required this.id,
    required this.userId,
    required this.typeId,
    required this.vendorId,
    required this.txnId,
    required this.type,
    required this.title,
    required this.vendorTitle,
    required this.txnMode,
    required this.amount,
    required this.vendorAmount,
    required this.closingBalance,
    required this.status,
    required this.vendorStatus,
    required this.onlyVendor,
    required this.createdAt,
    required this.updatedAt,
    required this.mobile,
    required this.profile,
    this.booking,
    this.event,
    this.withdrawal,
  });

  factory TransactionData.fromJson(Map<String, dynamic> json) =>
      TransactionData(
        id: int.parse(json["id"].toString()),
        userId: int.parse(json["user_id"].toString()),
        typeId: int.parse(json["type_id"].toString()),
        vendorId: int.parse(json["vendor_id"].toString()),
        txnId: json["txn_id"],
        type: json["type"],
        title: json["title"],
        vendorTitle: json["vendor_title"],
        txnMode: json["txn_mode"],
        amount: double.parse(json["amount"].toString()),
        vendorAmount: double.parse(json["vendor_amount"].toString()),
        closingBalance: double.parse(json["closing_balance"].toString()),
        status: json["status"],
        vendorStatus: json["vendor_status"],
        onlyVendor: int.parse(json["only_vendor"].toString()),
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        mobile: json["mobile"],
        profile: json["profile"],
        booking: json["booking"] != null
            ? BookingDetailsModel.fromJson(json["booking"])
            : null,
        event:
            json["event"] != null ? EventModel.fromJson(json["event"]) : null,
        withdrawal: json["withdrawal"] != null
            ? Withdrawal.fromJson(json["withdrawal"])
            : null,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "type_id": typeId,
        "vendor_id": vendorId,
        "txn_id": txnId,
        "type": type,
        "title": title,
        "vendor_title": vendorTitle,
        "txn_mode": txnMode,
        "amount": amount,
        "vendor_amount": vendorAmount,
        "closing_balance": closingBalance,
        "status": status,
        "vendor_status": vendorStatus,
        "only_vendor": onlyVendor,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "mobile": mobile,
        "profile": profile,
        "withdrawal": withdrawal,
      };
}

class Withdrawal {
  int id;
  int vendorId;
  int staffId;
  String txnId;
  String accountName;
  String accountNumber;
  String ifscCode;
  double amount;
  String status;
  DateTime createdAt;
  DateTime updatedAt;

  Withdrawal({
    required this.id,
    required this.vendorId,
    required this.staffId,
    required this.txnId,
    required this.accountName,
    required this.accountNumber,
    required this.ifscCode,
    required this.amount,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Withdrawal.fromJson(Map<String, dynamic> json) => Withdrawal(
        id: int.parse(json["id"].toString()),
        vendorId: int.parse(json["vendor_id"].toString()),
        staffId: int.parse(json["staff_id"].toString()),
        txnId: json["txn_id"],
        accountName: json["account_name"],
        accountNumber: json["account_number"],
        ifscCode: json["ifsc_code"],
        amount: double.parse(json["amount"].toString()),
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "vendor_id": vendorId,
        "staff_id": staffId,
        "txn_id": txnId,
        "account_name": accountName,
        "account_number": accountNumber,
        "ifsc_code": ifscCode,
        "amount": amount,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}

//ACCOUNT SAVE PROVIDER
SaveAccountModel saveAccountModelFromJson(String str) =>
    SaveAccountModel.fromJson(json.decode(str));
String saveAccountModelToJson(SaveAccountModel data) =>
    json.encode(data.toJson());

class SaveAccountModel {
  String code;
  String status;
  String message;
  dynamic data;

  SaveAccountModel({
    required this.code,
    required this.status,
    required this.message,
    required this.data,
  });

  factory SaveAccountModel.fromJson(Map<String, dynamic> json) =>
      SaveAccountModel(
        code: json["code"],
        status: json["status"],
        message: json["message"],
        data: json["data"] != null ? AccountData.fromJson(json["data"]) : null,
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "status": status,
        "message": message,
        "data": data.toJson(),
      };
}

class AccountData {
  int id;
  String name;
  String mobile;
  String otp;
  String profile;
  String accountName;
  String accountNumber;
  String ifscCode;
  double walletBalance;
  int isBlocked;
  DateTime createdAt;
  DateTime updatedAt;

  AccountData({
    required this.id,
    required this.name,
    required this.mobile,
    required this.otp,
    required this.profile,
    required this.accountName,
    required this.accountNumber,
    required this.ifscCode,
    required this.walletBalance,
    required this.isBlocked,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AccountData.fromJson(Map<String, dynamic> json) => AccountData(
        id: int.parse(json["id"].toString()),
        name: json["name"],
        mobile: json["mobile"],
        otp: json["otp"],
        profile: json["profile"],
        accountName: json["account_name"],
        accountNumber: json["account_number"],
        ifscCode: json["ifsc_code"],
        walletBalance: double.parse(json["wallet_balance"].toString()),
        isBlocked: int.parse(json["is_blocked"].toString()),
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "mobile": mobile,
        "otp": otp,
        "profile": profile,
        "account_name": accountName,
        "account_number": accountNumber,
        "ifsc_code": ifscCode,
        "wallet_balance": walletBalance,
        "is_blocked": isBlocked,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}
