class TransactionModel {
  final String id;
  final String merchantName;
  final double amount;
  final DateTime date;
  final String paymentMethod;
  String status;
  final String category;

  TransactionModel({
    required this.id,
    required this.merchantName,
    required this.amount,
    required this.date,
    required this.paymentMethod,
    required this.status,
    required this.category,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'] as String,
      merchantName: json['merchantName'] as String,
      amount: (json['amount'] as num).toDouble(),
      date: DateTime.parse(json['date'] as String),
      paymentMethod: json['paymentMethod'] as String,
      status: json['status'] as String,
      category: json['category'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'merchantName': merchantName,
    'amount': amount,
    'date': date.toIso8601String(),
    'paymentMethod': paymentMethod,
    'status': status,
    'category': category,
  };

  TransactionModel copyWith({String? status}) => TransactionModel(
    id: id,
    merchantName: merchantName,
    amount: amount,
    date: date,
    paymentMethod: paymentMethod,
    status: status ?? this.status,
    category: category,
  );
}
