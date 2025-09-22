import 'package:flutter/material.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/total_wallet_bal.dart';
import 'detail_wallet.dart';

class Wallet {
  String crypto;
  String balance;
  double percentage;

  Wallet({
    required this.crypto,
    required this.balance,
    required this.percentage,
  });
}

class WalletHomeScreen extends StatefulWidget {
  const WalletHomeScreen({super.key});

  @override
  State<WalletHomeScreen> createState() => _WalletHomeScreenState();
}

class _WalletHomeScreenState extends State<WalletHomeScreen> {
  final List<Wallet> _wallets = [
    Wallet(crypto: "BTC", balance: "\$39.584", percentage: 3.55),
    Wallet(crypto: "BTC", balance: "\$55.594", percentage: -9.999),
  ];

  final TextEditingController _cryptoController = TextEditingController();
  final TextEditingController _balanceController = TextEditingController();
  final TextEditingController _percentageController = TextEditingController();

  void _addWallet() {
    _cryptoController.clear();
    _balanceController.clear();
    _percentageController.clear();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Wallet'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _cryptoController,
              decoration: const InputDecoration(
                labelText: 'Crypto (e.g., BTC)',
              ),
            ),
            TextField(
              controller: _balanceController,
              decoration: const InputDecoration(
                labelText: 'Balance (e.g., \$100)',
              ),
            ),
            TextField(
              controller: _percentageController,
              decoration: const InputDecoration(
                labelText: 'Percentage (e.g., 3.5)',
              ),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              if (_cryptoController.text.isNotEmpty &&
                  _balanceController.text.isNotEmpty) {
                setState(() {
                  _wallets.add(
                    Wallet(
                      crypto: _cryptoController.text,
                      balance: _balanceController.text,
                      percentage:
                          double.tryParse(_percentageController.text) ?? 0,
                    ),
                  );
                });
                Navigator.pop(context);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _editWallet(int index) {
    _cryptoController.text = _wallets[index].crypto;
    _balanceController.text = _wallets[index].balance;
    _percentageController.text = _wallets[index].percentage.toString();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Wallet'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _cryptoController,
              decoration: const InputDecoration(labelText: 'Crypto'),
            ),
            TextField(
              controller: _balanceController,
              decoration: const InputDecoration(labelText: 'Balance'),
            ),
            TextField(
              controller: _percentageController,
              decoration: const InputDecoration(labelText: 'Percentage'),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _wallets[index].crypto = _cryptoController.text;
                _wallets[index].balance = _balanceController.text;
                _wallets[index].percentage =
                    double.tryParse(_percentageController.text) ?? 0;
              });
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _deleteWallet(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Wallet'),
        content: const Text('Are you sure you want to delete this wallet?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _wallets.removeAt(index);
              });
              Navigator.pop(context);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffECF5FD),
      bottomNavigationBar: const BottomNavBar(),
      body: Column(
        children: [
          myAppBar(),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: ElevatedButton.icon(
              onPressed: _addWallet,
              icon: const Icon(Icons.add),
              label: const Text("Add Wallet"),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
                backgroundColor: Colors.blue,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _wallets.length,
              itemBuilder: (context, index) {
                final wallet = _wallets[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DetailWalletScreen(),
                      ),
                    );
                  },
                  onLongPress: () async {
                    final action = await showModalBottomSheet<String>(
                      context: context,
                      builder: (context) => SizedBox(
                        height: 120,
                        child: Column(
                          children: [
                            ListTile(
                              leading: const Icon(Icons.edit),
                              title: const Text('Edit'),
                              onTap: () => Navigator.pop(context, 'edit'),
                            ),
                            ListTile(
                              leading: const Icon(Icons.delete),
                              title: const Text('Delete'),
                              onTap: () => Navigator.pop(context, 'delete'),
                            ),
                          ],
                        ),
                      ),
                    );

                    if (action == 'edit') {
                      _editWallet(index);
                    } else if (action == 'delete') {
                      _deleteWallet(index);
                    }
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: TotalWalletBalance(
                      totalBalance: wallet.balance,
                      crypto: wallet.crypto,
                      percentage: wallet.percentage,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Container myAppBar() {
    return Container(
      height: 110,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Icon(Icons.notes, color: Colors.black87),
          const Text(
            "Wallets",
            style: TextStyle(
              color: Colors.black87,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          Image.asset("assets/images/icon1.png", height: 25),
        ],
      ),
    );
  }
}
