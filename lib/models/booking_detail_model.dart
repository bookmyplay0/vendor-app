
import 'package:RegisterMyPlayOwner/models/refund_detail_model.dart';

class BookingDetailsModel {
  final int id;
  final String bookingId;
  final int vendorId;
  final int fieldId;
  final int teamId;
  final int userId;
  final int opponentTeamId;
  final int opponentUserId;
  final DateTime bookingDate;
  final DateTime startTime;
  final DateTime endTime;
  final double hourlyFee;
  final int bookingDuration;
  final double grandTotal;
  final double earningTotal;
  final double dueTotal;
  final double splitAmount;
  final double opponentSplitAmount;
  final double vendorTotal;
  final double adminCommission;
  final String status;
  final int isChallenge;
  final int offlineId;
  final String fieldName;
  final String address;
  final double lat;
  final double lng;
  final double hourlyRate;
  final String fieldImage;
  final String statusMessage;
  final String bookingType;
  final int winnerTeamId;
  UserModel? user;
  UserModel? opponent;
  OfflineBookingDetailsModel? offlineBooking;
  final TransactionModel? transaction;
  final List<EarningSummaryModel> earningSummary;
  RefundDetailModel? refund_detail;


  BookingDetailsModel({
    required this.id,
    required this.bookingId,
    required this.vendorId,
    required this.fieldId,
    required this.teamId,
    required this.userId,
    required this.opponentTeamId,
    required this.opponentUserId,
    required this.bookingDate,
    required this.startTime,
    required this.endTime,
    required this.hourlyFee,
    required this.bookingDuration,
    required this.grandTotal,
    required this.earningTotal,
    required this.dueTotal,
    required this.splitAmount,
    required this.opponentSplitAmount,
    required this.vendorTotal,
    required this.adminCommission,
    required this.status,
    required this.isChallenge,
    required this.offlineId,
    required this.fieldName,
    required this.address,
    required this.lat,
    required this.lng,
    required this.hourlyRate,
    required this.fieldImage,
    required this.statusMessage,
    required this.bookingType,
    required this.winnerTeamId,
    this.user,
    this.opponent,
    this.offlineBooking,
    required this.transaction,
    required this.earningSummary,
    this.refund_detail
  });

  factory BookingDetailsModel.fromJson(Map<String, dynamic> json) {
    final bookingDate = DateTime.parse(json['booking_date']);
    final startTime = convertTimeToDateTime(bookingDate, json['start_time']);
    final endTime = convertTimeToDateTime(bookingDate, json['end_time']);

    return BookingDetailsModel(
      id: int.parse(json['id'].toString()),
      bookingId: json['booking_id'] ?? '',
      vendorId: int.parse(json['vendor_id'].toString()),
      fieldId: int.parse(json['field_id'].toString()),
      teamId: int.parse(json['team_id'].toString()),
      userId: int.parse(json['user_id'].toString()),
      opponentTeamId: int.parse(json['opponent_team_id'].toString()),
      opponentUserId: int.parse(json['opponent_user_id'].toString()),
      bookingDate: bookingDate,
      startTime: startTime,
      endTime: endTime,
      hourlyFee: double.tryParse(json['hourly_fee']?.toString() ?? '') ?? 0.0,
      bookingDuration:
          int.tryParse(json['booking_duration']?.toString() ?? '') ?? 0,
      grandTotal: double.tryParse(json['grand_total']?.toString() ?? '') ?? 0.0,
      earningTotal: double.tryParse(json['earning_total']?.toString() ?? '') ?? 0.0,
      dueTotal: double.tryParse(json['due_total']?.toString() ?? '') ?? 0.0,
      splitAmount:
          double.tryParse(json['split_amount']?.toString() ?? '') ?? 0.0,
      opponentSplitAmount:
          double.tryParse(json['opponent_split_amount']?.toString() ?? '') ??
              0.0,
      vendorTotal:
          double.tryParse(json['vendor_total']?.toString() ?? '') ?? 0.0,
      adminCommission:
          double.tryParse(json['admin_commission']?.toString() ?? '') ?? 0.0,
      status: json['status'] ?? '',
      isChallenge: int.parse(json['is_challenge'].toString()),
      offlineId: int.parse(json['offline_id'].toString()),
      fieldName: json['field_name'] ?? "",
      address: json['address'] ?? '',
      lat: double.tryParse(json['lat']?.toString() ?? '') ?? 0.0,
      lng: double.tryParse(json['lng']?.toString() ?? '') ?? 0.0,
      hourlyRate: double.tryParse(json['hourly_rate']?.toString() ?? '') ?? 0.0,
      fieldImage: json['field_image'] ?? "",
      statusMessage: json['status_message'] ?? "",
      winnerTeamId: int.parse(json['winner_team_id'].toString()),
      bookingType: json['booking_type'],
      user: (json['user'] != null && json['user'] is Map && json['user'].isNotEmpty) ? UserModel.fromJson(json['user']) : null,
      opponent: (json['opponent'] != null && json['opponent'] is Map && json['opponent'].isNotEmpty)
          ? UserModel.fromJson(json['opponent'])
          : null,
      offlineBooking: (json['offline_booking'] != null && json['offline_booking'] is Map && json['offline_booking'].isNotEmpty)
          ? OfflineBookingDetailsModel.fromJson(json['offline_booking'])
          : null,
      transaction: (json['transaction'] != null && json['transaction'] is Map && json['transaction'].isNotEmpty)
          ? TransactionModel.fromJson(json['transaction'])
          : null,
      earningSummary: (json['earning_summary'] as List<dynamic>?)
              ?.map((item) => EarningSummaryModel.fromJson(item))
              .toList() ??
          [],
      refund_detail: (json['refund_detail'] != null && json['refund_detail'] is Map && json['refund_detail'].isNotEmpty)
          ? RefundDetailModel.fromJson(json['refund_detail'])
          : null,
    );
  }
}

class UserModel {
  final String name;
  final String mobile;
  final String profile;
  final String teamName;
  final String teamCity;
  final int id;

  UserModel({
    required this.name,
    required this.mobile,
    required this.profile,
    required this.teamName,
    required this.teamCity,
    required this.id
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'],
      mobile: json['mobile'],
      profile: json['profile'],
      teamName: json['team_name']??"",
      teamCity: json['team_city']??"",
      id:int.parse((json['id']??"0").toString())
    );
  }
}

class OfflineBookingDetailsModel {
  final int id;
  final String customerName;
  final String teamName;
  final String mobileNumber;
  final DateTime createdAt;
  final DateTime updatedAt;

  OfflineBookingDetailsModel({
    required this.id,
    required this.customerName,
    required this.teamName,
    required this.mobileNumber,
    required this.createdAt,
    required this.updatedAt,
  });

  factory OfflineBookingDetailsModel.fromJson(Map<String, dynamic> json) {
    final createdAt = DateTime.parse(json['created_at']);
    final updatedAt = DateTime.parse(json['updated_at']);

    return OfflineBookingDetailsModel(
      id: int.parse(json['id'].toString()),
      customerName: json['customer_name'],
      teamName: json['team_name'],
      mobileNumber: json['mobile_number'],
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

class TransactionModel {
  final String txnId;
  final String type;
  final String txnMode;
  final double amount;
  final int id;
  final String status;

  TransactionModel({
    required this.txnId,
    required this.type,
    required this.txnMode,
    required this.amount,
    required this.id,
    required this.status,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      txnId: json['txn_id'],
      type: json['type'],
      txnMode: json['txn_mode'],
      amount: double.parse(json['amount'].toString()),
      id: int.parse(json['id'].toString()),
      status: json['status'],
    );
  }
}

class EarningSummaryModel {
  final int id;
  final String type;
  final int typeId;
  final String title;
  final double amount;
  final String sumType;
  final int onlyVendor;
  final DateTime createdAt;
  final DateTime updatedAt;

  EarningSummaryModel({
    required this.id,
    required this.type,
    required this.typeId,
    required this.title,
    required this.amount,
    required this.sumType,
    required this.onlyVendor,
    required this.createdAt,
    required this.updatedAt,
  });

  factory EarningSummaryModel.fromJson(Map<String, dynamic> json) {
    final createdAt = DateTime.parse(json['created_at']);
    final updatedAt = DateTime.parse(json['updated_at']);

    return EarningSummaryModel(
      id: int.parse(json['id'].toString()),
      type: json['type'],
      typeId: int.parse(json['type_id'].toString()),
      title: json['title'],
      amount: double.parse(json['amount'].toString()),
      sumType: json['sum_type'],
      onlyVendor: int.parse(json['only_vendor'].toString()),
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

DateTime convertTimeToDateTime(DateTime date, String time) {
  String dateString =
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')} $time';
  return DateTime.parse(dateString);
}
