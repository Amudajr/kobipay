import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:kobi_pay/features/all_transactions/data/models/transaction_model.dart';

class TransactionRepository {
  Future<List<TransactionModel>> fetchTransactions() async {
    await Future.delayed(const Duration(milliseconds: 700));
    final raw = await rootBundle.loadString('assets/json/transactions.json');
    final list = json.decode(raw) as List<dynamic>;
    return list
        .map((e) => TransactionModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
