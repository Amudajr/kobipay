import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kobi_pay/core/constants.dart';
import 'package:kobi_pay/features/all_transactions/data/models/transaction_model.dart';

class TransactionCard extends StatelessWidget {
  final TransactionModel tx;
  final VoidCallback onTap;

  const TransactionCard({super.key, required this.tx, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final df = DateFormat('MMM d, yyyy • hh:mm a');

    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.background,
                blurRadius: 15,
                offset: Offset(0, 6),
              ),
            ],
          ),
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                height: 70,
                width: 70,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage('assets/images/netflix_logo.jpg'),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tx.merchantName,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      df.format(tx.date),
                      style: const TextStyle(
                        color: AppColors.grey,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${tx.amount < 0 ? '-' : '+'}\$${tx.amount.abs().toStringAsFixed(2)}',
                    style: TextStyle(
                      color: tx.amount < 0 ? AppColors.red : AppColors.green,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    tx.status,
                    style: TextStyle(
                      color: tx.status == 'Completed'
                          ? AppColors.green
                          : AppColors.red,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
