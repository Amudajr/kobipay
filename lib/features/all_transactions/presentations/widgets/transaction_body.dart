import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kobi_pay/core/constants.dart';
import 'package:kobi_pay/features/all_transactions/domain/provider/transaction_provider.dart';
import 'package:kobi_pay/features/all_transactions/presentations/widgets/netlifx_doughnut_chart.dart';
import 'package:kobi_pay/features/all_transactions/presentations/widgets/transaction_card.dart';
import 'package:kobi_pay/features/transaction_details/presentations/transaction_details_screen.dart';

class TransactionsOverview extends ConsumerWidget {
  final int selectedTab;

  const TransactionsOverview({super.key, required this.selectedTab});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(transactionsNotifierProvider);

    return s.when(
      data: (list) {
        List filtered = list;
        final now = DateTime.now();
        if (selectedTab == 1) {
          filtered = list
              .where(
                (tx) => tx.date.month == now.month && tx.date.year == now.year,
              )
              .toList();
        } else if (selectedTab == 2) {
          final lastMonth = DateTime(now.year, now.month - 1, 1);
          filtered = list
              .where(
                (tx) =>
                    tx.date.month == lastMonth.month &&
                    tx.date.year == lastMonth.year,
              )
              .toList();
        }

        final total = filtered.fold<double>(0.0, (p, e) => p + e.amount);
        final categories = <String, double>{};
        for (final t in filtered) {
          categories.putIfAbsent(t.category, () => 0);
          categories[t.category] = categories[t.category]! + t.amount.abs();
        }

        final values = categories.values.toList();
        final colors = [
          AppColors.purple,
          AppColors.green,
          AppColors.blue,
          AppColors.orange,
        ];

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  children: [
                    Container(
                      height: 120,
                      width: 120,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: AssetImage('assets/images/netflix_logo.jpg'),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Netflix',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: AppColors.black,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Production Company',
                      style: TextStyle(color: AppColors.grey),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total payment',
                        style: TextStyle(color: AppColors.grey, fontSize: 16),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            total.abs().toStringAsFixed(2),
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: AppColors.black,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 4, bottom: 20),
                            child: Text(
                              '\$',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: AppColors.accent,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      shape: const StadiumBorder(),
                      elevation: 0,
                      backgroundColor: AppColors.white,
                    ),
                    child: Row(
                      children: [
                        Text('May', style: TextStyle(color: AppColors.black)),
                        const Icon(
                          Icons.keyboard_arrow_down,
                          color: Colors.black,
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              Center(
                child: NetflixDonutChart(
                  values: values,
                  colors: colors,
                  categories: categories.keys.toList(),
                  total: total,
                ),
              ),

              const SizedBox(height: 18),

              Text(
                'Transactions',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.black,
                ),
              ),
              const SizedBox(height: 8),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.only(top: 8, bottom: 24),
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  final tx = filtered[index];
                  return AnimatedOpacity(
                    opacity: 1.0,
                    duration: Duration(milliseconds: 400 + index * 80),
                    child: TransactionCard(
                      tx: tx,
                      onTap: () async {
                        await Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => DetailTransactionScreen(tx: tx),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, st) => const Center(child: Text('Error loading transactions')),
    );
  }
}
