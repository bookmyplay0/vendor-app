import 'dart:ffi';

class RefundDetailModel {
  final double refund_amount;
  final String? cancelled_at;
  final String? refunded_at;
  final String? message;

  RefundDetailModel({
    required this.refund_amount,
    this.cancelled_at,
    this.refunded_at,
    required this.message
  });


  Map<String, dynamic> toJson() => {
    'refund_amount': refund_amount.toString(),
    'cancelled_at': cancelled_at,
    'refunded_at': refunded_at,
    'message':message
  };

  factory RefundDetailModel.fromJson(Map<String, dynamic> json) {
    return RefundDetailModel(
        refund_amount: double.parse(json['refund_amount'].toString()),
        cancelled_at: json['cancelled_at'],
        refunded_at: json['refunded_at'],
        message: json['message']
    );
  }
}
