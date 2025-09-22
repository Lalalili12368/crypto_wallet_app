import '../models/wallet_model.dart';

class WalletService {
  final List<Wallet> _wallets = [];

  List<Wallet> getWallets() => _wallets;

  void addWallet(Wallet wallet) {
    _wallets.add(wallet);
  }

  void removeWallet(String id) {
    _wallets.removeWhere((wallet) => wallet.id == id);
  }

  Wallet? getWalletById(String id) {
    return _wallets.firstWhere(
      (w) => w.id == id,
      orElse: () => Wallet(id: '', name: '', balance: 0),
    );
  }
}
