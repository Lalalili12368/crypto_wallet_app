import '../models/transaction_model.dart';

class TransactionService {
  final List<Transaction> _transactions = [];

  List<Transaction> getTransactions() => _transactions;

  void addTransaction(Transaction transaction) {
    _transactions.add(transaction);
  }

  void removeTransaction(String id) {
    _transactions.removeWhere((tx) => tx.id == id);
  }

  List<Transaction> getTransactionsForWallet(String walletId) {
    return _transactions.where((tx) => tx.walletId == walletId).toList();
  }
}
