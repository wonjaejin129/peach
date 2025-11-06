import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../widgets/common_header.dart'; // ✅ 공통 헤더 사용

class SettlementResultScreen extends StatefulWidget {
  const SettlementResultScreen({super.key});

  @override
  State<SettlementResultScreen> createState() => _SettlementResultScreenState();
}

class _SettlementResultScreenState extends State<SettlementResultScreen> {
  DateTime selectedDate = DateTime.now();

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => selectedDate = picked);
  }

  @override
  Widget build(BuildContext context) {
    final textStyleHeader = TextStyle(
      fontSize: MediaQuery.of(context).size.width < 360 ? 12 : 13,
      fontWeight: FontWeight.w600,
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // ✅ 공통 헤더로 교체
          const CommonHeader(
            marketInfoText: "충주 도매시장 · 충주중원청과(주)",
            subInfoText: "과실류 / 복숭아 / 털복숭아",
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  // 🔹 날짜 + 버튼 영역
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: InkWell(
                          onTap: _pickDate,
                          child: Container(
                            height: 45,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              border:
                              Border.all(color: Colors.grey.shade400),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Flexible(
                                  child: Text(
                                    DateFormat('yyyy-MM-dd')
                                        .format(selectedDate),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                const Icon(Icons.calendar_today,
                                    size: 18, color: Colors.grey),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: SizedBox(
                          height: 45,
                          child: OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(
                                  color: Color(0xFFA8C55A)),
                              padding: EdgeInsets.zero,
                            ),
                            child: const FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text("통계보기"),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: SizedBox(
                          height: 45,
                          child: OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(
                                  color: Color(0xFFA8C55A)),
                              padding: EdgeInsets.zero,
                            ),
                            child: const FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text("등급옵션"),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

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
                            "등급/부류\n품목·품종",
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
                            "평균/최대\n최소가격",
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
                        "정산결과 내역이 없습니다.",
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
    );
  }
}
