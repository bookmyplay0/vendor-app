import 'package:futsal_arena_vendor/models/field_model.dart';

class BookingModel {
  final String bookingID;
  final FieldModel field;
  final DateTime date;
  final DateTime startTime;
  final DateTime endTime;
  final String bookingUserName;
  final bool bookingStatus;

  BookingModel({
    required this.bookingID,
    required this.field,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.bookingUserName,
    required this.bookingStatus,
  });
}

class BillSummaryModel {
  final String title;
  final double amount;
  final String sumType;

  BillSummaryModel({
    required this.title,
    required this.amount,
    required this.sumType,
  });

  //ToJson
  Map<String, dynamic> toJson() => {
        'title': title,
        'amount': amount,
        'sum_type': sumType,
      };

  factory BillSummaryModel.fromJson(Map<String, dynamic> json) {
    return BillSummaryModel(
      title: json['title'],
      amount: double.parse(json['amount'].toString()),
      sumType: json['sum_type'],
    );
  }
}

class BookingFieldModel {
  final int id;
  final int vendorId;
  final String fieldName;
  final String address;
  final double lat;
  final double lng;
  final double hourlyRate;
  final int isActive;
  final DateTime? deletedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String fieldImage;

  BookingFieldModel({
    required this.id,
    required this.vendorId,
    required this.fieldName,
    required this.address,
    required this.lat,
    required this.lng,
    required this.hourlyRate,
    required this.isActive,
    required this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.fieldImage,
  });

  factory BookingFieldModel.fromJson(Map<String, dynamic> json) {
    return BookingFieldModel(
      id: int.parse(json['id'].toString()),
      vendorId: int.parse(json['vendor_id'].toString()),
      fieldName: json['field_name'],
      address: json['address'],
      lat: double.parse(json['lat'].toString()),
      lng: double.parse(json['lng'].toString()),
      hourlyRate: double.parse(json['hourly_rate'].toString()),
      isActive: int.parse(json['is_active'].toString()),
      deletedAt: json['deleted_at'] != null
          ? DateTime.parse(json['deleted_at'])
          : null,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      fieldImage: json['field_image'],
    );
  }
}
