class Transaction {
  final String id;
  final String walletId;
  final String type; // income / expense
  final double amount;
  final DateTime date;
  final String description;

  Transaction({
    required this.id,
    required this.walletId,
    required this.type,
    required this.amount,
    required this.date,
    required this.description,
  });
}
