import 'package:flutter/material.dart';

class BitcoinInfo extends StatelessWidget {
  const BitcoinInfo({
    super.key,
    required this.name,
    required this.iconUrl,
    required this.crypto,
    required this.totalBalance,
    required this.percent,
  });

  final String name;
  final String iconUrl;
  final String crypto;
  final String totalBalance;
  final double percent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(15)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.network(iconUrl, width: 40),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(crypto, style: const TextStyle(color: Colors.black54)),
                ],
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                totalBalance,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Text(
                percent >= 0 ? '+$percent%' : '$percent%',
                style: TextStyle(
                  color: percent >= 0 ? Colors.green : Colors.pink,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
