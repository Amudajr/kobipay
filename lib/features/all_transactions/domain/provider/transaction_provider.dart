import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:kobi_pay/features/all_transactions/data/models/transaction_model.dart';
import 'package:kobi_pay/features/all_transactions/domain/repository/transaction_repository.dart';

final transactionRepositoryProvider = Provider(
  (ref) => TransactionRepository(),
);

final transactionsNotifierProvider =
    StateNotifierProvider<
      TransactionsNotifier,
      AsyncValue<List<TransactionModel>>
    >((ref) {
      final repo = ref.watch(transactionRepositoryProvider);
      return TransactionsNotifier(repo);
    });

class TransactionsNotifier
    extends StateNotifier<AsyncValue<List<TransactionModel>>> {
  final TransactionRepository _repo;
  TransactionsNotifier(this._repo) : super(const AsyncValue.loading()) {
    load();
  }

  Future<void> load() async {
    try {
      state = const AsyncValue.loading();
      final data = await _repo.fetchTransactions();
      state = AsyncValue.data(data);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  void refund(String id) {
    state.whenData((list) {
      final updated = list.map((t) {
        if (t.id == id) return t.copyWith(status: 'Refunded');
        return t;
      }).toList();
      state = AsyncValue.data(updated);
    });
  }
}
