import 'package:flutter/material.dart';
import 'market_select_dialog.dart';

class CommonHeader extends StatelessWidget implements PreferredSizeWidget {
  final String marketInfoText;
  final String subInfoText;

  const CommonHeader({
    super.key,
    required this.marketInfoText,
    required this.subInfoText,
  });

  @override
  Size get preferredSize => const Size.fromHeight(120);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // ✅ 상단 드롭다운 영역
        Container(
          color: const Color(0xFFA8C55A),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _DropdownButton(
                    text: "도매 ▼",
                    onTap: () async {
                      final result = await showMarketSelectDialog(context);
                      if (result != null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("선택된 도매시장: $result")),
                        );
                      }
                    },
                  ),
                  const _DropdownButton(text: "법인 ▼"),
                  const _DropdownButton(text: "부류 ▼"),
                  const _DropdownButton(text: "품목 ▼"),
                  const _DropdownButton(text: "품종 ▼"),
                ],
              ),
            ),
          ),
        ),

        // ✅ 하단 카드 (정산결과 스타일로 통일)
        Container(
          width: double.infinity,
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                marketInfoText,
                style: const TextStyle(
                  color: Colors.black87,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subInfoText,
                style: const TextStyle(
                  color: Colors.black54,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ✅ 드롭다운 버튼 위젯
class _DropdownButton extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;

  const _DropdownButton({required this.text, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        decoration: BoxDecoration(
          color: const Color(0xFFEDF2D3),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          text,
          style: const TextStyle(fontSize: 13, color: Colors.black87),
        ),
      ),
    );
  }
}
