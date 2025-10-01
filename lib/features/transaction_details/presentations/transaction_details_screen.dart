import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:kobi_pay/core/constants.dart';
import 'package:kobi_pay/features/all_transactions/data/models/transaction_model.dart';
import 'package:kobi_pay/features/all_transactions/domain/provider/transaction_provider.dart';

class DetailTransactionScreen extends ConsumerWidget {
  final TransactionModel tx;
  const DetailTransactionScreen({super.key, required this.tx});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final df = DateFormat('EEE, MMM d, yyyy • hh:mm a');

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: BackButton(color: AppColors.black),
        title: Text('Transaction', style: TextStyle(color: AppColors.black)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 36,
                backgroundColor: AppColors.black,
                child: Text(
                  tx.merchantName[0],
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: Text(
                tx.merchantName,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                '${tx.amount < 0 ? '-' : '+'}\$${tx.amount.abs().toStringAsFixed(2)}',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 18),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.payment_outlined),
              title: Text('Payment Method'),
              subtitle: Text(tx.paymentMethod),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.info_outline),
              title: Text('Status'),
              subtitle: Text(tx.status),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.calendar_today),
              title: Text('Date'),
              subtitle: Text(df.format(tx.date)),
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Back'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Consumer(
                    builder: (context, ref, _) {
                      final provider = ref.watch(transactionsNotifierProvider);
                      // check if refunded
                      final isRefunded = provider.when(
                        data: (list) {
                          final found = list.firstWhere((e) => e.id == tx.id);
                          return found.status == 'Refunded';
                        },
                        loading: () => false,
                        error: (_, __) => false,
                      );

                      return ElevatedButton(
                        onPressed: isRefunded
                            ? null
                            : () {
                                ref
                                    .read(transactionsNotifierProvider.notifier)
                                    .refund(tx.id);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Refund successful for ${tx.merchantName}',
                                    ),
                                  ),
                                );
                              },
                        child: Text(isRefunded ? 'Refunded' : 'Refund'),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
