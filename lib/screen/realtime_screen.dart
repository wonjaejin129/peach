import 'package:flutter/material.dart';
import '../widgets/common_header.dart';

class RealtimeMarketScreen extends StatelessWidget {
  const RealtimeMarketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textStyleHeader = TextStyle(
      fontSize: MediaQuery.of(context).size.width < 360 ? 12 : 13,
      fontWeight: FontWeight.w600,
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const CommonHeader(
              marketInfoText: "광주각화 도매시장 · 전체 법인",
              subInfoText: "전체 / 전체 / 전체",
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 20),
                child: Column(
                  children: [
                    // 🔹 버튼 영역
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: OutlinedButton.icon(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(
                                color: Color(0xFFA8C55A),
                                width: 1, // ✅ 테두리 살짝 얇게
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: const EdgeInsets.symmetric(
                                vertical: 10,
                                horizontal: 12,
                              ),
                              backgroundColor: Colors.white,
                              elevation: 0,
                            ),
                            icon: const Icon(Icons.history, size: 18),
                            label: const FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                "이전 경락가 보기",
                                style: TextStyle(fontSize: 13),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(
                                color: Color(0xFFA8C55A),
                                width: 1,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: const EdgeInsets.symmetric(
                                vertical: 10,
                                horizontal: 12,
                              ),
                              backgroundColor: Colors.white,
                            ),
                            child: const FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                "정렬순서 ▼",
                                style: TextStyle(fontSize: 13),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20), // ✅ 버튼과 테이블 사이 간격 늘림

                    // 🔹 테이블 헤더
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      padding: const EdgeInsets.symmetric(
                          vertical: 10, horizontal: 10),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              "부류/품목\n품종/산지",
                              textAlign: TextAlign.center,
                              style: textStyleHeader,
                              maxLines: 2,
                              softWrap: true,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              "법인/거래량\n단량",
                              textAlign: TextAlign.center,
                              style: textStyleHeader,
                              maxLines: 2,
                              softWrap: true,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              "경락가",
                              textAlign: TextAlign.center,
                              style: textStyleHeader,
                              maxLines: 2,
                              softWrap: true,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Spacer(),

                    // 🔹 데이터 없음 안내
                    Column(
                      children: const [
                        Icon(Icons.inventory_2_outlined,
                            color: Color(0xFFB5CA70), size: 50),
                        SizedBox(height: 10),
                        Text(
                          "경매가 아직 이루어지지 않았거나\n데이터 미전송 상태입니다.",
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                    const Spacer(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
