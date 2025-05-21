class TransactionModel {
  String transactionName;
  String transactionType;
  String transactionDate;
  String transactionTime;
  int transactionAmount;
  String transactionStatus;

  TransactionModel({
    required this.transactionName,
    required this.transactionType,
    required this.transactionDate,
    required this.transactionTime,
    required this.transactionAmount,
    required this.transactionStatus,
  });
}
