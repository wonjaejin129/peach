import 'package:flutter/material.dart';

Future<String?> showMarketSelectDialog(BuildContext context) async {
  final List<String> markets = [
    "강릉", "광주각화", "광주서부", "구리", "구미", "대구북부",
    "대전노은", "대전오정", "부산국제수산", "부산반여", "부산엄궁",
    "서울가락", "서울강서", "수원", "순천",
  ];

  return await showModalBottomSheet<String>(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return Container(
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFA8C55A),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("도매시장",
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            const Text("도매시장을(를) 선택해 주세요.",
                style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 12),
            Container(
              constraints: const BoxConstraints(maxHeight: 400),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: ListView.separated(
                itemCount: markets.length,
                separatorBuilder: (_, __) =>
                const Divider(height: 1, color: Color(0xFFEAEAEA)),
                itemBuilder: (context, i) => ListTile(
                  title: Center(child: Text(markets[i])),
                  onTap: () => Navigator.pop(context, markets[i]),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Container(
              height: 4,
              width: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
      );
    },
  );
}
